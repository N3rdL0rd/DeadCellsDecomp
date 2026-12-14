// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

enum __ClosureCtx_12814 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Defender);
}

enum __ClosureCtx_12816 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.Defender);
}

enum __ClosureCtx_12818 {
    Ctx(arg0: en.mob.Defender, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: OldSkill);
}

class Defender extends en.Mob {
    public static var __eclids: Array<Int> = [8471, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Defender);

    public var shieldInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var runInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var protege: en.Mob;
    public var lastTCx: Int;
    public var shieldingSomeone: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Defender", dmgTier, lifeTier);
        this.lastTCx = this.cx;
        this.hei = 48.0;
        this.radius = 16.32;
        this.onScreenPadding = 250;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Defender {
        var e: en.mob.Defender = new en.mob.Defender(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.isSuccess() && (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setAffectS(8, cast(this._infos.props.directHitStunDuration, Float), 0.0, null);
        }
    }

    public override function init(): Void {
        this.runInfos = super.getOldSkillInfos("run");
        super.init();
        var activeLoop: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_shielder_loop2.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        activeLoop.holdWhile(this.isAlive, true, 0.25, function(chan: hxd.snd.Channel) {
        var target: Float = (this.shieldingSomeone ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/defender.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/defender0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        this.spr.get_anim().registerStateAnim("run", 8, cast 2, function(): Bool {
        if (this.dx + this.bdx != 0.0) {
            return this.cd.fastCheck.exists(199229440);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("walk", 1, cast 4, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkIdle", 0.5, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", 0.75, null, null);
        this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", 0.75, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.protege = null;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.shieldInfos = super.getOldSkillInfos("shield");
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(199229440) && this.protege == null;
        atk.addFrontRect(inf.radius, 2.0, null, null, null);
        atk.dynOnChargeStart = (__anon_27786).bind(__ClosureCtx_12814.Ctx(inf, atk, this));
        atk.dynOnAttackAnim = (__anon_27787).bind(__ClosureCtx_12814.Ctx(inf, atk, this));
        atk.dynOnTouchEntity = (__anon_27788).bind(__ClosureCtx_12816.Ctx(inf, this), _);
        inf = super.getOldSkillInfos("run");
        var s: OldSkill = super.createOldSkill(inf.id, null);
        s.setTimers(inf.charge, inf.coolDown, inf.lockAiAfter);
        s.useSoundsFromMob(inf);
        s.dynOnExecute = (__anon_27789).bind(__ClosureCtx_12818.Ctx(this, inf, s), _);
    }

    public override function getMoveSpeedMul(): Float {
        var var2: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.cd.fastCheck.exists(199229440)) {
            var2 = this.runInfos.props.speed;
        } else {
            var2 = cast 1;
        }
        return moveSpeedMul * cast(var2, Float);
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            return this.cd.fastCheck.exists(595591168);
        }
        return true;
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var32: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var48: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(199229440)) {
            var cd2: tool.Cooldown = this.cd;
            var var26: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(597688320)) {
                var9 = true;
            } else {
                var32 = Math.ffloor(var26 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(597688320);
                if (get2 == null || var32 >= get2.frames || !false) {
                    if (var32 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var32;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(597688320, var32);
                            cd2.fastCheck.set(597688320, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var48 = !var9;
        } else {
            var48 = false;
        }
        if (var48 && this.dx + this.bdx != 0.0) {
            tool.OnionSkin.fromEntity(this, null, 33023);
        }
    }

    public override function behaviourAi(): Void {
        var var6: Float;
        var var7: Float;
        var var103: Float;
        var var116: Float;
        var var15: Bool;
        var var30: Bool;
        var var163: Float;
        var var174: Float;
        var var189: Float;
        var var33: LevelMap;
        var var204: LevelMap;
        var cx2: Int;
        var var208: Int;
        var yr2: Float;
        var var36: LevelMap;
        var var42: Bool;
        var var235: LevelMap;
        var var237: Int;
        var var238: Int;
        var var47: Bool;
        var var265: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var284: Bool;
        var dhAll: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var312: tool.DecisionHelper.DecisionElement;
        var item2: Dynamic;
        var item3: Int;
        var protege2: en.Mob;
        var var320: Float;
        var var322: Float;
        var shieldInfos2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var var326: Bool;
        var dhAll3: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll4: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var344: tool.DecisionHelper.DecisionElement;
        var item4: Dynamic;
        var item5: Int;
        var protege3: en.Mob;
        var var352: Float;
        var dhAll6: Array<tool.DecisionHelper.DecisionElement>;
        var var355: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var360: Float;
        var shieldInfos3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var dhAll7: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var378: tool.DecisionHelper.DecisionElement;
        var item6: Dynamic;
        var item7: Int;
        var protege4: en.Mob;
        var var386: Float;
        var dhAll9: Array<tool.DecisionHelper.DecisionElement>;
        var var389: tool.DecisionHelper.DecisionElement;
        var dhAll10: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll11: Array<tool.DecisionHelper.DecisionElement>;
        var var409: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var dhAll12: Array<tool.DecisionHelper.DecisionElement>;
        var var56: tool.DecisionHelper.DecisionElement;
        var item8: Dynamic;
        var item9: Int;
        var aTarget4: Entity;
        var is2: Bool;
        var var59: Bool;
        var var427: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var wid2: Int;
        var cx4: Int;
        var var446: Int;
        var cy3: Int;
        var var456: Bool;
        var cx5: Int;
        var cx6: Float;
        var xr2: Float;
        var var465: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var471: Float;
        var hei2: Float;
        var var478: Int;
        var cx7: Int;
        var cx8: Float;
        var xr3: Float;
        var var487: Int;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var493: Float;
        var hei3: Float;
        var var499: Int;
        var var500: Int;
        var var66: Int;
        var var67: Int;
        var var68: Int;
        var var502: LevelMap;
        var wid3: Int;
        var var521: Bool;
        var wid5: Int;
        var var535: LevelMap;
        var var541: Array<Int>;
        var var542: Int;
        var var544: Int;
        var var546: Int;
        var var73: Bool;
        var var589: LevelMap;
        var var591: Int;
        var wid6: Int;
        var var594: Int;
        var var75: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var76: SpotFlags;
        var var602: Int;
        var var608: LevelMap;
        var wid7: Int;
        var var630: Bool;
        var wid8: Int;
        var var44: LevelMap;
        var var649: Array<Int>;
        var var650: Int;
        var var652: Int;
        var var654: Int;
        var var77: Bool;
        var var699: LevelMap;
        var var701: Int;
        var wid9: Int;
        var var704: Int;
        var var78: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var709: SpotFlags;
        var var713: Int;
        var var718: Bool;
        var var721: Int;
        var var722: Int;
        var var724: Int;
        var var726: Int;
        var var727: Bool;
        var var728: Int;
        var var729: Int;
        var var730: Int;
        var var731: Int;
        var var733: Int;
        var var737: Int;
        var var82: Int;
        var var83: Int;
        var var738: Bool;
        var var85: Int;
        var var741: LevelMap;
        var wid4: Int;
        var var760: Bool;
        var wid10: Int;
        var var774: LevelMap;
        var var780: Array<Int>;
        var var781: Int;
        var var783: Int;
        var var785: Int;
        var var91: Bool;
        var var828: LevelMap;
        var var830: Int;
        var wid11: Int;
        var var833: Int;
        var var93: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var838: SpotFlags;
        var var842: Int;
        var var848: Int;
        var var854: Int;
        var var857: LevelMap;
        var wid12: Int;
        var var879: Bool;
        var wid13: Int;
        var var893: LevelMap;
        var var899: Array<Int>;
        var var900: Int;
        var var902: Int;
        var var904: Int;
        var var948: Bool;
        var var950: LevelMap;
        var var952: Int;
        var wid14: Int;
        var var955: Int;
        var var958: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var961: SpotFlags;
        var var965: Int;
        var var971: Int;
        var var975: Int;
        var var976: Int;
        var var977: Int;
        var var978: Int;
        var var94: ((Int, Int) -> Bool);
        var var982: Int;
        var var983: Int;
        var var985: Int;
        var var987: Int;
        var var988: Bool;
        var var989: Int;
        var var990: Int;
        var var991: Int;
        var var992: Int;
        var var996: Int;
        var var1000: Int;
        var var1001: Int;
        var var1002: Int;
        var var1003: Bool;
        var var1006: Int;
        var var1008: Bool;
        var var1010: Int;
        var var1016: Int;
        var var1018: Bool;
        var var1020: Int;
        var aTarget5: Entity;
        var var1028: Float;
        var var1033: Float;
        var dhAll13: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll14: Array<tool.DecisionHelper.DecisionElement>;
        var var1047: tool.DecisionHelper.DecisionElement;
        var item10: Dynamic;
        var item11: Int;
        var dhAll15: Array<tool.DecisionHelper.DecisionElement>;
        var var1054: tool.DecisionHelper.DecisionElement;
        var dhAll16: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll17: Array<tool.DecisionHelper.DecisionElement>;
        var var1081: tool.DecisionHelper.DecisionElement;
        var item12: Dynamic;
        var item13: Int;
        var dhAll18: Array<tool.DecisionHelper.DecisionElement>;
        var var1088: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var protege5: en.Mob;
        var dhElementsCount7: Int;
        var dhAll19: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll20: Array<tool.DecisionHelper.DecisionElement>;
        var var1116: tool.DecisionHelper.DecisionElement;
        var item14: Dynamic;
        var item15: Int;
        var aTarget6: Entity;
        var var1124: Float;
        var dhAll21: Array<tool.DecisionHelper.DecisionElement>;
        var var1127: tool.DecisionHelper.DecisionElement;
        var dhElementsCount8: Int;
        var dhAll22: Array<tool.DecisionHelper.DecisionElement>;
        var dhAll23: Array<tool.DecisionHelper.DecisionElement>;
        var var1147: tool.DecisionHelper.DecisionElement;
        var item16: Dynamic;
        var item17: Int;
        var aTarget7: Entity;
        var var1153: Int;
        var cx9: Int;
        var cx10: Float;
        var xr4: Float;
        var var1157: Float;
        var cx11: Int;
        var cx12: Float;
        var xr5: Float;
        var var1186: Bool;
        var aTarget8: Entity;
        var var1170: Int;
        var cx13: Int;
        var cx14: Float;
        var xr6: Float;
        var var1174: Float;
        var cx15: Int;
        var cx16: Float;
        var xr7: Float;
        var dhAll24: Array<tool.DecisionHelper.DecisionElement>;
        var var1189: tool.DecisionHelper.DecisionElement;
        if (this.aTarget == null && this.protege == null) {
            super.behaviourAi();
        }
        if (this.aTarget != null && this.protege != null) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var6 = 99999.0;
            } else {
                if (aTarget2 == null) {
                    var7 = 99999.0;
                } else {
                    var103 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var116 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var7 = var103 * var103 + var116 * var116;
                }
                var6 = Math.sqrt(var7);
            }
            var15 = var6 <= cast(this.runInfos.props.triggerDistance, Float);
        } else {
            var15 = false;
        }
        if (var15 && super.getOldSkill("run").isReady()) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(599785472);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            super.getOldSkill("run").prepare(null);
            return;
        }
        if (this.protege != null) {
            var var135: Float = this.cx - this.lastTCx;
            var7 = (var135 < 0.0 ? -var135 : var135);
            var30 = var7 >= cast(this.runInfos.props.max, Int);
        } else {
            var30 = false;
        }
        if (var30 && super.getOldSkill("run").isReady()) {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(599785472);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
            super.getOldSkill("run").prepare(null);
            return;
        }
        if (this.aTarget != null && this.protege == null) {
            var aTarget3: Entity = this.aTarget;
            if (aTarget3 == null) {
                var163 = 99999.0;
            } else {
                if (aTarget3 == null) {
                    var7 = 99999.0;
                } else {
                    var174 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var189 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var7 = var174 * var174 + var189 * var189;
                }
                var163 = Math.sqrt(var7);
            }
            if (var163 > 2.0) {
                this.move.goto(this.aTarget.cx, this.cy);
                this.lastTCx = this.aTarget.cx;
            } else {
                this.move.stop();
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var33 = null;
            } else {
                var33 = this._level.map;
            }
            if (var33 != null) {
                if (this._level == null) {
                    var204 = null;
                } else {
                    var204 = this._level.map;
                }
                cx2 = this.cx;
                var208 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var204.wid || var208 < 0 || var208 >= var204.hei || var204.collisions[cx2 + var208 * var204.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var36 = null;
                    } else {
                        var36 = this._level.map;
                    }
                    var7 = var36.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var7 && this.dy == 0.0) {
                        var42 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var235 = null;
                            } else {
                                var235 = this._level.map;
                            }
                            var237 = this.cx;
                            var238 = this.cy;
                            var42 = var237 >= 0 && var237 < var235.wid && var238 >= 0 && var238 < var235.hei && var235.collisions[var237 + var238 * var235.wid] & 512 != 0;
                        } else {
                            var42 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var235 = null;
                        } else {
                            var235 = this._level.map;
                        }
                        var237 = this.cx;
                        var238 = this.cy;
                        var42 = var237 >= 0 && var237 < var235.wid && var238 >= 0 && var238 < var235.hei && var235.collisions[var237 + var238 * var235.wid] & 512 != 0;
                    } else {
                        var42 = false;
                    }
                }
            } else {
                var42 = false;
            }
        } else {
            var42 = false;
        }
        if (var42 && super.get_pf() != null && this.protege != null) {
            var cd4: tool.Cooldown = this.cd;
            var var257: Float = 0.2 * this.cd.baseFps;
            if (cd4.fastCheck.exists(599785472)) {
                var47 = true;
            } else {
                var265 = Math.ffloor(var257 * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(599785472);
                if (get4 == null || var265 >= get4.frames || !false) {
                    if (var265 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var265;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(599785472, var265);
                            cd4.fastCheck.set(599785472, cdInst);
                            cd4.cdList.push(cdInst);
                        }
                    }
                }
                var47 = false;
            }
            var284 = !var47;
        } else {
            var284 = false;
        }
        if (var284) {
            var pf: Platform = super.get_pf();
            var var291: Array<Int> = ([] : Array<Int>);
            var intIterator: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (intIterator.hasNext()) {
                var291.push(intIterator.next());
            }
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast var291 : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var305 in 0...dhElementsCount) {
                dhAll = cast dh.all;
                if (!dh.all[var305].out) {
                    dhAll2 = cast dh.all;
                    var312 = dh.all[var305];
                    item2 = var312.item;
                    item3 = cast(var312.item, Int);
                    protege2 = this.protege;
                    var320 = item3 - this.protege.cx;
                    var322 = (var320 < 0.0 ? -var320 : var320);
                    shieldInfos2 = this.shieldInfos;
                    var326 = !(var322 < this.shieldInfos.radius);
                } else {
                    var326 = false;
                }
                if (var326) {
                    dhAll3 = cast dh.all;
                    dh.all[var305].out = true;
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var335 in 0...dhElementsCount2) {
                dhAll4 = cast dh.all;
                if (!dh.all[var335].out) {
                    dhAll5 = cast dh.all;
                    var344 = dh.all[var335];
                    item4 = var344.item;
                    item5 = cast(var344.item, Int);
                    protege3 = this.protege;
                    var352 = item5 - this.protege.cx;
                    dhAll6 = cast dh.all;
                    var355 = dh.all[var335];
                    score2 = var355.score;
                    var360 = (var352 < 0.0 ? -var352 : var352);
                    shieldInfos3 = this.shieldInfos;
                    var355.score = score2 + (this.shieldInfos.radius * 0.5 >= var360 ? 3.0 : 0.0);
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var369 in 0...dhElementsCount3) {
                dhAll7 = cast dh.all;
                if (!dh.all[var369].out) {
                    dhAll8 = cast dh.all;
                    var378 = dh.all[var369];
                    item6 = var378.item;
                    item7 = cast(var378.item, Int);
                    protege4 = this.protege;
                    var386 = item7 - this.protege.cx;
                    dhAll9 = cast dh.all;
                    var389 = dh.all[var369];
                    var389.score += (var386 < 0.0 ? -var386 : var386) * 0.2;
                }
            }
            var dhElementsCount4: Int = dh.elementsCount;
            for (var400 in 0...dhElementsCount4) {
                dhAll10 = cast dh.all;
                if (!dh.all[var400].out) {
                    dhAll11 = cast dh.all;
                    var409 = dh.all[var400];
                    score3 = var409.score;
                    dhAll12 = cast dh.all;
                    var56 = dh.all[var400];
                    item8 = var56.item;
                    item9 = cast(var56.item, Int);
                    if (this.aTarget != null) {
                        aTarget4 = this.aTarget;
                        is2 = Std.is(aTarget4, en.inter.Door);
                        if (!is2 && !Std.is(aTarget4, en.active.EtheralDoorSocle)) {
                            var59 = false;
                        } else {
                            if (this._level == null) {
                                var427 = null;
                            } else {
                                var427 = this._level.map;
                            }
                            cx3 = aTarget4.cx;
                            cy2 = aTarget4.cy;
                            if (cx3 >= 0 && cx3 < var427.wid && cy2 >= 0 && cy2 < var427.hei) {
                                wid2 = var427.wid;
                                var59 = var427.collisions[cx3 + cy2 * var427.wid] & 1 != 0;
                            } else {
                                var59 = true;
                            }
                        }
                        if (var59) {
                            cx4 = aTarget4.cx;
                            var446 = aTarget4.cx - 1;
                            cy3 = aTarget4.cy;
                            var456 = super.sightCheckCase(var446, aTarget4.cy, false, null) || super.sightCheckCase(aTarget4.cx + 1, aTarget4.cy, false, null);
                        } else {
                            cx5 = this.cx;
                            cx6 = this.cx;
                            xr2 = this.xr;
                            var465 = Std.int((cx6 + this.xr) * 24.0 / 24.0);
                            cy4 = this.cy;
                            cy5 = this.cy;
                            yr3 = this.yr;
                            var471 = (cy5 + this.yr) * 24.0;
                            hei2 = this.hei;
                            var478 = Std.int((var471 - this.hei * 0.5) / 24.0);
                            cx7 = aTarget4.cx;
                            cx8 = aTarget4.cx;
                            xr3 = aTarget4.xr;
                            var487 = Std.int((cx8 + aTarget4.xr) * 24.0 / 24.0);
                            cy6 = aTarget4.cy;
                            cy7 = aTarget4.cy;
                            yr4 = aTarget4.yr;
                            var493 = (cy7 + aTarget4.yr) * 24.0;
                            hei3 = aTarget4.hei;
                            var499 = Std.int((var493 - aTarget4.hei * 0.5) / 24.0);
                            if (null != null) {
                                var500 = var465;
                                var66 = var478;
                                var67 = var487;
                                var68 = var499;
                                if (this._level == null) {
                                    var502 = null;
                                } else {
                                    var502 = this._level.map;
                                }
                                if (var465 >= 0 && var465 < var502.wid && var478 >= 0 && var478 < var502.hei) {
                                    if (var465 >= 0 && var465 < var502.wid && var478 >= 0 && var478 < var502.hei) {
                                        wid3 = var502.wid;
                                        var521 = var502.collisions[var465 + var478 * var502.wid] & 1 != 0;
                                    } else {
                                        var521 = true;
                                    }
                                    if (var521) {
                                        wid5 = var502.wid;
                                        if (var502.collisions[var465 + var478 * var502.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var535 = null;
                                                } else {
                                                    var535 = this._level.map;
                                                }
                                                if (var465 >= 0 && var465 < var535.wid && var478 >= 0 && var478 < var535.hei) {
                                                    var541 = var535.collisions;
                                                    var542 = var535.wid;
                                                    var544 = var465 + var478 * var542;
                                                    var546 = var541[var544];
                                                    if (var546 & 8 != 0) {
                                                        if (var465 < 0 || var465 >= var535.wid || var478 + 1 < 0 || var478 + 1 >= var535.hei || var535.collisions[var465 + (var478 + 1) * var535.wid] & 1 != 0) {
                                                            var73 = var465 >= 0 && var465 < var535.wid && var478 - 1 >= 0 && var478 - 1 < var535.hei && var535.collisions[var465 + (var478 - 1) * var535.wid] & 512 != 0;
                                                        } else {
                                                            var73 = true;
                                                        }
                                                    } else {
                                                        var73 = false;
                                                    }
                                                } else {
                                                    var73 = false;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        } else {
                                            var73 = true;
                                        }
                                    } else {
                                        var73 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var535 = null;
                                        } else {
                                            var535 = this._level.map;
                                        }
                                        if (var465 >= 0 && var465 < var535.wid && var478 >= 0 && var478 < var535.hei) {
                                            var541 = var535.collisions;
                                            var542 = var535.wid;
                                            var544 = var465 + var478 * var542;
                                            var546 = var541[var544];
                                            if (var546 & 8 != 0) {
                                                if (var465 < 0 || var465 >= var535.wid || var478 + 1 < 0 || var478 + 1 >= var535.hei || var535.collisions[var465 + (var478 + 1) * var535.wid] & 1 != 0) {
                                                    var73 = var465 >= 0 && var465 < var535.wid && var478 - 1 >= 0 && var478 - 1 < var535.hei && var535.collisions[var465 + (var478 - 1) * var535.wid] & 512 != 0;
                                                } else {
                                                    var73 = true;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        } else {
                                            var73 = false;
                                        }
                                    } else {
                                        var73 = false;
                                    }
                                }
                                if (!var73) {
                                    if (this._level == null) {
                                        var589 = null;
                                    } else {
                                        var589 = this._level.map;
                                    }
                                    var591 = cast(null, Int);
                                    wid6 = var589.wid;
                                    var594 = var465 + var478 * var589.wid;
                                    if (var594 >= var589.fastSpots.length) {
                                        var75 = false;
                                    } else {
                                        fastSpots2 = cast var589.fastSpots;
                                        var76 = var589.fastSpots[var594];
                                        if (var76 != null) {
                                            if (var591 > 31) {
                                                var602 = var76.high;
                                            } else {
                                                var602 = var76.low;
                                            }
                                            var75 = var602 & 1 << var591 != 0;
                                        } else {
                                            var75 = false;
                                        }
                                    }
                                } else {
                                    var75 = true;
                                }
                                if (var75) {
                                    if (this._level == null) {
                                        var608 = null;
                                    } else {
                                        var608 = this._level.map;
                                    }
                                    if (var487 >= 0 && var487 < var608.wid && var499 >= 0 && var499 < var608.hei) {
                                        if (var487 >= 0 && var487 < var608.wid && var499 >= 0 && var499 < var608.hei) {
                                            wid7 = var608.wid;
                                            var630 = var608.collisions[var487 + var499 * var608.wid] & 1 != 0;
                                        } else {
                                            var630 = true;
                                        }
                                        if (var630) {
                                            wid8 = var608.wid;
                                            if (var608.collisions[var487 + var499 * var608.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var44 = null;
                                                    } else {
                                                        var44 = this._level.map;
                                                    }
                                                    if (var487 >= 0 && var487 < var44.wid && var499 >= 0 && var499 < var44.hei) {
                                                        var649 = var44.collisions;
                                                        var650 = var44.wid;
                                                        var652 = var487 + var499 * var650;
                                                        var654 = var649[var652];
                                                        if (var654 & 8 != 0) {
                                                            if (var487 < 0 || var487 >= var44.wid || var499 + 1 < 0 || var499 + 1 >= var44.hei || var44.collisions[var487 + (var499 + 1) * var44.wid] & 1 != 0) {
                                                                var77 = var487 >= 0 && var487 < var44.wid && var499 - 1 >= 0 && var499 - 1 < var44.hei && var44.collisions[var487 + (var499 - 1) * var44.wid] & 512 != 0;
                                                            } else {
                                                                var77 = true;
                                                            }
                                                        } else {
                                                            var77 = false;
                                                        }
                                                    } else {
                                                        var77 = false;
                                                    }
                                                } else {
                                                    var77 = false;
                                                }
                                            } else {
                                                var77 = true;
                                            }
                                        } else {
                                            var77 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var44 = null;
                                            } else {
                                                var44 = this._level.map;
                                            }
                                            if (var487 >= 0 && var487 < var44.wid && var499 >= 0 && var499 < var44.hei) {
                                                var649 = var44.collisions;
                                                var650 = var44.wid;
                                                var652 = var487 + var499 * var650;
                                                var654 = var649[var652];
                                                if (var654 & 8 != 0) {
                                                    if (var487 < 0 || var487 >= var44.wid || var499 + 1 < 0 || var499 + 1 >= var44.hei || var44.collisions[var487 + (var499 + 1) * var44.wid] & 1 != 0) {
                                                        var77 = var487 >= 0 && var487 < var44.wid && var499 - 1 >= 0 && var499 - 1 < var44.hei && var44.collisions[var487 + (var499 - 1) * var44.wid] & 512 != 0;
                                                    } else {
                                                        var77 = true;
                                                    }
                                                } else {
                                                    var77 = false;
                                                }
                                            } else {
                                                var77 = false;
                                            }
                                        } else {
                                            var77 = false;
                                        }
                                    }
                                    if (!var77) {
                                        if (this._level == null) {
                                            var699 = null;
                                        } else {
                                            var699 = this._level.map;
                                        }
                                        var701 = cast(null, Int);
                                        wid9 = var699.wid;
                                        var704 = var487 + var499 * var699.wid;
                                        if (var704 >= var699.fastSpots.length) {
                                            var78 = false;
                                        } else {
                                            fastSpots3 = cast var699.fastSpots;
                                            var709 = var699.fastSpots[var704];
                                            if (var709 != null) {
                                                if (var701 > 31) {
                                                    var713 = var709.high;
                                                } else {
                                                    var713 = var709.low;
                                                }
                                                var78 = var713 & 1 << var701 != 0;
                                            } else {
                                                var78 = false;
                                            }
                                        }
                                    } else {
                                        var78 = true;
                                    }
                                    var718 = !var78;
                                } else {
                                    var718 = true;
                                }
                                if (var718) {
                                    var456 = false;
                                } else {
                                    var721 = var499 - var478;
                                    var722 = var487 - var465;
                                    var724 = (var721 < 0 ? -var721 : var721);
                                    var726 = (var722 < 0 ? -var722 : var722);
                                    var727 = var724 > var726;
                                    if (var724 > var726) {
                                        var500 = var478;
                                        var66 = var465;
                                        var67 = var499;
                                        var68 = var487;
                                    }
                                    if (var67 < var500) {
                                        var728 = var500;
                                        var500 = var67;
                                        var67 = var728;
                                        var729 = var66;
                                        var66 = var68;
                                        var68 = var729;
                                    }
                                    var730 = var67 - var500;
                                    var731 = var68 - var66;
                                    var733 = Math.floor((var68 - var66 < 0 ? -var731 : var731));
                                    var737 = Math.floor(var730 / 2.0);
                                    var82 = var66;
                                    var83 = (var66 < var68 ? 1 : -1);
                                    var738 = true;
                                    if (var727) {
                                        var85 = var67 + 1;
                                        for (var739 in var500...var85) {
                                            if (this._level == null) {
                                                var741 = null;
                                            } else {
                                                var741 = this._level.map;
                                            }
                                            if (var82 >= 0 && var82 < var741.wid && var739 >= 0 && var739 < var741.hei) {
                                                if (var82 >= 0 && var82 < var741.wid && var739 >= 0 && var739 < var741.hei) {
                                                    wid4 = var741.wid;
                                                    var760 = var741.collisions[var82 + var739 * var741.wid] & 1 != 0;
                                                } else {
                                                    var760 = true;
                                                }
                                                if (var760) {
                                                    wid10 = var741.wid;
                                                    if (var741.collisions[var82 + var739 * var741.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var774 = null;
                                                            } else {
                                                                var774 = this._level.map;
                                                            }
                                                            if (var82 >= 0 && var82 < var774.wid && var739 >= 0 && var739 < var774.hei) {
                                                                var780 = var774.collisions;
                                                                var781 = var774.wid;
                                                                var783 = var82 + var739 * var781;
                                                                var785 = var780[var783];
                                                                if (var785 & 8 != 0) {
                                                                    if (var82 < 0 || var82 >= var774.wid || var739 + 1 < 0 || var739 + 1 >= var774.hei || var774.collisions[var82 + (var739 + 1) * var774.wid] & 1 != 0) {
                                                                        var91 = var82 >= 0 && var82 < var774.wid && var739 - 1 >= 0 && var739 - 1 < var774.hei && var774.collisions[var82 + (var739 - 1) * var774.wid] & 512 != 0;
                                                                    } else {
                                                                        var91 = true;
                                                                    }
                                                                } else {
                                                                    var91 = false;
                                                                }
                                                            } else {
                                                                var91 = false;
                                                            }
                                                        } else {
                                                            var91 = false;
                                                        }
                                                    } else {
                                                        var91 = true;
                                                    }
                                                } else {
                                                    var91 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var774 = null;
                                                    } else {
                                                        var774 = this._level.map;
                                                    }
                                                    if (var82 >= 0 && var82 < var774.wid && var739 >= 0 && var739 < var774.hei) {
                                                        var780 = var774.collisions;
                                                        var781 = var774.wid;
                                                        var783 = var82 + var739 * var781;
                                                        var785 = var780[var783];
                                                        if (var785 & 8 != 0) {
                                                            if (var82 < 0 || var82 >= var774.wid || var739 + 1 < 0 || var739 + 1 >= var774.hei || var774.collisions[var82 + (var739 + 1) * var774.wid] & 1 != 0) {
                                                                var91 = var82 >= 0 && var82 < var774.wid && var739 - 1 >= 0 && var739 - 1 < var774.hei && var774.collisions[var82 + (var739 - 1) * var774.wid] & 512 != 0;
                                                            } else {
                                                                var91 = true;
                                                            }
                                                        } else {
                                                            var91 = false;
                                                        }
                                                    } else {
                                                        var91 = false;
                                                    }
                                                } else {
                                                    var91 = false;
                                                }
                                            }
                                            if (!var91) {
                                                if (this._level == null) {
                                                    var828 = null;
                                                } else {
                                                    var828 = this._level.map;
                                                }
                                                var830 = cast(null, Int);
                                                wid11 = var828.wid;
                                                var833 = var82 + var739 * var828.wid;
                                                if (var833 >= var828.fastSpots.length) {
                                                    var93 = false;
                                                } else {
                                                    fastSpots4 = cast var828.fastSpots;
                                                    var838 = var828.fastSpots[var833];
                                                    if (var838 != null) {
                                                        if (var830 > 31) {
                                                            var842 = var838.high;
                                                        } else {
                                                            var842 = var838.low;
                                                        }
                                                        var93 = var842 & 1 << var830 != 0;
                                                    } else {
                                                        var93 = false;
                                                    }
                                                }
                                            } else {
                                                var93 = true;
                                            }
                                            if (!var93) {
                                                var738 = false;
                                                break;
                                            }
                                            var848 = var737 - var733;
                                            var737 = var848;
                                            if (var848 < 0) {
                                                var82 += var83;
                                                var737 += var730;
                                            }
                                        }
                                    } else {
                                        var854 = var67 + 1;
                                        for (var855 in var500...var854) {
                                            if (this._level == null) {
                                                var857 = null;
                                            } else {
                                                var857 = this._level.map;
                                            }
                                            if (var855 >= 0 && var855 < var857.wid && var82 >= 0 && var82 < var857.hei) {
                                                if (var855 >= 0 && var855 < var857.wid && var82 >= 0 && var82 < var857.hei) {
                                                    wid12 = var857.wid;
                                                    var879 = var857.collisions[var855 + var82 * var857.wid] & 1 != 0;
                                                } else {
                                                    var879 = true;
                                                }
                                                if (var879) {
                                                    wid13 = var857.wid;
                                                    if (var857.collisions[var855 + var82 * var857.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var893 = null;
                                                            } else {
                                                                var893 = this._level.map;
                                                            }
                                                            if (var855 >= 0 && var855 < var893.wid && var82 >= 0 && var82 < var893.hei) {
                                                                var899 = var893.collisions;
                                                                var900 = var893.wid;
                                                                var902 = var855 + var82 * var900;
                                                                var904 = var899[var902];
                                                                if (var904 & 8 != 0) {
                                                                    if (var855 < 0 || var855 >= var893.wid || var82 + 1 < 0 || var82 + 1 >= var893.hei || var893.collisions[var855 + (var82 + 1) * var893.wid] & 1 != 0) {
                                                                        var948 = var855 >= 0 && var855 < var893.wid && var82 - 1 >= 0 && var82 - 1 < var893.hei && var893.collisions[var855 + (var82 - 1) * var893.wid] & 512 != 0;
                                                                    } else {
                                                                        var948 = true;
                                                                    }
                                                                } else {
                                                                    var948 = false;
                                                                }
                                                            } else {
                                                                var948 = false;
                                                            }
                                                        } else {
                                                            var948 = false;
                                                        }
                                                    } else {
                                                        var948 = true;
                                                    }
                                                } else {
                                                    var948 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var893 = null;
                                                    } else {
                                                        var893 = this._level.map;
                                                    }
                                                    if (var855 >= 0 && var855 < var893.wid && var82 >= 0 && var82 < var893.hei) {
                                                        var899 = var893.collisions;
                                                        var900 = var893.wid;
                                                        var902 = var855 + var82 * var900;
                                                        var904 = var899[var902];
                                                        if (var904 & 8 != 0) {
                                                            if (var855 < 0 || var855 >= var893.wid || var82 + 1 < 0 || var82 + 1 >= var893.hei || var893.collisions[var855 + (var82 + 1) * var893.wid] & 1 != 0) {
                                                                var948 = var855 >= 0 && var855 < var893.wid && var82 - 1 >= 0 && var82 - 1 < var893.hei && var893.collisions[var855 + (var82 - 1) * var893.wid] & 512 != 0;
                                                            } else {
                                                                var948 = true;
                                                            }
                                                        } else {
                                                            var948 = false;
                                                        }
                                                    } else {
                                                        var948 = false;
                                                    }
                                                } else {
                                                    var948 = false;
                                                }
                                            }
                                            if (!var948) {
                                                if (this._level == null) {
                                                    var950 = null;
                                                } else {
                                                    var950 = this._level.map;
                                                }
                                                var952 = cast(null, Int);
                                                wid14 = var950.wid;
                                                var955 = var855 + var82 * var950.wid;
                                                if (var955 >= var950.fastSpots.length) {
                                                    var958 = false;
                                                } else {
                                                    fastSpots5 = cast var950.fastSpots;
                                                    var961 = var950.fastSpots[var955];
                                                    if (var961 != null) {
                                                        if (var952 > 31) {
                                                            var965 = var961.high;
                                                        } else {
                                                            var965 = var961.low;
                                                        }
                                                        var958 = var965 & 1 << var952 != 0;
                                                    } else {
                                                        var958 = false;
                                                    }
                                                }
                                            } else {
                                                var958 = true;
                                            }
                                            if (!var958) {
                                                var738 = false;
                                                break;
                                            }
                                            var971 = var737 - var733;
                                            var737 = var971;
                                            if (var971 < 0) {
                                                var82 += var83;
                                                var737 += var730;
                                            }
                                        }
                                    }
                                    var456 = var738;
                                }
                            } else {
                                var975 = var465;
                                var976 = var478;
                                var977 = var487;
                                var978 = var499;
                                if (false) {
                                    var94 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var94 = this.isPositionEmpty;
                                }
                                if (var94(var465, var478) && var94(var487, var499)) {
                                    var982 = var499 - var478;
                                    var983 = var487 - var465;
                                    var985 = (var982 < 0 ? -var982 : var982);
                                    var987 = (var983 < 0 ? -var983 : var983);
                                    var988 = var985 > var987;
                                    if (var985 > var987) {
                                        var975 = var478;
                                        var976 = var465;
                                        var977 = var499;
                                        var978 = var487;
                                    }
                                    if (var977 < var975) {
                                        var989 = var975;
                                        var975 = var977;
                                        var977 = var989;
                                        var990 = var976;
                                        var976 = var978;
                                        var978 = var990;
                                    }
                                    var991 = var977 - var975;
                                    var992 = var978 - var976;
                                    var996 = Math.floor((var978 - var976 < 0 ? -var992 : var992));
                                    var1000 = Math.floor(var991 / 2.0);
                                    var1001 = var976;
                                    var1002 = (var976 < var978 ? 1 : -1);
                                    var1003 = true;
                                    if (var988) {
                                        var1006 = var977 + 1;
                                        for (var1007 in var975...var1006) {
                                            var1008 = var94(var1001, var1007);
                                            if (!var1008) {
                                                var1003 = false;
                                                break;
                                            }
                                            var1010 = var1000 - var996;
                                            var1000 = var1010;
                                            if (var1010 < 0) {
                                                var1001 += var1002;
                                                var1000 += var991;
                                            }
                                        }
                                    } else {
                                        var1016 = var977 + 1;
                                        for (var1017 in var975...var1016) {
                                            var1018 = var94(var1017, var1001);
                                            if (!var1018) {
                                                var1003 = false;
                                                break;
                                            }
                                            var1020 = var1000 - var996;
                                            var1000 = var1020;
                                            if (var1020 < 0) {
                                                var1001 += var1002;
                                                var1000 += var991;
                                            }
                                        }
                                    }
                                    var456 = var1003;
                                } else {
                                    var456 = false;
                                }
                            }
                        }
                    } else {
                        var456 = false;
                    }
                    if (var456) {
                        aTarget5 = this.aTarget;
                        var1028 = item9 - this.aTarget.cx;
                        var1033 = (var1028 < 0.0 ? -var1028 : var1028) * 0.33;
                    } else {
                        var1033 = 0.0;
                    }
                    var409.score = score3 + var1033;
                }
            }
            var dhElementsCount5: Int = dh.elementsCount;
            for (var1038 in 0...dhElementsCount5) {
                dhAll13 = cast dh.all;
                if (!dh.all[var1038].out) {
                    dhAll14 = cast dh.all;
                    var1047 = dh.all[var1038];
                    item10 = var1047.item;
                    item11 = cast(var1047.item, Int);
                    dhAll15 = cast dh.all;
                    var1054 = dh.all[var1038];
                    var1054.score += (this.cx < this.protege.cx && item11 < this.protege.cx || this.protege.cx < this.cx && this.protege.cx < item11 ? 1.0 : 0.0);
                }
            }
            var dhElementsCount6: Int = dh.elementsCount;
            for (var1072 in 0...dhElementsCount6) {
                dhAll16 = cast dh.all;
                if (!dh.all[var1072].out) {
                    dhAll17 = cast dh.all;
                    var1081 = dh.all[var1072];
                    item12 = var1081.item;
                    item13 = cast(var1081.item, Int);
                    dhAll18 = cast dh.all;
                    var1088 = dh.all[var1072];
                    score4 = var1088.score;
                    protege5 = this.protege;
                    var1088.score = score4 + (this.protege.dir == 1 && item13 < this.protege.cx || this.protege.dir == -1 && this.protege.cx < item13 ? 2.0 : 0.0);
                }
            }
            if (this.aTarget != null) {
                dhElementsCount7 = dh.elementsCount;
                for (var1107 in 0...dhElementsCount7) {
                    dhAll19 = cast dh.all;
                    if (!dh.all[var1107].out) {
                        dhAll20 = cast dh.all;
                        var1116 = dh.all[var1107];
                        item14 = var1116.item;
                        item15 = cast(var1116.item, Int);
                        aTarget6 = this.aTarget;
                        var1124 = item15 - this.aTarget.cx;
                        dhAll21 = cast dh.all;
                        var1127 = dh.all[var1107];
                        var1127.score += (var1124 < 0.0 ? -var1124 : var1124) * 0.75;
                    }
                }
                dhElementsCount8 = dh.elementsCount;
                for (var1138 in 0...dhElementsCount8) {
                    dhAll22 = cast dh.all;
                    if (!dh.all[var1138].out) {
                        dhAll23 = cast dh.all;
                        var1147 = dh.all[var1138];
                        item16 = var1147.item;
                        item17 = cast(var1147.item, Int);
                        aTarget7 = this.aTarget;
                        if (aTarget7 == null) {
                            var1153 = this.dir;
                        } else {
                            cx9 = this.cx;
                            cx10 = this.cx;
                            xr4 = this.xr;
                            var1157 = cx10 + this.xr;
                            cx11 = aTarget7.cx;
                            cx12 = aTarget7.cx;
                            xr5 = aTarget7.xr;
                            var1153 = ((cx12 + aTarget7.xr) * 24.0 < var1157 * 24.0 ? -1 : 1);
                        }
                        if (var1153 == 1 && item17 < this.protege.cx) {
                            var1186 = true;
                        } else {
                            aTarget8 = this.aTarget;
                            if (aTarget8 == null) {
                                var1170 = this.dir;
                            } else {
                                cx13 = this.cx;
                                cx14 = this.cx;
                                xr6 = this.xr;
                                var1174 = cx14 + this.xr;
                                cx15 = aTarget8.cx;
                                cx16 = aTarget8.cx;
                                xr7 = aTarget8.xr;
                                var1170 = ((cx16 + aTarget8.xr) * 24.0 < var1174 * 24.0 ? -1 : 1);
                            }
                            var1186 = var1170 == -1 && this.protege.cx < item17;
                        }
                        dhAll24 = cast dh.all;
                        var1189 = dh.all[var1138];
                        var1189.score += (var1186 ? 10.0 : 0.0);
                    }
                }
            }
            var x: Null<Int> = dh.getBest();
            if (x != null) {
                this.move.goto(cast(x, Int), this.cy);
                this.lastTCx = cast(x, Int);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var protege2: en.Mob;
        var var19: Bool;
        var var17: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var118: Bool;
        var var126: Int;
        var var137: Int;
        var var146: Int;
        var var157: Int;
        var var158: Int;
        var var34: Int;
        var var35: Int;
        var var36: Int;
        var var160: LevelMap;
        var var22: LevelMap;
        var var42: Bool;
        var var246: LevelMap;
        var var248: Int;
        var var251: Int;
        var var45: Bool;
        var var46: SpotFlags;
        var var256: Int;
        var var262: LevelMap;
        var var40: LevelMap;
        var var49: Bool;
        var var353: LevelMap;
        var var355: Int;
        var var358: Int;
        var var50: Bool;
        var var363: SpotFlags;
        var var367: Int;
        var var372: Bool;
        var var375: Int;
        var var376: Int;
        var var378: Int;
        var var380: Int;
        var var381: Bool;
        var var382: Int;
        var var383: Int;
        var var384: Int;
        var var385: Int;
        var var387: Int;
        var var391: Int;
        var var54: Int;
        var var55: Int;
        var var392: Bool;
        var var57: Int;
        var var395: LevelMap;
        var wid2: Int;
        var var414: Bool;
        var wid3: Int;
        var var428: LevelMap;
        var var434: Array<Int>;
        var var435: Int;
        var var437: Int;
        var var439: Int;
        var var63: Bool;
        var var482: LevelMap;
        var var484: Int;
        var wid4: Int;
        var var487: Int;
        var var65: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var492: SpotFlags;
        var var496: Int;
        var var502: Int;
        var var508: Int;
        var var511: LevelMap;
        var wid5: Int;
        var var533: Bool;
        var wid6: Int;
        var var547: LevelMap;
        var var553: Array<Int>;
        var var554: Int;
        var var556: Int;
        var var558: Int;
        var var602: Bool;
        var var604: LevelMap;
        var var606: Int;
        var wid7: Int;
        var var609: Int;
        var var612: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var615: SpotFlags;
        var var619: Int;
        var var625: Int;
        var var629: Int;
        var var630: Int;
        var var631: Int;
        var var632: Int;
        var var66: ((Int, Int) -> Bool);
        var var636: Int;
        var var637: Int;
        var var639: Int;
        var var641: Int;
        var var642: Bool;
        var var643: Int;
        var var644: Int;
        var var645: Int;
        var var646: Int;
        var var650: Int;
        var var654: Int;
        var var655: Int;
        var var656: Int;
        var var657: Bool;
        var var660: Int;
        var var662: Bool;
        var var664: Int;
        var var670: Int;
        var var672: Bool;
        var var674: Int;
        var var679: Bool;
        var cd2: tool.Cooldown;
        var var697: Float;
        var var701: Bool;
        var var706: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var725: Bool;
        var var741: Float;
        var var743: Float;
        var cx3: Int;
        var cx4: Float;
        var xr2: Float;
        var var748: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var753: Float;
        var cy3: Int;
        var cy4: Float;
        var yr2: Float;
        var var757: Float;
        var hei2: Float;
        var var759: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var763: Float;
        var eHei: Float;
        var var765: Float;
        var var773: Bool;
        var is2: Bool;
        var var802: Bool;
        var var782: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid8: Int;
        var eCx4: Int;
        var var805: Int;
        var eCy4: Int;
        var var818: Bool;
        var cx5: Int;
        var cx6: Float;
        var xr3: Float;
        var var827: Int;
        var cy5: Int;
        var cy6: Float;
        var yr3: Float;
        var var833: Float;
        var hei3: Float;
        var var840: Int;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var849: Int;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var855: Float;
        var eHei2: Float;
        var var862: Int;
        var var863: Int;
        var var864: Int;
        var var865: Int;
        var var866: Int;
        var var868: LevelMap;
        var wid9: Int;
        var var890: Bool;
        var wid10: Int;
        var var904: LevelMap;
        var var910: Array<Int>;
        var var911: Int;
        var var913: Int;
        var var915: Int;
        var var959: Bool;
        var var961: LevelMap;
        var var963: Int;
        var wid11: Int;
        var var966: Int;
        var var968: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var971: SpotFlags;
        var var975: Int;
        var var981: LevelMap;
        var wid12: Int;
        var var1003: Bool;
        var wid13: Int;
        var var1017: LevelMap;
        var var1023: Array<Int>;
        var var1024: Int;
        var var1026: Int;
        var var1028: Int;
        var var1072: Bool;
        var var1074: LevelMap;
        var var1076: Int;
        var wid14: Int;
        var var1079: Int;
        var var1082: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1085: SpotFlags;
        var var1089: Int;
        var var1094: Bool;
        var var1097: Int;
        var var1098: Int;
        var var1100: Int;
        var var1102: Int;
        var var1103: Bool;
        var var1104: Int;
        var var1105: Int;
        var var1106: Int;
        var var1107: Int;
        var var1111: Int;
        var var1115: Int;
        var var1116: Int;
        var var1117: Int;
        var var1118: Bool;
        var var1121: Int;
        var var1124: LevelMap;
        var wid15: Int;
        var var1146: Bool;
        var wid16: Int;
        var var1160: LevelMap;
        var var1166: Array<Int>;
        var var1167: Int;
        var var1169: Int;
        var var1171: Int;
        var var78: Bool;
        var var1215: LevelMap;
        var var1217: Int;
        var wid17: Int;
        var var1220: Int;
        var var80: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var1225: SpotFlags;
        var var1229: Int;
        var var1235: Int;
        var var1241: Int;
        var var1244: LevelMap;
        var wid18: Int;
        var var1266: Bool;
        var wid19: Int;
        var var1280: LevelMap;
        var var1286: Array<Int>;
        var var1287: Int;
        var var1289: Int;
        var var1291: Int;
        var var1335: Bool;
        var var1337: LevelMap;
        var var1339: Int;
        var wid20: Int;
        var var1342: Int;
        var var1345: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var1348: SpotFlags;
        var var1352: Int;
        var var1358: Int;
        var var1362: Int;
        var var1363: Int;
        var var1364: Int;
        var var1365: Int;
        var var1366: ((Int, Int) -> Bool);
        var var1370: Int;
        var var1371: Int;
        var var1373: Int;
        var var1375: Int;
        var var1376: Bool;
        var var1377: Int;
        var var1378: Int;
        var var1379: Int;
        var var1380: Int;
        var var1384: Int;
        var var1388: Int;
        var var1389: Int;
        var var1390: Int;
        var var1391: Bool;
        var var1394: Int;
        var var1396: Bool;
        var var1398: Int;
        var var1404: Int;
        var var1406: Bool;
        var var1408: Int;
        var var1413: Bool;
        var var1427: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var protege4: en.Mob;
        var var1456: Float;
        var var1458: Float;
        var var1468: Float;
        var var1482: Float;
        var var1489: Bool;
        var protege5: en.Mob;
        var protege6: en.Mob;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(199229440)) {
            super.disableRepellingForS(0.1, true);
        }
        if (this.protege != null) {
            var protege3: en.Mob = this.protege;
            if (protege3.life > 0 && !protege3.destroyed) {
                protege2 = this.protege;
                if (!Std.is(protege2, en.inter.Door) && !Std.is(protege2, en.active.EtheralDoorSocle)) {
                    var19 = false;
                } else {
                    if (this._level == null) {
                        var17 = null;
                    } else {
                        var17 = this._level.map;
                    }
                    cx2 = protege2.cx;
                    cy2 = protege2.cy;
                    var19 = cx2 < 0 || cx2 >= var17.wid || cy2 < 0 || cy2 >= var17.hei || var17.collisions[cx2 + cy2 * var17.wid] & 1 != 0;
                }
                if (var19) {
                    var118 = super.sightCheckCase(protege2.cx - 1, protege2.cy, false, null) || super.sightCheckCase(protege2.cx + 1, protege2.cy, false, null);
                } else {
                    var126 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var137 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var146 = Std.int((protege2.cx + protege2.xr) * 24.0 / 24.0);
                    var157 = Std.int(((protege2.cy + protege2.yr) * 24.0 - protege2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var158 = var126;
                        var34 = var137;
                        var35 = var146;
                        var36 = var157;
                        if (this._level == null) {
                            var160 = null;
                        } else {
                            var160 = this._level.map;
                        }
                        if (var126 >= 0 && var126 < var160.wid && var137 >= 0 && var137 < var160.hei) {
                            if (var126 < 0 || var126 >= var160.wid || var137 < 0 || var137 >= var160.hei || var160.collisions[var126 + var137 * var160.wid] & 1 != 0 && var160.collisions[var126 + var137 * var160.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var22 = null;
                                    } else {
                                        var22 = this._level.map;
                                    }
                                    if (var126 >= 0 && var126 < var22.wid && var137 >= 0 && var137 < var22.hei) {
                                        if (var22.collisions[var126 + var137 * var22.wid] & 8 != 0) {
                                            if (var126 < 0 || var126 >= var22.wid || var137 + 1 < 0 || var137 + 1 >= var22.hei || var22.collisions[var126 + (var137 + 1) * var22.wid] & 1 != 0) {
                                                var42 = var126 >= 0 && var126 < var22.wid && var137 - 1 >= 0 && var137 - 1 < var22.hei && var22.collisions[var126 + (var137 - 1) * var22.wid] & 512 != 0;
                                            } else {
                                                var42 = true;
                                            }
                                        } else {
                                            var42 = false;
                                        }
                                    } else {
                                        var42 = false;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var22 = null;
                                } else {
                                    var22 = this._level.map;
                                }
                                if (var126 >= 0 && var126 < var22.wid && var137 >= 0 && var137 < var22.hei) {
                                    if (var22.collisions[var126 + var137 * var22.wid] & 8 != 0) {
                                        if (var126 < 0 || var126 >= var22.wid || var137 + 1 < 0 || var137 + 1 >= var22.hei || var22.collisions[var126 + (var137 + 1) * var22.wid] & 1 != 0) {
                                            var42 = var126 >= 0 && var126 < var22.wid && var137 - 1 >= 0 && var137 - 1 < var22.hei && var22.collisions[var126 + (var137 - 1) * var22.wid] & 512 != 0;
                                        } else {
                                            var42 = true;
                                        }
                                    } else {
                                        var42 = false;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = false;
                            }
                        }
                        if (!var42) {
                            if (this._level == null) {
                                var246 = null;
                            } else {
                                var246 = this._level.map;
                            }
                            var248 = cast(null, Int);
                            var251 = var126 + var137 * var246.wid;
                            if (var251 >= var246.fastSpots.length) {
                                var45 = false;
                            } else {
                                var46 = var246.fastSpots[var251];
                                if (var46 != null) {
                                    if (var248 > 31) {
                                        var256 = var46.high;
                                    } else {
                                        var256 = var46.low;
                                    }
                                    var45 = var256 & 1 << var248 != 0;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            var45 = true;
                        }
                        if (var45) {
                            if (this._level == null) {
                                var262 = null;
                            } else {
                                var262 = this._level.map;
                            }
                            if (var146 >= 0 && var146 < var262.wid && var157 >= 0 && var157 < var262.hei) {
                                if (var146 < 0 || var146 >= var262.wid || var157 < 0 || var157 >= var262.hei || var262.collisions[var146 + var157 * var262.wid] & 1 != 0 && var262.collisions[var146 + var157 * var262.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var40 = null;
                                        } else {
                                            var40 = this._level.map;
                                        }
                                        if (var146 >= 0 && var146 < var40.wid && var157 >= 0 && var157 < var40.hei) {
                                            if (var40.collisions[var146 + var157 * var40.wid] & 8 != 0) {
                                                if (var146 < 0 || var146 >= var40.wid || var157 + 1 < 0 || var157 + 1 >= var40.hei || var40.collisions[var146 + (var157 + 1) * var40.wid] & 1 != 0) {
                                                    var49 = var146 >= 0 && var146 < var40.wid && var157 - 1 >= 0 && var157 - 1 < var40.hei && var40.collisions[var146 + (var157 - 1) * var40.wid] & 512 != 0;
                                                } else {
                                                    var49 = true;
                                                }
                                            } else {
                                                var49 = false;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var40 = null;
                                    } else {
                                        var40 = this._level.map;
                                    }
                                    if (var146 >= 0 && var146 < var40.wid && var157 >= 0 && var157 < var40.hei) {
                                        if (var40.collisions[var146 + var157 * var40.wid] & 8 != 0) {
                                            if (var146 < 0 || var146 >= var40.wid || var157 + 1 < 0 || var157 + 1 >= var40.hei || var40.collisions[var146 + (var157 + 1) * var40.wid] & 1 != 0) {
                                                var49 = var146 >= 0 && var146 < var40.wid && var157 - 1 >= 0 && var157 - 1 < var40.hei && var40.collisions[var146 + (var157 - 1) * var40.wid] & 512 != 0;
                                            } else {
                                                var49 = true;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            }
                            if (!var49) {
                                if (this._level == null) {
                                    var353 = null;
                                } else {
                                    var353 = this._level.map;
                                }
                                var355 = cast(null, Int);
                                var358 = var146 + var157 * var353.wid;
                                if (var358 >= var353.fastSpots.length) {
                                    var50 = false;
                                } else {
                                    var363 = var353.fastSpots[var358];
                                    if (var363 != null) {
                                        if (var355 > 31) {
                                            var367 = var363.high;
                                        } else {
                                            var367 = var363.low;
                                        }
                                        var50 = var367 & 1 << var355 != 0;
                                    } else {
                                        var50 = false;
                                    }
                                }
                            } else {
                                var50 = true;
                            }
                            var372 = !var50;
                        } else {
                            var372 = true;
                        }
                        if (var372) {
                            var118 = false;
                        } else {
                            var375 = var157 - var137;
                            var376 = var146 - var126;
                            var378 = (var375 < 0 ? -var375 : var375);
                            var380 = (var376 < 0 ? -var376 : var376);
                            var381 = var378 > var380;
                            if (var378 > var380) {
                                var158 = var137;
                                var34 = var126;
                                var35 = var157;
                                var36 = var146;
                            }
                            if (var35 < var158) {
                                var382 = var158;
                                var158 = var35;
                                var35 = var382;
                                var383 = var34;
                                var34 = var36;
                                var36 = var383;
                            }
                            var384 = var35 - var158;
                            var385 = var36 - var34;
                            var387 = Math.floor((var36 - var34 < 0 ? -var385 : var385));
                            var391 = Math.floor(var384 / 2.0);
                            var54 = var34;
                            var55 = (var34 < var36 ? 1 : -1);
                            var392 = true;
                            if (var381) {
                                var57 = var35 + 1;
                                for (var393 in var158...var57) {
                                    if (this._level == null) {
                                        var395 = null;
                                    } else {
                                        var395 = this._level.map;
                                    }
                                    if (var54 >= 0 && var54 < var395.wid && var393 >= 0 && var393 < var395.hei) {
                                        if (var54 >= 0 && var54 < var395.wid && var393 >= 0 && var393 < var395.hei) {
                                            wid2 = var395.wid;
                                            var414 = var395.collisions[var54 + var393 * var395.wid] & 1 != 0;
                                        } else {
                                            var414 = true;
                                        }
                                        if (var414) {
                                            wid3 = var395.wid;
                                            if (var395.collisions[var54 + var393 * var395.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var428 = null;
                                                    } else {
                                                        var428 = this._level.map;
                                                    }
                                                    if (var54 >= 0 && var54 < var428.wid && var393 >= 0 && var393 < var428.hei) {
                                                        var434 = var428.collisions;
                                                        var435 = var428.wid;
                                                        var437 = var54 + var393 * var435;
                                                        var439 = var434[var437];
                                                        if (var439 & 8 != 0) {
                                                            if (var54 < 0 || var54 >= var428.wid || var393 + 1 < 0 || var393 + 1 >= var428.hei || var428.collisions[var54 + (var393 + 1) * var428.wid] & 1 != 0) {
                                                                var63 = var54 >= 0 && var54 < var428.wid && var393 - 1 >= 0 && var393 - 1 < var428.hei && var428.collisions[var54 + (var393 - 1) * var428.wid] & 512 != 0;
                                                            } else {
                                                                var63 = true;
                                                            }
                                                        } else {
                                                            var63 = false;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var428 = null;
                                            } else {
                                                var428 = this._level.map;
                                            }
                                            if (var54 >= 0 && var54 < var428.wid && var393 >= 0 && var393 < var428.hei) {
                                                var434 = var428.collisions;
                                                var435 = var428.wid;
                                                var437 = var54 + var393 * var435;
                                                var439 = var434[var437];
                                                if (var439 & 8 != 0) {
                                                    if (var54 < 0 || var54 >= var428.wid || var393 + 1 < 0 || var393 + 1 >= var428.hei || var428.collisions[var54 + (var393 + 1) * var428.wid] & 1 != 0) {
                                                        var63 = var54 >= 0 && var54 < var428.wid && var393 - 1 >= 0 && var393 - 1 < var428.hei && var428.collisions[var54 + (var393 - 1) * var428.wid] & 512 != 0;
                                                    } else {
                                                        var63 = true;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                    if (!var63) {
                                        if (this._level == null) {
                                            var482 = null;
                                        } else {
                                            var482 = this._level.map;
                                        }
                                        var484 = cast(null, Int);
                                        wid4 = var482.wid;
                                        var487 = var54 + var393 * var482.wid;
                                        if (var487 >= var482.fastSpots.length) {
                                            var65 = false;
                                        } else {
                                            fastSpots2 = cast var482.fastSpots;
                                            var492 = var482.fastSpots[var487];
                                            if (var492 != null) {
                                                if (var484 > 31) {
                                                    var496 = var492.high;
                                                } else {
                                                    var496 = var492.low;
                                                }
                                                var65 = var496 & 1 << var484 != 0;
                                            } else {
                                                var65 = false;
                                            }
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                    if (!var65) {
                                        var392 = false;
                                        break;
                                    }
                                    var502 = var391 - var387;
                                    var391 = var502;
                                    if (var502 < 0) {
                                        var54 += var55;
                                        var391 += var384;
                                    }
                                }
                            } else {
                                var508 = var35 + 1;
                                for (var509 in var158...var508) {
                                    if (this._level == null) {
                                        var511 = null;
                                    } else {
                                        var511 = this._level.map;
                                    }
                                    if (var509 >= 0 && var509 < var511.wid && var54 >= 0 && var54 < var511.hei) {
                                        if (var509 >= 0 && var509 < var511.wid && var54 >= 0 && var54 < var511.hei) {
                                            wid5 = var511.wid;
                                            var533 = var511.collisions[var509 + var54 * var511.wid] & 1 != 0;
                                        } else {
                                            var533 = true;
                                        }
                                        if (var533) {
                                            wid6 = var511.wid;
                                            if (var511.collisions[var509 + var54 * var511.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var547 = null;
                                                    } else {
                                                        var547 = this._level.map;
                                                    }
                                                    if (var509 >= 0 && var509 < var547.wid && var54 >= 0 && var54 < var547.hei) {
                                                        var553 = var547.collisions;
                                                        var554 = var547.wid;
                                                        var556 = var509 + var54 * var554;
                                                        var558 = var553[var556];
                                                        if (var558 & 8 != 0) {
                                                            if (var509 < 0 || var509 >= var547.wid || var54 + 1 < 0 || var54 + 1 >= var547.hei || var547.collisions[var509 + (var54 + 1) * var547.wid] & 1 != 0) {
                                                                var602 = var509 >= 0 && var509 < var547.wid && var54 - 1 >= 0 && var54 - 1 < var547.hei && var547.collisions[var509 + (var54 - 1) * var547.wid] & 512 != 0;
                                                            } else {
                                                                var602 = true;
                                                            }
                                                        } else {
                                                            var602 = false;
                                                        }
                                                    } else {
                                                        var602 = false;
                                                    }
                                                } else {
                                                    var602 = false;
                                                }
                                            } else {
                                                var602 = true;
                                            }
                                        } else {
                                            var602 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var547 = null;
                                            } else {
                                                var547 = this._level.map;
                                            }
                                            if (var509 >= 0 && var509 < var547.wid && var54 >= 0 && var54 < var547.hei) {
                                                var553 = var547.collisions;
                                                var554 = var547.wid;
                                                var556 = var509 + var54 * var554;
                                                var558 = var553[var556];
                                                if (var558 & 8 != 0) {
                                                    if (var509 < 0 || var509 >= var547.wid || var54 + 1 < 0 || var54 + 1 >= var547.hei || var547.collisions[var509 + (var54 + 1) * var547.wid] & 1 != 0) {
                                                        var602 = var509 >= 0 && var509 < var547.wid && var54 - 1 >= 0 && var54 - 1 < var547.hei && var547.collisions[var509 + (var54 - 1) * var547.wid] & 512 != 0;
                                                    } else {
                                                        var602 = true;
                                                    }
                                                } else {
                                                    var602 = false;
                                                }
                                            } else {
                                                var602 = false;
                                            }
                                        } else {
                                            var602 = false;
                                        }
                                    }
                                    if (!var602) {
                                        if (this._level == null) {
                                            var604 = null;
                                        } else {
                                            var604 = this._level.map;
                                        }
                                        var606 = cast(null, Int);
                                        wid7 = var604.wid;
                                        var609 = var509 + var54 * var604.wid;
                                        if (var609 >= var604.fastSpots.length) {
                                            var612 = false;
                                        } else {
                                            fastSpots3 = cast var604.fastSpots;
                                            var615 = var604.fastSpots[var609];
                                            if (var615 != null) {
                                                if (var606 > 31) {
                                                    var619 = var615.high;
                                                } else {
                                                    var619 = var615.low;
                                                }
                                                var612 = var619 & 1 << var606 != 0;
                                            } else {
                                                var612 = false;
                                            }
                                        }
                                    } else {
                                        var612 = true;
                                    }
                                    if (!var612) {
                                        var392 = false;
                                        break;
                                    }
                                    var625 = var391 - var387;
                                    var391 = var625;
                                    if (var625 < 0) {
                                        var54 += var55;
                                        var391 += var384;
                                    }
                                }
                            }
                            var118 = var392;
                        }
                    } else {
                        var629 = var126;
                        var630 = var137;
                        var631 = var146;
                        var632 = var157;
                        if (false) {
                            var66 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var66 = this.isPositionEmpty;
                        }
                        if (var66(var126, var137) && var66(var146, var157)) {
                            var636 = var157 - var137;
                            var637 = var146 - var126;
                            var639 = (var636 < 0 ? -var636 : var636);
                            var641 = (var637 < 0 ? -var637 : var637);
                            var642 = var639 > var641;
                            if (var639 > var641) {
                                var629 = var137;
                                var630 = var126;
                                var631 = var157;
                                var632 = var146;
                            }
                            if (var631 < var629) {
                                var643 = var629;
                                var629 = var631;
                                var631 = var643;
                                var644 = var630;
                                var630 = var632;
                                var632 = var644;
                            }
                            var645 = var631 - var629;
                            var646 = var632 - var630;
                            var650 = Math.floor((var632 - var630 < 0 ? -var646 : var646));
                            var654 = Math.floor(var645 / 2.0);
                            var655 = var630;
                            var656 = (var630 < var632 ? 1 : -1);
                            var657 = true;
                            if (var642) {
                                var660 = var631 + 1;
                                for (var661 in var629...var660) {
                                    var662 = var66(var655, var661);
                                    if (!var662) {
                                        var657 = false;
                                        break;
                                    }
                                    var664 = var654 - var650;
                                    var654 = var664;
                                    if (var664 < 0) {
                                        var655 += var656;
                                        var654 += var645;
                                    }
                                }
                            } else {
                                var670 = var631 + 1;
                                for (var671 in var629...var670) {
                                    var672 = var66(var671, var655);
                                    if (!var672) {
                                        var657 = false;
                                        break;
                                    }
                                    var674 = var654 - var650;
                                    var654 = var674;
                                    if (var674 < 0) {
                                        var655 += var656;
                                        var654 += var645;
                                    }
                                }
                            }
                            var118 = var657;
                        } else {
                            var118 = false;
                        }
                    }
                }
                var679 = !var118;
            } else {
                var679 = true;
            }
        } else {
            var679 = false;
        }
        if (var679) {
            this.protege = null;
        }
        if (this.protege == null && !this.isOutOfGame && !super.isUnconscious()) {
            if (this.affects[23].length <= 0) {
                cd2 = this.cd;
                var697 = cast(this.shieldInfos.props.tick, Float) * this.cd.baseFps;
                if (cd2.fastCheck.exists(601882624)) {
                    var701 = true;
                } else {
                    var706 = Math.ffloor(var697 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(601882624);
                    if (get2 == null || var706 >= get2.frames || !false) {
                        if (var706 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var706;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(601882624, var706);
                                cd2.fastCheck.set(601882624, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var701 = false;
                }
                var725 = !var701;
            } else {
                var725 = false;
            }
        } else {
            var725 = false;
        }
        if (var725) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                if (e.life > 0 && !e.destroyed && e != this) {
                    if (e == null) {
                        var741 = 99999.0;
                    } else {
                        if (e == null) {
                            var743 = 99999.0;
                        } else {
                            cx3 = this.cx;
                            cx4 = this.cx;
                            xr2 = this.xr;
                            var748 = cx4 + this.xr;
                            eCx = e.cx;
                            eCx2 = e.cx;
                            eXr = e.xr;
                            var753 = var748 - (eCx2 + e.xr);
                            cy3 = this.cy;
                            cy4 = this.cy;
                            yr2 = this.yr;
                            var757 = cy4 + this.yr;
                            hei2 = this.hei;
                            var759 = var757 - 0.020833333333333332 * this.hei;
                            eCy = e.cy;
                            eCy2 = e.cy;
                            eYr = e.yr;
                            var763 = eCy2 + e.yr;
                            eHei = e.hei;
                            var765 = var763 - 0.020833333333333332 * e.hei;
                            var743 = var753 * var753 + (var759 - var765) * (var759 - var765);
                        }
                        var741 = Math.sqrt(var743);
                    }
                    var773 = var741 > this.shieldInfos.radius;
                } else {
                    var773 = true;
                }
                if (!var773 && !Std.is(e, en.mob.Defender)) {
                    is2 = Std.is(e, en.inter.Door);
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var802 = false;
                    } else {
                        if (this._level == null) {
                            var782 = null;
                        } else {
                            var782 = this._level.map;
                        }
                        eCx3 = e.cx;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var782.wid && eCy3 >= 0 && eCy3 < var782.hei) {
                            wid8 = var782.wid;
                            var802 = var782.collisions[eCx3 + eCy3 * var782.wid] & 1 != 0;
                        } else {
                            var802 = true;
                        }
                    }
                    if (var802) {
                        eCx4 = e.cx;
                        var805 = e.cx - 1;
                        eCy4 = e.cy;
                        var818 = super.sightCheckCase(var805, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        cx5 = this.cx;
                        cx6 = this.cx;
                        xr3 = this.xr;
                        var827 = Std.int((cx6 + this.xr) * 24.0 / 24.0);
                        cy5 = this.cy;
                        cy6 = this.cy;
                        yr3 = this.yr;
                        var833 = (cy6 + this.yr) * 24.0;
                        hei3 = this.hei;
                        var840 = Std.int((var833 - this.hei * 0.5) / 24.0);
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr2 = e.xr;
                        var849 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        eCy5 = e.cy;
                        eCy6 = e.cy;
                        eYr2 = e.yr;
                        var855 = (eCy6 + e.yr) * 24.0;
                        eHei2 = e.hei;
                        var862 = Std.int((var855 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var863 = var827;
                            var864 = var840;
                            var865 = var849;
                            var866 = var862;
                            if (this._level == null) {
                                var868 = null;
                            } else {
                                var868 = this._level.map;
                            }
                            if (var827 >= 0 && var827 < var868.wid && var840 >= 0 && var840 < var868.hei) {
                                if (var827 >= 0 && var827 < var868.wid && var840 >= 0 && var840 < var868.hei) {
                                    wid9 = var868.wid;
                                    var890 = var868.collisions[var827 + var840 * var868.wid] & 1 != 0;
                                } else {
                                    var890 = true;
                                }
                                if (var890) {
                                    wid10 = var868.wid;
                                    if (var868.collisions[var827 + var840 * var868.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var904 = null;
                                            } else {
                                                var904 = this._level.map;
                                            }
                                            if (var827 >= 0 && var827 < var904.wid && var840 >= 0 && var840 < var904.hei) {
                                                var910 = var904.collisions;
                                                var911 = var904.wid;
                                                var913 = var827 + var840 * var911;
                                                var915 = var910[var913];
                                                if (var915 & 8 != 0) {
                                                    if (var827 < 0 || var827 >= var904.wid || var840 + 1 < 0 || var840 + 1 >= var904.hei || var904.collisions[var827 + (var840 + 1) * var904.wid] & 1 != 0) {
                                                        var959 = var827 >= 0 && var827 < var904.wid && var840 - 1 >= 0 && var840 - 1 < var904.hei && var904.collisions[var827 + (var840 - 1) * var904.wid] & 512 != 0;
                                                    } else {
                                                        var959 = true;
                                                    }
                                                } else {
                                                    var959 = false;
                                                }
                                            } else {
                                                var959 = false;
                                            }
                                        } else {
                                            var959 = false;
                                        }
                                    } else {
                                        var959 = true;
                                    }
                                } else {
                                    var959 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var904 = null;
                                    } else {
                                        var904 = this._level.map;
                                    }
                                    if (var827 >= 0 && var827 < var904.wid && var840 >= 0 && var840 < var904.hei) {
                                        var910 = var904.collisions;
                                        var911 = var904.wid;
                                        var913 = var827 + var840 * var911;
                                        var915 = var910[var913];
                                        if (var915 & 8 != 0) {
                                            if (var827 < 0 || var827 >= var904.wid || var840 + 1 < 0 || var840 + 1 >= var904.hei || var904.collisions[var827 + (var840 + 1) * var904.wid] & 1 != 0) {
                                                var959 = var827 >= 0 && var827 < var904.wid && var840 - 1 >= 0 && var840 - 1 < var904.hei && var904.collisions[var827 + (var840 - 1) * var904.wid] & 512 != 0;
                                            } else {
                                                var959 = true;
                                            }
                                        } else {
                                            var959 = false;
                                        }
                                    } else {
                                        var959 = false;
                                    }
                                } else {
                                    var959 = false;
                                }
                            }
                            if (!var959) {
                                if (this._level == null) {
                                    var961 = null;
                                } else {
                                    var961 = this._level.map;
                                }
                                var963 = cast(null, Int);
                                wid11 = var961.wid;
                                var966 = var827 + var840 * var961.wid;
                                if (var966 >= var961.fastSpots.length) {
                                    var968 = false;
                                } else {
                                    fastSpots4 = cast var961.fastSpots;
                                    var971 = var961.fastSpots[var966];
                                    if (var971 != null) {
                                        if (var963 > 31) {
                                            var975 = var971.high;
                                        } else {
                                            var975 = var971.low;
                                        }
                                        var968 = var975 & 1 << var963 != 0;
                                    } else {
                                        var968 = false;
                                    }
                                }
                            } else {
                                var968 = true;
                            }
                            if (var968) {
                                if (this._level == null) {
                                    var981 = null;
                                } else {
                                    var981 = this._level.map;
                                }
                                if (var849 >= 0 && var849 < var981.wid && var862 >= 0 && var862 < var981.hei) {
                                    if (var849 >= 0 && var849 < var981.wid && var862 >= 0 && var862 < var981.hei) {
                                        wid12 = var981.wid;
                                        var1003 = var981.collisions[var849 + var862 * var981.wid] & 1 != 0;
                                    } else {
                                        var1003 = true;
                                    }
                                    if (var1003) {
                                        wid13 = var981.wid;
                                        if (var981.collisions[var849 + var862 * var981.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1017 = null;
                                                } else {
                                                    var1017 = this._level.map;
                                                }
                                                if (var849 >= 0 && var849 < var1017.wid && var862 >= 0 && var862 < var1017.hei) {
                                                    var1023 = var1017.collisions;
                                                    var1024 = var1017.wid;
                                                    var1026 = var849 + var862 * var1024;
                                                    var1028 = var1023[var1026];
                                                    if (var1028 & 8 != 0) {
                                                        if (var849 < 0 || var849 >= var1017.wid || var862 + 1 < 0 || var862 + 1 >= var1017.hei || var1017.collisions[var849 + (var862 + 1) * var1017.wid] & 1 != 0) {
                                                            var1072 = var849 >= 0 && var849 < var1017.wid && var862 - 1 >= 0 && var862 - 1 < var1017.hei && var1017.collisions[var849 + (var862 - 1) * var1017.wid] & 512 != 0;
                                                        } else {
                                                            var1072 = true;
                                                        }
                                                    } else {
                                                        var1072 = false;
                                                    }
                                                } else {
                                                    var1072 = false;
                                                }
                                            } else {
                                                var1072 = false;
                                            }
                                        } else {
                                            var1072 = true;
                                        }
                                    } else {
                                        var1072 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1017 = null;
                                        } else {
                                            var1017 = this._level.map;
                                        }
                                        if (var849 >= 0 && var849 < var1017.wid && var862 >= 0 && var862 < var1017.hei) {
                                            var1023 = var1017.collisions;
                                            var1024 = var1017.wid;
                                            var1026 = var849 + var862 * var1024;
                                            var1028 = var1023[var1026];
                                            if (var1028 & 8 != 0) {
                                                if (var849 < 0 || var849 >= var1017.wid || var862 + 1 < 0 || var862 + 1 >= var1017.hei || var1017.collisions[var849 + (var862 + 1) * var1017.wid] & 1 != 0) {
                                                    var1072 = var849 >= 0 && var849 < var1017.wid && var862 - 1 >= 0 && var862 - 1 < var1017.hei && var1017.collisions[var849 + (var862 - 1) * var1017.wid] & 512 != 0;
                                                } else {
                                                    var1072 = true;
                                                }
                                            } else {
                                                var1072 = false;
                                            }
                                        } else {
                                            var1072 = false;
                                        }
                                    } else {
                                        var1072 = false;
                                    }
                                }
                                if (!var1072) {
                                    if (this._level == null) {
                                        var1074 = null;
                                    } else {
                                        var1074 = this._level.map;
                                    }
                                    var1076 = cast(null, Int);
                                    wid14 = var1074.wid;
                                    var1079 = var849 + var862 * var1074.wid;
                                    if (var1079 >= var1074.fastSpots.length) {
                                        var1082 = false;
                                    } else {
                                        fastSpots5 = cast var1074.fastSpots;
                                        var1085 = var1074.fastSpots[var1079];
                                        if (var1085 != null) {
                                            if (var1076 > 31) {
                                                var1089 = var1085.high;
                                            } else {
                                                var1089 = var1085.low;
                                            }
                                            var1082 = var1089 & 1 << var1076 != 0;
                                        } else {
                                            var1082 = false;
                                        }
                                    }
                                } else {
                                    var1082 = true;
                                }
                                var1094 = !var1082;
                            } else {
                                var1094 = true;
                            }
                            if (var1094) {
                                var818 = false;
                            } else {
                                var1097 = var862 - var840;
                                var1098 = var849 - var827;
                                var1100 = (var1097 < 0 ? -var1097 : var1097);
                                var1102 = (var1098 < 0 ? -var1098 : var1098);
                                var1103 = var1100 > var1102;
                                if (var1100 > var1102) {
                                    var863 = var840;
                                    var864 = var827;
                                    var865 = var862;
                                    var866 = var849;
                                }
                                if (var865 < var863) {
                                    var1104 = var863;
                                    var863 = var865;
                                    var865 = var1104;
                                    var1105 = var864;
                                    var864 = var866;
                                    var866 = var1105;
                                }
                                var1106 = var865 - var863;
                                var1107 = var866 - var864;
                                var1111 = Math.floor((var866 - var864 < 0 ? -var1107 : var1107));
                                var1115 = Math.floor(var1106 / 2.0);
                                var1116 = var864;
                                var1117 = (var864 < var866 ? 1 : -1);
                                var1118 = true;
                                if (var1103) {
                                    var1121 = var865 + 1;
                                    for (var1122 in var863...var1121) {
                                        if (this._level == null) {
                                            var1124 = null;
                                        } else {
                                            var1124 = this._level.map;
                                        }
                                        if (var1116 >= 0 && var1116 < var1124.wid && var1122 >= 0 && var1122 < var1124.hei) {
                                            if (var1116 >= 0 && var1116 < var1124.wid && var1122 >= 0 && var1122 < var1124.hei) {
                                                wid15 = var1124.wid;
                                                var1146 = var1124.collisions[var1116 + var1122 * var1124.wid] & 1 != 0;
                                            } else {
                                                var1146 = true;
                                            }
                                            if (var1146) {
                                                wid16 = var1124.wid;
                                                if (var1124.collisions[var1116 + var1122 * var1124.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var1160 = null;
                                                        } else {
                                                            var1160 = this._level.map;
                                                        }
                                                        if (var1116 >= 0 && var1116 < var1160.wid && var1122 >= 0 && var1122 < var1160.hei) {
                                                            var1166 = var1160.collisions;
                                                            var1167 = var1160.wid;
                                                            var1169 = var1116 + var1122 * var1167;
                                                            var1171 = var1166[var1169];
                                                            if (var1171 & 8 != 0) {
                                                                if (var1116 < 0 || var1116 >= var1160.wid || var1122 + 1 < 0 || var1122 + 1 >= var1160.hei || var1160.collisions[var1116 + (var1122 + 1) * var1160.wid] & 1 != 0) {
                                                                    var78 = var1116 >= 0 && var1116 < var1160.wid && var1122 - 1 >= 0 && var1122 - 1 < var1160.hei && var1160.collisions[var1116 + (var1122 - 1) * var1160.wid] & 512 != 0;
                                                                } else {
                                                                    var78 = true;
                                                                }
                                                            } else {
                                                                var78 = false;
                                                            }
                                                        } else {
                                                            var78 = false;
                                                        }
                                                    } else {
                                                        var78 = false;
                                                    }
                                                } else {
                                                    var78 = true;
                                                }
                                            } else {
                                                var78 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1160 = null;
                                                } else {
                                                    var1160 = this._level.map;
                                                }
                                                if (var1116 >= 0 && var1116 < var1160.wid && var1122 >= 0 && var1122 < var1160.hei) {
                                                    var1166 = var1160.collisions;
                                                    var1167 = var1160.wid;
                                                    var1169 = var1116 + var1122 * var1167;
                                                    var1171 = var1166[var1169];
                                                    if (var1171 & 8 != 0) {
                                                        if (var1116 < 0 || var1116 >= var1160.wid || var1122 + 1 < 0 || var1122 + 1 >= var1160.hei || var1160.collisions[var1116 + (var1122 + 1) * var1160.wid] & 1 != 0) {
                                                            var78 = var1116 >= 0 && var1116 < var1160.wid && var1122 - 1 >= 0 && var1122 - 1 < var1160.hei && var1160.collisions[var1116 + (var1122 - 1) * var1160.wid] & 512 != 0;
                                                        } else {
                                                            var78 = true;
                                                        }
                                                    } else {
                                                        var78 = false;
                                                    }
                                                } else {
                                                    var78 = false;
                                                }
                                            } else {
                                                var78 = false;
                                            }
                                        }
                                        if (!var78) {
                                            if (this._level == null) {
                                                var1215 = null;
                                            } else {
                                                var1215 = this._level.map;
                                            }
                                            var1217 = cast(null, Int);
                                            wid17 = var1215.wid;
                                            var1220 = var1116 + var1122 * var1215.wid;
                                            if (var1220 >= var1215.fastSpots.length) {
                                                var80 = false;
                                            } else {
                                                fastSpots6 = cast var1215.fastSpots;
                                                var1225 = var1215.fastSpots[var1220];
                                                if (var1225 != null) {
                                                    if (var1217 > 31) {
                                                        var1229 = var1225.high;
                                                    } else {
                                                        var1229 = var1225.low;
                                                    }
                                                    var80 = var1229 & 1 << var1217 != 0;
                                                } else {
                                                    var80 = false;
                                                }
                                            }
                                        } else {
                                            var80 = true;
                                        }
                                        if (!var80) {
                                            var1118 = false;
                                            break;
                                        }
                                        var1235 = var1115 - var1111;
                                        var1115 = var1235;
                                        if (var1235 < 0) {
                                            var1116 += var1117;
                                            var1115 += var1106;
                                        }
                                    }
                                } else {
                                    var1241 = var865 + 1;
                                    for (var1242 in var863...var1241) {
                                        if (this._level == null) {
                                            var1244 = null;
                                        } else {
                                            var1244 = this._level.map;
                                        }
                                        if (var1242 >= 0 && var1242 < var1244.wid && var1116 >= 0 && var1116 < var1244.hei) {
                                            if (var1242 >= 0 && var1242 < var1244.wid && var1116 >= 0 && var1116 < var1244.hei) {
                                                wid18 = var1244.wid;
                                                var1266 = var1244.collisions[var1242 + var1116 * var1244.wid] & 1 != 0;
                                            } else {
                                                var1266 = true;
                                            }
                                            if (var1266) {
                                                wid19 = var1244.wid;
                                                if (var1244.collisions[var1242 + var1116 * var1244.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var1280 = null;
                                                        } else {
                                                            var1280 = this._level.map;
                                                        }
                                                        if (var1242 >= 0 && var1242 < var1280.wid && var1116 >= 0 && var1116 < var1280.hei) {
                                                            var1286 = var1280.collisions;
                                                            var1287 = var1280.wid;
                                                            var1289 = var1242 + var1116 * var1287;
                                                            var1291 = var1286[var1289];
                                                            if (var1291 & 8 != 0) {
                                                                if (var1242 < 0 || var1242 >= var1280.wid || var1116 + 1 < 0 || var1116 + 1 >= var1280.hei || var1280.collisions[var1242 + (var1116 + 1) * var1280.wid] & 1 != 0) {
                                                                    var1335 = var1242 >= 0 && var1242 < var1280.wid && var1116 - 1 >= 0 && var1116 - 1 < var1280.hei && var1280.collisions[var1242 + (var1116 - 1) * var1280.wid] & 512 != 0;
                                                                } else {
                                                                    var1335 = true;
                                                                }
                                                            } else {
                                                                var1335 = false;
                                                            }
                                                        } else {
                                                            var1335 = false;
                                                        }
                                                    } else {
                                                        var1335 = false;
                                                    }
                                                } else {
                                                    var1335 = true;
                                                }
                                            } else {
                                                var1335 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1280 = null;
                                                } else {
                                                    var1280 = this._level.map;
                                                }
                                                if (var1242 >= 0 && var1242 < var1280.wid && var1116 >= 0 && var1116 < var1280.hei) {
                                                    var1286 = var1280.collisions;
                                                    var1287 = var1280.wid;
                                                    var1289 = var1242 + var1116 * var1287;
                                                    var1291 = var1286[var1289];
                                                    if (var1291 & 8 != 0) {
                                                        if (var1242 < 0 || var1242 >= var1280.wid || var1116 + 1 < 0 || var1116 + 1 >= var1280.hei || var1280.collisions[var1242 + (var1116 + 1) * var1280.wid] & 1 != 0) {
                                                            var1335 = var1242 >= 0 && var1242 < var1280.wid && var1116 - 1 >= 0 && var1116 - 1 < var1280.hei && var1280.collisions[var1242 + (var1116 - 1) * var1280.wid] & 512 != 0;
                                                        } else {
                                                            var1335 = true;
                                                        }
                                                    } else {
                                                        var1335 = false;
                                                    }
                                                } else {
                                                    var1335 = false;
                                                }
                                            } else {
                                                var1335 = false;
                                            }
                                        }
                                        if (!var1335) {
                                            if (this._level == null) {
                                                var1337 = null;
                                            } else {
                                                var1337 = this._level.map;
                                            }
                                            var1339 = cast(null, Int);
                                            wid20 = var1337.wid;
                                            var1342 = var1242 + var1116 * var1337.wid;
                                            if (var1342 >= var1337.fastSpots.length) {
                                                var1345 = false;
                                            } else {
                                                fastSpots7 = cast var1337.fastSpots;
                                                var1348 = var1337.fastSpots[var1342];
                                                if (var1348 != null) {
                                                    if (var1339 > 31) {
                                                        var1352 = var1348.high;
                                                    } else {
                                                        var1352 = var1348.low;
                                                    }
                                                    var1345 = var1352 & 1 << var1339 != 0;
                                                } else {
                                                    var1345 = false;
                                                }
                                            }
                                        } else {
                                            var1345 = true;
                                        }
                                        if (!var1345) {
                                            var1118 = false;
                                            break;
                                        }
                                        var1358 = var1115 - var1111;
                                        var1115 = var1358;
                                        if (var1358 < 0) {
                                            var1116 += var1117;
                                            var1115 += var1106;
                                        }
                                    }
                                }
                                var818 = var1118;
                            }
                        } else {
                            var1362 = var827;
                            var1363 = var840;
                            var1364 = var849;
                            var1365 = var862;
                            if (false) {
                                var1366 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var1366 = this.isPositionEmpty;
                            }
                            if (var1366(var827, var840) && var1366(var849, var862)) {
                                var1370 = var862 - var840;
                                var1371 = var849 - var827;
                                var1373 = (var1370 < 0 ? -var1370 : var1370);
                                var1375 = (var1371 < 0 ? -var1371 : var1371);
                                var1376 = var1373 > var1375;
                                if (var1373 > var1375) {
                                    var1362 = var840;
                                    var1363 = var827;
                                    var1364 = var862;
                                    var1365 = var849;
                                }
                                if (var1364 < var1362) {
                                    var1377 = var1362;
                                    var1362 = var1364;
                                    var1364 = var1377;
                                    var1378 = var1363;
                                    var1363 = var1365;
                                    var1365 = var1378;
                                }
                                var1379 = var1364 - var1362;
                                var1380 = var1365 - var1363;
                                var1384 = Math.floor((var1365 - var1363 < 0 ? -var1380 : var1380));
                                var1388 = Math.floor(var1379 / 2.0);
                                var1389 = var1363;
                                var1390 = (var1363 < var1365 ? 1 : -1);
                                var1391 = true;
                                if (var1376) {
                                    var1394 = var1364 + 1;
                                    for (var1395 in var1362...var1394) {
                                        var1396 = var1366(var1389, var1395);
                                        if (!var1396) {
                                            var1391 = false;
                                            break;
                                        }
                                        var1398 = var1388 - var1384;
                                        var1388 = var1398;
                                        if (var1398 < 0) {
                                            var1389 += var1390;
                                            var1388 += var1379;
                                        }
                                    }
                                } else {
                                    var1404 = var1364 + 1;
                                    for (var1405 in var1362...var1404) {
                                        var1406 = var1366(var1405, var1389);
                                        if (!var1406) {
                                            var1391 = false;
                                            break;
                                        }
                                        var1408 = var1388 - var1384;
                                        var1388 = var1408;
                                        if (var1408 < 0) {
                                            var1389 += var1390;
                                            var1388 += var1379;
                                        }
                                    }
                                }
                                var818 = var1391;
                            } else {
                                var818 = false;
                            }
                        }
                    }
                    var1413 = !var818;
                } else {
                    var1413 = true;
                }
                if (!var1413 && e._team == this._team && !e.cd.fastCheck.exists(322961408)) {
                    this.protege = e;
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var1423: Float = 0.1 * this.cd.baseFps;
        if (cd3.fastCheck.exists(603979776)) {
            var1427 = true;
        } else {
            var var1432: Float = Math.ffloor(var1423 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(603979776);
            if (get3 == null || var1432 >= get3.frames || !false) {
                if (var1432 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var1432;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(603979776, var1432);
                        cd3.fastCheck.set(603979776, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var1427 = false;
        }
        if (!var1427) {
            this.shieldingSomeone = false;
            if (this.protege != null) {
                protege4 = this.protege;
                if (protege4 == null) {
                    var1456 = 99999.0;
                } else {
                    if (protege4 == null) {
                        var1458 = 99999.0;
                    } else {
                        var1468 = this.cx + this.xr - (protege4.cx + protege4.xr);
                        var1482 = this.cy + this.yr - 0.020833333333333332 * this.hei - (protege4.cy + protege4.yr - 0.020833333333333332 * protege4.hei);
                        var1458 = var1468 * var1468 + var1482 * var1482;
                    }
                    var1456 = Math.sqrt(var1458);
                }
                var1489 = var1456 <= this.shieldInfos.radius;
            } else {
                var1489 = false;
            }
            if (var1489) {
                this.protege.setAffectS(28, cast(this.shieldInfos.props.duration, Float), 0.0, null);
                protege5 = this.protege;
                protege6 = this.protege;
                this._level.fx.shielderLink((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (protege5.cx + protege5.xr) * 24.0, (protege6.cy + protege6.yr) * 24.0 - protege6.hei * 0.5, Math.random() * 10.0 * (Std.random(2) * 2 - 1), 3635440);
                super.setAffectS(120, cast(this.shieldInfos.props.duration, Float), this.shieldInfos.props.power2, null);
                this.shieldingSomeone = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Defender.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Defender.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.protege);
        var lastTCx2: Int = this.lastTCx;
        if (lastTCx2 >= 0 && lastTCx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = lastTCx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), lastTCx2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("protege");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Mob"));
        schema.fieldsNames.push("lastTCx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Defender.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.protege = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var13: Int = input2.get(inPos2);
        if (var13 == 128) {
            var13 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastTCx = var13;
    }

    public static function __anon_27786(inf: __ClosureCtx_12814): Void {
        var loop2: AnimManager = (switch (inf) { case __ClosureCtx_12814.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12814.Ctx(__param, _, _): __param; }).chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12814.Ctx(__param, _, _): __param; }).chargeAnimSpd, Float);
        }
        (switch (inf) { case __ClosureCtx_12814.Ctx(_, __param, _): __param; }).playChargeSfx(null, null, false, 0.0, null);
    }

    public static function __anon_27787(inf: __ClosureCtx_12814): Void {
        var play2: AnimManager = (switch (inf) { case __ClosureCtx_12814.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_12814.Ctx(__param, _, _): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_12814.Ctx(__param, _, _): __param; }).execAnimSpd, Float);
        }
        (switch (inf) { case __ClosureCtx_12814.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
    }

    public static function __anon_27788(inf: __ClosureCtx_12816, this_: Entity): Void {
        tool.atk.AttackUtils.createFromMobAndHit((switch (inf) { case __ClosureCtx_12816.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_12816.Ctx(__param, _): __param; }).power, null, this_);
    }

    public static function __anon_27789(arg0: __ClosureCtx_12818, inf: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_12818.Ctx(__param, _, _): __param; }).cd;
        var var30: Float = Math.ffloor(cast((switch (arg0) { case __ClosureCtx_12818.Ctx(_, __param, _): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_12818.Ctx(__param, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(199229440);
        if (get2 == null || var30 >= get2.frames || !false) {
            if (var30 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var30;
                } else {
                    cdInst = new tool.Cooldown.CdInst(199229440, var30);
                    cd2.fastCheck.set(199229440, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_12818.Ctx(_, _, __param): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_12818.Ctx(__param, _, _): __param; }).disableRepellingForS(0.1, true);
    }
}
