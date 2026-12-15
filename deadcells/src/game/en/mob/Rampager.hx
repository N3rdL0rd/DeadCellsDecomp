// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_13678;
import tool.Cooldown.__ClosureCtx_13686;
class Rampager extends en.Mob {
    public static var __eclids: Array<Int> = [23316, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Rampager);

    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var atkCount: Int;
    public var jumpBackSkl: tool.skill.OldMobSkill;
    public var rampageSkl: tool.skill.OldMobSkill;
    public var teleJump: tool.skill.mobSkill.TeleJump;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, this.getKind(), dmgTier, lifeTier);
        this.hei = 60.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Rampager {
        var e: en.mob.Rampager = new en.mob.Rampager(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function getKind(): String {
        return "Rampager";
    }

    public function getLib(): SpriteLib {
        return Assets.lib.get("atlas/Rampager.atlas");
    }

    public function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/Rampager0_n.png", hxd.res.Image) : hxd.res.Image));
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getLib(), null, 0.5, 0.5, null, true, null, this.getNormalMap());
        this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
        var var7: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var7 = 0.0;
            } else {
                var7 = get2.frames;
            }
        } else {
            return false;
        }
        return var7 / this.cd.baseFps >= 0.1;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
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
        var var71: Bool;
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
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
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
    });
        this.spr.get_anim().registerStateAnim("run", 5, 1.5, function(): Bool {
        if (this.isWalking()) {
            return this.cd.fastCheck.exists(205520896);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, 1.1, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "run" && (f == 3 || f == 9)) {
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_rampager_step.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.getOldSkillInfos("rampage").props.height, null, null);
            }
        }
    };
    }

    public override function initSkills(): Void {
        var defaultCanUse: (Void -> Bool);
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpBack");
        this.jumpBackSkl = super.createOldMobSkill(inf);
        this.jumpBackSkl.addSurroundingCircle(inf.radius);
        this.jumpBackSkl.dynOnChargeStart = () -> {
        this.spr.get_anim().stopWithStateAnims();
        var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        return;
    };
        this.jumpBackSkl.dynOnExecute = (this_) -> {
        var var5: Int;
        var var54: Float;
        var var63: Int;
        var pf: Platform;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            var5 = this.dir;
        } else {
            var var32: Float = this.cx + this.xr;
            var5 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var32 * 24.0 ? -1 : 1);
        }
        var var40: Int = (var5 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var40) {
            this.onDirChange(var40);
        }
        this.dir = var40;
        this.spr.get_anim().stopWithStateAnims();
        this.jumpBackSkl.playReleaseSfx(null, null, false, 0.0, null);
        var var51: Int = -this.dir;
        if (this.get_pf() == null) {
            var54 = 0.0;
        } else {
            var var60: Float = this.cx + this.xr;
            if (var51 == -1) {
                var63 = this.get_pf().left;
            } else {
                pf = this.get_pf();
                var63 = pf.left + pf.wid - 1 + 1;
            }
            var var71: Float = var60 - var63;
            var54 = (var71 < 0.0 ? -var71 : var71);
        }
        if (var54 >= cast(inf.props.distance, Float) / 2.0) {
            this.get_mvWalk().hJump(-1 * this.dir * cast(inf.props.distance, Float), 0.8, cast(inf.props.speed, Float), false);
        }
        return;
    };
        this.initAtk("chain 2", "chain 1", "fxRampagerAtkB");
        this.initAtk("chain 1", "chain 2", "fxRampagerAtkA");
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("rampage");
        this.rampageSkl = super.createOldMobSkill(inf1);
        this.rampageSkl.dynOnChargeStart = function() {
        this.rampageSkl.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("rage", null, null).loop(null);
        this._level.fx.wakeUp(this);
    };
        this.rampageSkl.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = Math.ffloor(inf1.coolDown * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(205520896);
        if (get2 == null || !(var32 < get2.frames) || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(205520896, var32);
                    cd2.fastCheck.set(205520896, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1692401664);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        this.spr.get_anim().stopWithStateAnims();
        this.rampageSkl.playReleaseSfx(null, null, false, 0.0, null);
        this.atkCount = 4;
        this._level.fx.dispShockWave(this.get_headX(), this.get_headY(), 120.0, null, null);
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 23316) : Array<en.mob.Rampager>)) {
            var1.push(var8);
        }
        return var1;
    };
        var teleJumpExec: ((Float) -> Void) = this.teleJump.dynOnExecute;
        this.teleJump.dynOnExecute = function(__lam0: Float): Void { __anon_28443(__ClosureCtx_13678.Ctx(this, teleJumpExec), __lam0); };
        if (this.elite) {
            var var23: Array<OldSkill> = ([] : Array<OldSkill>);
            for (var30 in this.oldSkills) {
                if (var30.id == this.eliteSkillId) {
                    var23.push(var30);
                }
            }
            var eliteAtk: tool.skill.OldMobSkill = (cast var23[0] : tool.skill.OldMobSkill);
            if (eliteAtk != null) {
                defaultCanUse = eliteAtk.canUse;
                if (defaultCanUse != null) {
                    eliteAtk.canUse = () -> {
        if (defaultCanUse()) {
            return !this.cd.fastCheck.exists(205520896);
        }
        return false;
    };
                } else {
                    eliteAtk.canUse = () -> !this.cd.fastCheck.exists(205520896);
                }
            }
        }
    }

    public function initAtk(id: String, chainWith: String, fxId: String): tool.skill.OldMobSkill {
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.dynOnChargeStart = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var p: HParticle = this._level.fx.playMobAttackAnim(this, fxId, 16777215, null, null);
        p.animSpd = atk.getCastSpeed();
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_28448(__ClosureCtx_13686.Ctx(chainWith, inf, this), __lam0); };
        atk.dynOnTouchEntity = (this_) -> {
        var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var cdInst: tool.Cooldown.CdInst;
        tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        if (this_.life > 0 && !this_.destroyed) {
            var var76: Float = this.dir * cast(inf.props.bump, Float);
            this_.bump(var76 * 0.5, 0.0, null);
        } else {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(205520896);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var cd4: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            if (this._infos == null) {
                get3 = Data.mob.byId.get(this.type);
                this._infos = get3;
            }
            var var51: Float = Math.ffloor(cast(this._infos.props.delay, Float) * cd3.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1692401664);
            if (get4 == null || !(var51 < get4.frames) || !false) {
                if (var51 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var51;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1692401664, var51);
                        cd4.fastCheck.set(1692401664, cdInst);
                        cd4.cdList.push(cdInst);
                    }
                }
            }
        }
        return;
    };
        atk.canUse = function(): Bool {
        if (this.atkCount > 0) {
            return !this.cd.fastCheck.exists(65011712);
        }
        return false;
    };
        atk.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        return atk;
    }

    public override function getMoveSpeedMul(): Float {
        var var14: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.cd.fastCheck.exists(205520896) && super.get_mvWalk().curJump == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var14 = this._infos.props.speed;
        } else {
            var14 = cast 1;
        }
        return moveSpeedMul * cast(var14, Float);
    }

    public override function onDelayedVolteStart(): Void {
        super.onDelayedVolteStart();
        this.cancelChain();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.aTarget != null) {
            if (this.aTarget.affects[48].length > 0 && (this.atkCount > 0 || this.cd.fastCheck.exists(205520896))) {
                this.cancelChain();
            }
        }
        if (this.affects[15].length > 0 && this.atkCount == 4) {
            var oldSkill: OldSkill = super.getOldSkill("chain 1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain 1";
            }
            super.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        }
    }

    public override function behaviourAi(): Void {
        var var8: LevelMap;
        var var58: LevelMap;
        var cx2: Int;
        var var61: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var84: LevelMap;
        var var86: Int;
        var var87: Int;
        var var113: LevelMap;
        var var116: LevelMap;
        var cx3: Int;
        var var121: Int;
        var yr3: Float;
        var var141: LevelMap;
        var groundYr2: Float;
        var var29: Bool;
        var var152: LevelMap;
        var var154: Int;
        var var155: Int;
        var viewport2: Viewport;
        var var185: Float;
        var var28: Float;
        var propsNear: Int;
        var var195: Float;
        var var203: Float;
        var var48: Bool;
        var var212: LevelMap;
        var var215: LevelMap;
        var cx4: Int;
        var var220: Int;
        var yr4: Float;
        var var240: LevelMap;
        var var50: Bool;
        var var254: LevelMap;
        var var256: Int;
        var var257: Int;
        var var278: Bool;
        var var52: Room;
        var var286: LevelMap;
        var aTarget3: Entity;
        var var53: Room;
        var var293: LevelMap;
        var var297: Bool;
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        super.behaviourAi();
        if (this._level != null) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            if (var8 != null) {
                if (this._level == null) {
                    var58 = null;
                } else {
                    var58 = this._level.map;
                }
                cx2 = this.cx;
                var61 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var58.wid || var61 < 0 || var61 >= var58.hei || var58.collisions[cx2 + var61 * var58.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var12 = null;
                    } else {
                        var12 = this._level.map;
                    }
                    groundYr = var12.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var22 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var84 = null;
                            } else {
                                var84 = this._level.map;
                            }
                            var86 = this.cx;
                            var87 = this.cy;
                            var22 = var86 >= 0 && var86 < var84.wid && var87 >= 0 && var87 < var84.hei && var84.collisions[var86 + var87 * var84.wid] & 512 != 0;
                        } else {
                            var22 = false;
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
                        var22 = var86 >= 0 && var86 < var84.wid && var87 >= 0 && var87 < var84.hei && var84.collisions[var86 + var87 * var84.wid] & 512 != 0;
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
        if (var22 && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2._level != null) {
                if (aTarget2._level == null) {
                    var113 = null;
                } else {
                    var113 = aTarget2._level.map;
                }
                if (var113 != null) {
                    if (aTarget2._level == null) {
                        var116 = null;
                    } else {
                        var116 = aTarget2._level.map;
                    }
                    cx3 = aTarget2.cx;
                    var121 = aTarget2.cy + 1;
                    if (cx3 < 0 || cx3 >= var116.wid || var121 < 0 || var121 >= var116.hei || var116.collisions[cx3 + var121 * var116.wid] & 1 != 0) {
                        yr3 = aTarget2.yr;
                        if (aTarget2._level == null) {
                            var141 = null;
                        } else {
                            var141 = aTarget2._level.map;
                        }
                        groundYr2 = var141.getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr);
                        if (yr3 >= groundYr2 && aTarget2.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                if (aTarget2._level == null) {
                                    var152 = null;
                                } else {
                                    var152 = aTarget2._level.map;
                                }
                                var154 = aTarget2.cx;
                                var155 = aTarget2.cy;
                                var29 = var154 >= 0 && var154 < var152.wid && var155 >= 0 && var155 < var152.hei && var152.collisions[var154 + var155 * var152.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                            if (aTarget2._level == null) {
                                var152 = null;
                            } else {
                                var152 = aTarget2._level.map;
                            }
                            var154 = aTarget2.cx;
                            var155 = aTarget2.cy;
                            var29 = var154 >= 0 && var154 < var152.wid && var155 >= 0 && var155 < var152.hei && var152.collisions[var154 + var155 * var152.wid] & 512 != 0;
                        } else {
                            var29 = false;
                        }
                    }
                } else {
                    var29 = false;
                }
            } else {
                var29 = false;
            }
        } else {
            var29 = false;
        }
        if (var29 && this.aTarget.get_pf() != super.get_pf()) {
            this.teleJump.prepare(null);
        }
        if (!this.cd.fastCheck.exists(205520896)) {
            if (pr.Game.ME.curLevel == this._level) {
                if (this._level.viewport != null) {
                    viewport2 = this._level.viewport;
                    var185 = this.cx + this.xr;
                    var28 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    propsNear = Std.int(cast(this._infos.props.near, Float));
                    var195 = var185 * 24.0 - viewport2.x;
                    if (((viewport2.wid >> 1) + propsNear : Float) >= (var195 < 0.0 ? -var195 : var195)) {
                        var203 = var28 - viewport2.y;
                        var48 = (var203 < 0.0 ? -var203 : var203) <= ((viewport2.hei >> 1) + propsNear : Float);
                    } else {
                        var48 = false;
                    }
                } else {
                    var48 = false;
                }
            } else {
                var48 = false;
            }
            if (var48) {
                if (this._level != null) {
                    if (this._level == null) {
                        var212 = null;
                    } else {
                        var212 = this._level.map;
                    }
                    if (var212 != null) {
                        if (this._level == null) {
                            var215 = null;
                        } else {
                            var215 = this._level.map;
                        }
                        cx4 = this.cx;
                        var220 = this.cy + 1;
                        if (cx4 < 0 || cx4 >= var215.wid || var220 < 0 || var220 >= var215.hei || var215.collisions[cx4 + var220 * var215.wid] & 1 != 0) {
                            yr4 = this.yr;
                            if (this._level == null) {
                                var240 = null;
                            } else {
                                var240 = this._level.map;
                            }
                            var28 = var240.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr4 >= var28 && this.dy == 0.0) {
                                var50 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var254 = null;
                                    } else {
                                        var254 = this._level.map;
                                    }
                                    var256 = this.cx;
                                    var257 = this.cy;
                                    var50 = var256 >= 0 && var256 < var254.wid && var257 >= 0 && var257 < var254.hei && var254.collisions[var256 + var257 * var254.wid] & 512 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var254 = null;
                                } else {
                                    var254 = this._level.map;
                                }
                                var256 = this.cx;
                                var257 = this.cy;
                                var50 = var256 >= 0 && var256 < var254.wid && var257 >= 0 && var257 < var254.hei && var254.collisions[var256 + var257 * var254.wid] & 512 != 0;
                            } else {
                                var50 = false;
                            }
                        }
                    } else {
                        var50 = false;
                    }
                } else {
                    var50 = false;
                }
            } else {
                var50 = false;
            }
            var278 = var50 && !this.cd.fastCheck.exists(65011712);
        } else {
            var278 = false;
        }
        if (var278 && this.shouldGoRampage() && this.aTarget != null) {
            if (this.aTarget.inSanctuaryRoom(this)) {
                if (this._level == null) {
                    var52 = null;
                } else {
                    if (this._level == null) {
                        var286 = null;
                    } else {
                        var286 = this._level.map;
                    }
                    var52 = var286.getRoomAt(this.cx, this.cy);
                }
                aTarget3 = this.aTarget;
                if (aTarget3._level == null) {
                    var53 = null;
                } else {
                    if (aTarget3._level == null) {
                        var293 = null;
                    } else {
                        var293 = aTarget3._level.map;
                    }
                    var53 = var293.getRoomAt(aTarget3.cx, aTarget3.cy);
                }
                var297 = var52 == var53;
            } else {
                var297 = true;
            }
        } else {
            var297 = false;
        }
        if (var297) {
            this.rampageSkl.prepare(null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "rampage") {
            this.move.stop();
        } else {
            if (k == "unlockAnim") {
                this.spr.get_anim().stopWithStateAnims();
                if (this.affects[15].length <= 0 && this.atkCount == 0) {
                    this.jumpBackSkl.prepareOnOwnerTarget(null, null);
                }
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.setNemesisTarget(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public function shouldGoRampage(): Bool {
        var aTarget2: Entity;
        var var76: Int;
        var var10: Bool;
        var var21: Bool;
        var var19: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var119: Bool;
        var var128: Int;
        var var140: Int;
        var var149: Int;
        var var160: Int;
        var var161: Int;
        var var34: Int;
        var var35: Int;
        var var36: Int;
        var var163: LevelMap;
        var var24: LevelMap;
        var var42: Bool;
        var var249: LevelMap;
        var var251: Int;
        var var254: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var262: Int;
        var var268: LevelMap;
        var var40: LevelMap;
        var var46: Bool;
        var var359: LevelMap;
        var var361: Int;
        var var364: Int;
        var var47: Bool;
        var var369: SpotFlags;
        var var373: Int;
        var var378: Bool;
        var var381: Int;
        var var382: Int;
        var var384: Int;
        var var386: Int;
        var var387: Bool;
        var var388: Int;
        var var389: Int;
        var var390: Int;
        var var391: Int;
        var var393: Int;
        var var397: Int;
        var var51: Int;
        var var52: Int;
        var var398: Bool;
        var var54: Int;
        var var401: LevelMap;
        var wid2: Int;
        var var420: Bool;
        var wid3: Int;
        var var434: LevelMap;
        var var60: Bool;
        var var488: LevelMap;
        var var490: Int;
        var wid4: Int;
        var var493: Int;
        var var62: Bool;
        var var498: SpotFlags;
        var var502: Int;
        var var508: Int;
        var var514: Int;
        var var517: LevelMap;
        var wid5: Int;
        var var539: Bool;
        var wid6: Int;
        var var553: LevelMap;
        var var608: Bool;
        var var610: LevelMap;
        var var612: Int;
        var wid7: Int;
        var var615: Int;
        var var618: Bool;
        var var621: SpotFlags;
        var var625: Int;
        var var631: Int;
        var var635: Int;
        var var636: Int;
        var var637: Int;
        var var638: Int;
        var var63: ((Int, Int) -> Bool);
        var var642: Int;
        var var643: Int;
        var var645: Int;
        var var647: Int;
        var var648: Bool;
        var var649: Int;
        var var650: Int;
        var var651: Int;
        var var652: Int;
        var var656: Int;
        var var660: Int;
        var var661: Int;
        var var662: Int;
        var var663: Bool;
        var var666: Int;
        var var670: Int;
        var var676: Int;
        var var680: Int;
        if (!(0.0 < this.rampageSkl.chargeF)) {
            if (this.affects[8].length <= 0) {
                if (this.affects[23].length <= 0 && this.aTarget != null) {
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var76 = this.dir;
                    } else {
                        var76 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var10 = var76 == this.dir;
                } else {
                    var10 = false;
                }
            } else {
                var10 = false;
            }
        } else {
            var10 = false;
        }
        if (var10 && this.aTarget.get_pf() == super.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            if (!Std.is(aTarget3, en.inter.Door) && !Std.is(aTarget3, en.active.EtheralDoorSocle)) {
                var21 = false;
            } else {
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                cx2 = aTarget3.cx;
                cy2 = aTarget3.cy;
                var21 = cx2 < 0 || cx2 >= var19.wid || cy2 < 0 || cy2 >= var19.hei || var19.collisions[cx2 + cy2 * var19.wid] & 1 != 0;
            }
            if (var21) {
                var119 = super.sightCheckCase(aTarget3.cx - 1, aTarget3.cy, false, null) || super.sightCheckCase(aTarget3.cx + 1, aTarget3.cy, false, null);
            } else {
                var128 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var140 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var149 = Std.int((aTarget3.cx + aTarget3.xr) * 24.0 / 24.0);
                var160 = Std.int(((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5) / 24.0);
                if (null != null) {
                    var161 = var128;
                    var34 = var140;
                    var35 = var149;
                    var36 = var160;
                    if (this._level == null) {
                        var163 = null;
                    } else {
                        var163 = this._level.map;
                    }
                    if (var128 >= 0 && var128 < var163.wid && var140 >= 0 && var140 < var163.hei) {
                        if (var128 < 0 || var128 >= var163.wid || var140 < 0 || var140 >= var163.hei || var163.collisions[var128 + var140 * var163.wid] & 1 != 0 && var163.collisions[var128 + var140 * var163.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var24 = null;
                                } else {
                                    var24 = this._level.map;
                                }
                                if (var128 >= 0 && var128 < var24.wid && var140 >= 0 && var140 < var24.hei) {
                                    if (var24.collisions[var128 + var140 * var24.wid] & 8 != 0) {
                                        if (var128 < 0 || var128 >= var24.wid || var140 + 1 < 0 || var140 + 1 >= var24.hei || var24.collisions[var128 + (var140 + 1) * var24.wid] & 1 != 0) {
                                            var42 = var128 >= 0 && var128 < var24.wid && var140 - 1 >= 0 && var140 - 1 < var24.hei && var24.collisions[var128 + (var140 - 1) * var24.wid] & 512 != 0;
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
                                var24 = null;
                            } else {
                                var24 = this._level.map;
                            }
                            if (var128 >= 0 && var128 < var24.wid && var140 >= 0 && var140 < var24.hei) {
                                if (var24.collisions[var128 + var140 * var24.wid] & 8 != 0) {
                                    if (var128 < 0 || var128 >= var24.wid || var140 + 1 < 0 || var140 + 1 >= var24.hei || var24.collisions[var128 + (var140 + 1) * var24.wid] & 1 != 0) {
                                        var42 = var128 >= 0 && var128 < var24.wid && var140 - 1 >= 0 && var140 - 1 < var24.hei && var24.collisions[var128 + (var140 - 1) * var24.wid] & 512 != 0;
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
                            var249 = null;
                        } else {
                            var249 = this._level.map;
                        }
                        var251 = cast(null, Int);
                        var254 = var128 + var140 * var249.wid;
                        if (var254 >= var249.fastSpots.length) {
                            var44 = false;
                        } else {
                            var45 = var249.fastSpots[var254];
                            if (var45 != null) {
                                if (var251 > 31) {
                                    var262 = var45.high;
                                } else {
                                    var262 = var45.low;
                                }
                                var44 = var262 & 1 << var251 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        if (this._level == null) {
                            var268 = null;
                        } else {
                            var268 = this._level.map;
                        }
                        if (var149 >= 0 && var149 < var268.wid && var160 >= 0 && var160 < var268.hei) {
                            if (var149 < 0 || var149 >= var268.wid || var160 < 0 || var160 >= var268.hei || var268.collisions[var149 + var160 * var268.wid] & 1 != 0 && var268.collisions[var149 + var160 * var268.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var40 = null;
                                    } else {
                                        var40 = this._level.map;
                                    }
                                    if (var149 >= 0 && var149 < var40.wid && var160 >= 0 && var160 < var40.hei) {
                                        if (var40.collisions[var149 + var160 * var40.wid] & 8 != 0) {
                                            if (var149 < 0 || var149 >= var40.wid || var160 + 1 < 0 || var160 + 1 >= var40.hei || var40.collisions[var149 + (var160 + 1) * var40.wid] & 1 != 0) {
                                                var46 = var149 >= 0 && var149 < var40.wid && var160 - 1 >= 0 && var160 - 1 < var40.hei && var40.collisions[var149 + (var160 - 1) * var40.wid] & 512 != 0;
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
                            if (false) {
                                if (this._level == null) {
                                    var40 = null;
                                } else {
                                    var40 = this._level.map;
                                }
                                if (var149 >= 0 && var149 < var40.wid && var160 >= 0 && var160 < var40.hei) {
                                    if (var40.collisions[var149 + var160 * var40.wid] & 8 != 0) {
                                        if (var149 < 0 || var149 >= var40.wid || var160 + 1 < 0 || var160 + 1 >= var40.hei || var40.collisions[var149 + (var160 + 1) * var40.wid] & 1 != 0) {
                                            var46 = var149 >= 0 && var149 < var40.wid && var160 - 1 >= 0 && var160 - 1 < var40.hei && var40.collisions[var149 + (var160 - 1) * var40.wid] & 512 != 0;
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
                                var359 = null;
                            } else {
                                var359 = this._level.map;
                            }
                            var361 = cast(null, Int);
                            var364 = var149 + var160 * var359.wid;
                            if (var364 >= var359.fastSpots.length) {
                                var47 = false;
                            } else {
                                var369 = var359.fastSpots[var364];
                                if (var369 != null) {
                                    if (var361 > 31) {
                                        var373 = var369.high;
                                    } else {
                                        var373 = var369.low;
                                    }
                                    var47 = var373 & 1 << var361 != 0;
                                } else {
                                    var47 = false;
                                }
                            }
                        } else {
                            var47 = true;
                        }
                        var378 = !var47;
                    } else {
                        var378 = true;
                    }
                    if (var378) {
                        var119 = false;
                    } else {
                        var381 = var160 - var140;
                        var382 = var149 - var128;
                        var384 = (var381 < 0 ? -var381 : var381);
                        var386 = (var382 < 0 ? -var382 : var382);
                        var387 = var384 > var386;
                        if (var384 > var386) {
                            var161 = var140;
                            var34 = var128;
                            var35 = var160;
                            var36 = var149;
                        }
                        if (var35 < var161) {
                            var388 = var161;
                            var161 = var35;
                            var35 = var388;
                            var389 = var34;
                            var34 = var36;
                            var36 = var389;
                        }
                        var390 = var35 - var161;
                        var391 = var36 - var34;
                        var393 = Math.floor((var36 - var34 < 0 ? -var391 : var391));
                        var397 = Math.floor(var390 / 2.0);
                        var51 = var34;
                        var52 = (var34 < var36 ? 1 : -1);
                        var398 = true;
                        if (var387) {
                            var54 = var35 + 1;
                            for (var399 in var161...var54) {
                                if (this._level == null) {
                                    var401 = null;
                                } else {
                                    var401 = this._level.map;
                                }
                                if (var51 >= 0 && var51 < var401.wid && var399 >= 0 && var399 < var401.hei) {
                                    if (var51 >= 0 && var51 < var401.wid && var399 >= 0 && var399 < var401.hei) {
                                        wid2 = var401.wid;
                                        var420 = var401.collisions[var51 + var399 * var401.wid] & 1 != 0;
                                    } else {
                                        var420 = true;
                                    }
                                    if (var420) {
                                        wid3 = var401.wid;
                                        if (var401.collisions[var51 + var399 * var401.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var434 = null;
                                                } else {
                                                    var434 = this._level.map;
                                                }
                                                if (var51 >= 0 && var51 < var434.wid && var399 >= 0 && var399 < var434.hei) {
                                                    if (var434.collisions[var51 + var399 * var434.wid] & 8 != 0) {
                                                        if (var51 < 0 || var51 >= var434.wid || var399 + 1 < 0 || var399 + 1 >= var434.hei || var434.collisions[var51 + (var399 + 1) * var434.wid] & 1 != 0) {
                                                            var60 = var51 >= 0 && var51 < var434.wid && var399 - 1 >= 0 && var399 - 1 < var434.hei && var434.collisions[var51 + (var399 - 1) * var434.wid] & 512 != 0;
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
                                    if (false) {
                                        if (this._level == null) {
                                            var434 = null;
                                        } else {
                                            var434 = this._level.map;
                                        }
                                        if (var51 >= 0 && var51 < var434.wid && var399 >= 0 && var399 < var434.hei) {
                                            if (var434.collisions[var51 + var399 * var434.wid] & 8 != 0) {
                                                if (var51 < 0 || var51 >= var434.wid || var399 + 1 < 0 || var399 + 1 >= var434.hei || var434.collisions[var51 + (var399 + 1) * var434.wid] & 1 != 0) {
                                                    var60 = var51 >= 0 && var51 < var434.wid && var399 - 1 >= 0 && var399 - 1 < var434.hei && var434.collisions[var51 + (var399 - 1) * var434.wid] & 512 != 0;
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
                                        var488 = null;
                                    } else {
                                        var488 = this._level.map;
                                    }
                                    var490 = cast(null, Int);
                                    wid4 = var488.wid;
                                    var493 = var51 + var399 * var488.wid;
                                    if (var493 >= var488.fastSpots.length) {
                                        var62 = false;
                                    } else {
                                        var498 = var488.fastSpots[var493];
                                        if (var498 != null) {
                                            if (var490 > 31) {
                                                var502 = var498.high;
                                            } else {
                                                var502 = var498.low;
                                            }
                                            var62 = var502 & 1 << var490 != 0;
                                        } else {
                                            var62 = false;
                                        }
                                    }
                                } else {
                                    var62 = true;
                                }
                                if (!var62) {
                                    var398 = false;
                                    break;
                                }
                                var508 = var397 - var393;
                                var397 = var508;
                                if (var508 < 0) {
                                    var51 += var52;
                                    var397 += var390;
                                }
                            }
                        } else {
                            var514 = var35 + 1;
                            for (var515 in var161...var514) {
                                if (this._level == null) {
                                    var517 = null;
                                } else {
                                    var517 = this._level.map;
                                }
                                if (var515 >= 0 && var515 < var517.wid && var51 >= 0 && var51 < var517.hei) {
                                    if (var515 >= 0 && var515 < var517.wid && var51 >= 0 && var51 < var517.hei) {
                                        wid5 = var517.wid;
                                        var539 = var517.collisions[var515 + var51 * var517.wid] & 1 != 0;
                                    } else {
                                        var539 = true;
                                    }
                                    if (var539) {
                                        wid6 = var517.wid;
                                        if (var517.collisions[var515 + var51 * var517.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var553 = null;
                                                } else {
                                                    var553 = this._level.map;
                                                }
                                                if (var515 >= 0 && var515 < var553.wid && var51 >= 0 && var51 < var553.hei) {
                                                    if (var553.collisions[var515 + var51 * var553.wid] & 8 != 0) {
                                                        if (var515 < 0 || var515 >= var553.wid || var51 + 1 < 0 || var51 + 1 >= var553.hei || var553.collisions[var515 + (var51 + 1) * var553.wid] & 1 != 0) {
                                                            var608 = var515 >= 0 && var515 < var553.wid && var51 - 1 >= 0 && var51 - 1 < var553.hei && var553.collisions[var515 + (var51 - 1) * var553.wid] & 512 != 0;
                                                        } else {
                                                            var608 = true;
                                                        }
                                                    } else {
                                                        var608 = false;
                                                    }
                                                } else {
                                                    var608 = false;
                                                }
                                            } else {
                                                var608 = false;
                                            }
                                        } else {
                                            var608 = true;
                                        }
                                    } else {
                                        var608 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var553 = null;
                                        } else {
                                            var553 = this._level.map;
                                        }
                                        if (var515 >= 0 && var515 < var553.wid && var51 >= 0 && var51 < var553.hei) {
                                            if (var553.collisions[var515 + var51 * var553.wid] & 8 != 0) {
                                                if (var515 < 0 || var515 >= var553.wid || var51 + 1 < 0 || var51 + 1 >= var553.hei || var553.collisions[var515 + (var51 + 1) * var553.wid] & 1 != 0) {
                                                    var608 = var515 >= 0 && var515 < var553.wid && var51 - 1 >= 0 && var51 - 1 < var553.hei && var553.collisions[var515 + (var51 - 1) * var553.wid] & 512 != 0;
                                                } else {
                                                    var608 = true;
                                                }
                                            } else {
                                                var608 = false;
                                            }
                                        } else {
                                            var608 = false;
                                        }
                                    } else {
                                        var608 = false;
                                    }
                                }
                                if (!var608) {
                                    if (this._level == null) {
                                        var610 = null;
                                    } else {
                                        var610 = this._level.map;
                                    }
                                    var612 = cast(null, Int);
                                    wid7 = var610.wid;
                                    var615 = var515 + var51 * var610.wid;
                                    if (var615 >= var610.fastSpots.length) {
                                        var618 = false;
                                    } else {
                                        var621 = var610.fastSpots[var615];
                                        if (var621 != null) {
                                            if (var612 > 31) {
                                                var625 = var621.high;
                                            } else {
                                                var625 = var621.low;
                                            }
                                            var618 = var625 & 1 << var612 != 0;
                                        } else {
                                            var618 = false;
                                        }
                                    }
                                } else {
                                    var618 = true;
                                }
                                if (!var618) {
                                    var398 = false;
                                    break;
                                }
                                var631 = var397 - var393;
                                var397 = var631;
                                if (var631 < 0) {
                                    var51 += var52;
                                    var397 += var390;
                                }
                            }
                        }
                        var119 = var398;
                    }
                } else {
                    var635 = var128;
                    var636 = var140;
                    var637 = var149;
                    var638 = var160;
                    if (false) {
                        var63 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var63 = this.isPositionEmpty;
                    }
                    if (var63(var128, var140) && var63(var149, var160)) {
                        var642 = var160 - var140;
                        var643 = var149 - var128;
                        var645 = (var642 < 0 ? -var642 : var642);
                        var647 = (var643 < 0 ? -var643 : var643);
                        var648 = var645 > var647;
                        if (var645 > var647) {
                            var635 = var140;
                            var636 = var128;
                            var637 = var160;
                            var638 = var149;
                        }
                        if (var637 < var635) {
                            var649 = var635;
                            var635 = var637;
                            var637 = var649;
                            var650 = var636;
                            var636 = var638;
                            var638 = var650;
                        }
                        var651 = var637 - var635;
                        var652 = var638 - var636;
                        var656 = Math.floor((var638 - var636 < 0 ? -var652 : var652));
                        var660 = Math.floor(var651 / 2.0);
                        var661 = var636;
                        var662 = (var636 < var638 ? 1 : -1);
                        var663 = true;
                        if (var648) {
                            var666 = var637 + 1;
                            for (var667 in var635...var666) {
                                if (!var63(var661, var667)) {
                                    var663 = false;
                                    break;
                                }
                                var670 = var660 - var656;
                                var660 = var670;
                                if (var670 < 0) {
                                    var661 += var662;
                                    var660 += var651;
                                }
                            }
                        } else {
                            var676 = var637 + 1;
                            for (var677 in var635...var676) {
                                if (!var63(var677, var661)) {
                                    var663 = false;
                                    break;
                                }
                                var680 = var660 - var656;
                                var660 = var680;
                                if (var680 < 0) {
                                    var661 += var662;
                                    var660 += var651;
                                }
                            }
                        }
                        var119 = var663;
                    } else {
                        var119 = false;
                    }
                }
            }
        } else {
            var119 = false;
        }
        if (var119) {
            return this.aTarget.canBeDetected();
        }
        return false;
    }

    public function cancelChain(): Void {
        this.atkCount = 0;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(205520896);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.rampageSkl.resetCoolDown();
        super.resetQueuedOldSkill();
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        super.onBreach(a);
        this.cancelChain();
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8) {
            if (this.affects[8].length > 0) {
                this.cancelChain();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Rampager.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Rampager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Rampager.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }

    public static function __anon_28443(arg0: __ClosureCtx_13678, teleJumpExec: Float): Void {
        (switch (arg0) { case __ClosureCtx_13678.Ctx(__param, _): __param; }).cancelChain();
        (switch (arg0) { case __ClosureCtx_13678.Ctx(_, __param): __param; })(teleJumpExec);
    }

    public static function __anon_28448(chainWith: __ClosureCtx_13686, inf: Float): Void {
        var var59: Float;
        var var65: Float;
        var var68: Int;
        var pf: Platform;
        var var76: Float;
        var var88: Bool;
        var get3: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var cdInst: tool.Cooldown.CdInst;
        var var42: Float = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).dir * cast((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, __param, _): __param; }).props.bump, Float);
        var life2: Int = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).life;
        if (life2 > 0 && !(switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).destroyed) {
            var var46: Int = (var42 > 0.0 ? 1 : -1);
            var var56: Float = 0.5 + ((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).dx + (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).bdx + (var42 < 0.0 ? -var42 : var42)) * 5.0;
            if ((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).get_pf() == null) {
                var59 = 0.0;
            } else {
                var65 = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cx + (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).xr;
                if (var46 == -1) {
                    var68 = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).get_pf().left;
                } else {
                    pf = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).get_pf();
                    var68 = pf.left + pf.wid - 1 + 1;
                }
                var76 = var65 - var68;
                var59 = (var76 < 0.0 ? -var76 : var76);
            }
            if (var56 < var59) {
                (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).bump(var42, 0.0, true);
            }
        }
        var var81: en.mob.Rampager = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; });
        var var83: Int = var81.atkCount - 1;
        var81.atkCount = var83;
        if (var83 > 0) {
            var aTarget2: Entity = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).aTarget;
            var88 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var88 = false;
        }
        if (var88) {
            var oldSkill: OldSkill = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).getOldSkill((switch (chainWith) { case __ClosureCtx_13686.Ctx(__param, _, _): __param; }));
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + (switch (chainWith) { case __ClosureCtx_13686.Ctx(__param, _, _): __param; });
            }
            var var28: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).queueAttack(var28, false, null);
        } else {
            if ((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos == null) {
                get3 = Data.mob.byId.get((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).type);
                (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos = get3;
            }
            (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).lockAiS(cast((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos.props.delay, Float));
            var cd2: tool.Cooldown = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(205520896);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            var cd4: tool.Cooldown = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cd;
            var cd3: tool.Cooldown = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cd;
            if ((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos == null) {
                get4 = Data.mob.byId.get((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).type);
                (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos = get4;
            }
            var var138: Float = Math.ffloor(cast((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos.props.delay, Float) * cd3.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(1692401664);
            if (get5 == null || !(var138 < get5.frames) || !false) {
                if (var138 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd4.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var138;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1692401664, var138);
                        cd4.fastCheck.set(1692401664, cdInst);
                        cd4.cdList.push(cdInst);
                    }
                }
            }
            (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).rampageSkl.resetCoolDown();
        }
    }
}
