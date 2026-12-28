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
        return ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Rampager0_n.png", hxd.res.Image); }) : hxd.res.Image));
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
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
                this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_rampager_step.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.getOldSkillInfos("rampage").props.height, null, null);
            }
        }
    };
    }

    public override function initSkills(): Void {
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
        this.jumpBackSkl.playReleaseSfx(null, null);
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
        this.rampageSkl.playChargeSfx(null, null);
        this.spr.get_anim().play("rage", null, null).loop(null);
        this._level.fx.wakeUp(this);
    };
        this.rampageSkl.dynOnExecute = (inf) -> {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(205520896, inf1.coolDown * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1692401664);
        this.spr.get_anim().stopWithStateAnims();
        this.rampageSkl.playReleaseSfx(null, null);
        this.atkCount = 4;
        this._level.fx.dispShockWave(this.get_headX(), this.get_headY(), 120.0, null, null);
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 23316) : Array<en.mob.Rampager>)) {
            var1.push(var8);
        }
        return var1;
    };
        var teleJumpExec: ((Float) -> Void) = this.teleJump.dynOnExecute;
        this.teleJump.dynOnExecute = function(ratio: Float): Void {
            this.cancelChain();
            teleJumpExec(ratio);
        };
        if (this.elite) {
            var matches = this.oldSkills.filter(function(skill) return skill.id == this.eliteSkillId);
            var eliteAtk: tool.skill.OldMobSkill = (cast matches[0] : tool.skill.OldMobSkill);
            if (eliteAtk != null) {
                var defaultCanUse = eliteAtk.canUse;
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
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        atk.playReleaseSfx(null, null);
        var p: HParticle = this._level.fx.playMobAttackAnim(this, fxId, 16777215, null, null);
        p.animSpd = atk.getCastSpeed();
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void {
            var var42: Float = this.dir * cast(inf.props.bump, Float);
            var life2: Int = this.life;
            if (life2 > 0 && !this.destroyed) {
                var var46: Int = (var42 > 0.0 ? 1 : -1);
                var var56: Float = 0.5 + (this.dx + this.bdx + (var42 < 0.0 ? -var42 : var42)) * 5.0;
                var var59: Float;
                if (this.get_pf() == null) {
                    var59 = 0.0;
                } else {
                    var var65: Float;
                    var65 = this.cx + this.xr;
                    var var68: Int;
                    if (var46 == -1) {
                        var68 = this.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = this.get_pf();
                        var68 = pf.left + pf.wid - 1 + 1;
                    }
                    var var76: Float;
                    var76 = var65 - var68;
                    var59 = (var76 < 0.0 ? -var76 : var76);
                }
                if (var56 < var59) {
                    this.bump(var42, 0.0, true);
                }
            }
            var var81: en.mob.Rampager = this;
            var var83: Int = var81.atkCount - 1;
            var81.atkCount = var83;
            var var88: Bool;
            if (var83 > 0) {
                var aTarget2: Entity = this.aTarget;
                var88 = aTarget2.life > 0 && !aTarget2.destroyed;
            } else {
                var88 = false;
            }
            if (var88) {
                var oldSkill: OldSkill = this.getOldSkill(chainWith);
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + chainWith;
                }
                var var28: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(var28, false, null);
            } else {
                if (this._infos == null) {
                    var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                    get3 = Data.mob.byId.get(this.type);
                    this._infos = get3;
                }
                this.lockAiS(cast(this._infos.props.delay, Float));
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(205520896);
                var cd4: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                if (this._infos == null) {
                    var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                    get4 = Data.mob.byId.get(this.type);
                    this._infos = get4;
                }
                cd4._setF(1692401664, cast(this._infos.props.delay, Float) * cd3.baseFps, false);
                this.rampageSkl.resetCoolDown();
            }
        };
        atk.dynOnTouchEntity = (this_) -> {
        var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        if (this_.life > 0 && !this_.destroyed) {
            var var76: Float = this.dir * cast(inf.props.bump, Float);
            this_.bump(var76 * 0.5, 0.0, null);
        } else {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(205520896);
            var cd4: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            if (this._infos == null) {
                get3 = Data.mob.byId.get(this.type);
                this._infos = get3;
            }
            cd4._setF(1692401664, cast(this._infos.props.delay, Float) * cd3.baseFps, false);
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
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var14: Null<Float>;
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
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        super.behaviourAi();
        var var22: Bool;
        if (this._level != null) {
            var var8: level.LevelMap;
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            if (var8 != null) {
                var var58: level.LevelMap;
                if (this._level == null) {
                    var58 = null;
                } else {
                    var58 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var61: Int;
                var61 = this.cy + 1;
                if ((cx2 >= 0 && cx2 < var58.wid && var61 >= 0 && var61 < var58.hei ? var58.collisions[cx2 + var61 * var58.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var22 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var84: level.LevelMap;
                        if (this._level == null) {
                            var84 = null;
                        } else {
                            var84 = this._level.map;
                        }
                        var cx3: Int;
                        cx3 = this.cx;
                        var cy2: Int;
                        cy2 = this.cy;
                        var22 = cx3 >= 0 && cx3 < var84.wid && cy2 >= 0 && cy2 < var84.hei && var84.collisions[cx3 + cy2 * var84.wid] & 512 != 0;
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
        var var29: Bool;
        if (var22 && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2._level != null) {
                var var113: level.LevelMap;
                if (aTarget2._level == null) {
                    var113 = null;
                } else {
                    var113 = aTarget2._level.map;
                }
                if (var113 != null) {
                    var var116: level.LevelMap;
                    if (aTarget2._level == null) {
                        var116 = null;
                    } else {
                        var116 = aTarget2._level.map;
                    }
                    var cx4: Int;
                    cx4 = aTarget2.cx;
                    var var121: Int;
                    var121 = aTarget2.cy + 1;
                    if ((cx4 >= 0 && cx4 < var116.wid && var121 >= 0 && var121 < var116.hei ? var116.collisions[cx4 + var121 * var116.wid] & 1 != 0 : true) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0) {
                        var29 = true;
                    } else {
                        if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                            var var152: level.LevelMap;
                            if (aTarget2._level == null) {
                                var152 = null;
                            } else {
                                var152 = aTarget2._level.map;
                            }
                            var cx5: Int;
                            cx5 = aTarget2.cx;
                            var cy3: Int;
                            cy3 = aTarget2.cy;
                            var29 = cx5 >= 0 && cx5 < var152.wid && cy3 >= 0 && cy3 < var152.hei && var152.collisions[cx5 + cy3 * var152.wid] & 512 != 0;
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
        var var278: Bool;
        if (!this.cd.fastCheck.exists(205520896)) {
            var var48: Bool;
            if (pr.Game.ME.curLevel == this._level) {
                if (this._level.viewport != null) {
                    var viewport2: Viewport;
                    viewport2 = this._level.viewport;
                    var var185: Float;
                    var185 = this.cx + this.xr;
                    var var28: Float;
                    var28 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var propsNear: Int;
                    propsNear = Std.int(cast(this._infos.props.near, Float));
                    var var195: Float;
                    var195 = var185 * 24.0 - viewport2.x;
                    if (((viewport2.wid >> 1) + propsNear : Float) >= (var195 < 0.0 ? -var195 : var195)) {
                        var var203: Float;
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
            var var50: Bool;
            if (var48) {
                if (this._level != null) {
                    var var212: level.LevelMap;
                    if (this._level == null) {
                        var212 = null;
                    } else {
                        var212 = this._level.map;
                    }
                    if (var212 != null) {
                        var var215: level.LevelMap;
                        if (this._level == null) {
                            var215 = null;
                        } else {
                            var215 = this._level.map;
                        }
                        var cx6: Int;
                        cx6 = this.cx;
                        var var220: Int;
                        var220 = this.cy + 1;
                        if ((cx6 >= 0 && cx6 < var215.wid && var220 >= 0 && var220 < var215.hei ? var215.collisions[cx6 + var220 * var215.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            var50 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var var254: level.LevelMap;
                                if (this._level == null) {
                                    var254 = null;
                                } else {
                                    var254 = this._level.map;
                                }
                                var cx7: Int;
                                cx7 = this.cx;
                                var cy4: Int;
                                cy4 = this.cy;
                                var50 = cx7 >= 0 && cx7 < var254.wid && cy4 >= 0 && cy4 < var254.hei && var254.collisions[cx7 + cy4 * var254.wid] & 512 != 0;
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
        var var297: Bool;
        if (var278 && this.shouldGoRampage() && this.aTarget != null) {
            if (this.aTarget.inSanctuaryRoom(this)) {
                var var52: level.Room;
                if (this._level == null) {
                    var52 = null;
                } else {
                    var var286: level.LevelMap;
                    if (this._level == null) {
                        var286 = null;
                    } else {
                        var286 = this._level.map;
                    }
                    var52 = var286.getRoomAt(this.cx, this.cy);
                }
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var var53: level.Room;
                if (aTarget3._level == null) {
                    var53 = null;
                } else {
                    var var293: level.LevelMap;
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
        var var10: Bool;
        if (!(0.0 < this.rampageSkl.chargeF)) {
            if (this.affects[8].length <= 0) {
                if (this.affects[23].length <= 0 && this.aTarget != null) {
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    var var76: Int = (aTarget2 == null ? this.dir : ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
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
        var var119: Bool;
        if (var10 && this.aTarget.get_pf() == super.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var var91:Bool = false;
            var var15:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var var21: Bool;
            if (Std.is(aTarget3, en.inter.Door) || Std.is(aTarget3, en.active.EtheralDoorSocle)) {
                var var19: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = aTarget3.cx;
                var cy2: Int;
                cy2 = aTarget3.cy;
                var21 = var19.hasColl(cx2, cy2);
            } else {
                var21 = false;
            }
            if (var21) {
                var119 = super.sightCheckCase(aTarget3.cx - 1, aTarget3.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget3.cx + 1, aTarget3.cy, (null : Null<Int>));
            } else {
                var var128: Int;
                var128 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var140: Int;
                var140 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var149: Int;
                var149 = Std.int((aTarget3.cx + aTarget3.xr) * 24.0 / 24.0);
                var var160: Int;
                var160 = Std.int(((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5) / 24.0);
                if (var15 != null) {
                    var var161: Int;
                    var161 = var128;
                    var var34: Int;
                    var34 = var140;
                    var var35: Int;
                    var35 = var149;
                    var var36: Int;
                    var36 = var160;
                    var var163: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var24: LevelMap;
                    var var42: Bool;
                    if (!(var128 >= 0 && var128 < var163.wid && var140 >= 0 && var140 < var163.hei) || var163.hasColl(var128, var140) && var163.collisions[var128 + var140 * var163.wid] & 4 == 0) {
                        if (var91) {
                            if ((this : Entity)._level == null) {
                                var24 = null;
                            } else {
                                var24 = (this : Entity)._level.map;
                            }
                            if (var128 >= 0 && var128 < var24.wid && var140 >= 0 && var140 < var24.hei) {
                                if (var24.collisions[var128 + var140 * var24.wid] & 8 != 0) {
                                    if (var24.hasColl(var128, var140 + 1)) {
                                        var roundtripIndex = var140 - 1;
                                        var42 = var128 >= 0 && var128 < var24.wid && roundtripIndex >= 0 && roundtripIndex < var24.hei && var24.collisions[var128 + (roundtripIndex) * var24.wid] & 512 != 0;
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
                    var var44: Bool;
                    if (!var42) {
                        var var249: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var251: Int;
                        var251 = cast(var15, Int);
                        var var254: Int;
                        var254 = var128 + var140 * var249.wid;
                        if (var254 >= var249.fastSpots.length) {
                            var44 = false;
                        } else {
                            var var45: SpotFlags;
                            var45 = var249.fastSpots[var254];
                            if (var45 != null && (var251 > 31 ? var45.high : var45.low) & 1 << var251 != 0) { var44 = true; } else { var44 = false; }
                        }
                    } else {
                        var44 = true;
                    }
                    var var378: Bool;
                    if (var44) {
                        var var268: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var40: LevelMap;
                        var var46: Bool;
                        if (!(var149 >= 0 && var149 < var268.wid && var160 >= 0 && var160 < var268.hei) || var268.hasColl(var149, var160) && var268.collisions[var149 + var160 * var268.wid] & 4 == 0) {
                            if (var91) {
                                if ((this : Entity)._level == null) {
                                    var40 = null;
                                } else {
                                    var40 = (this : Entity)._level.map;
                                }
                                if (var149 >= 0 && var149 < var40.wid && var160 >= 0 && var160 < var40.hei) {
                                    if (var40.collisions[var149 + var160 * var40.wid] & 8 != 0) {
                                        if (var40.hasColl(var149, var160 + 1)) {
                                            var roundtripIndex = var160 - 1;
                                            var46 = var149 >= 0 && var149 < var40.wid && roundtripIndex >= 0 && roundtripIndex < var40.hei && var40.collisions[var149 + (roundtripIndex) * var40.wid] & 512 != 0;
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
                        var var47: Bool;
                        if (!var46) {
                            var var359: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var361: Int;
                            var361 = cast(var15, Int);
                            var var364: Int;
                            var364 = var149 + var160 * var359.wid;
                            if (var364 >= var359.fastSpots.length) {
                                var47 = false;
                            } else {
                                var var369: SpotFlags;
                                var369 = var359.fastSpots[var364];
                                if (var369 != null && (var361 > 31 ? var369.high : var369.low) & 1 << var361 != 0) { var47 = true; } else { var47 = false; }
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
                        var var381: Int;
                        var381 = var160 - var140;
                        var var382: Int;
                        var382 = var149 - var128;
                        var var384: Int;
                        var384 = (var381 < 0 ? -var381 : var381);
                        var var386: Int;
                        var386 = (var382 < 0 ? -var382 : var382);
                        var var387: Bool;
                        var387 = var384 > var386;
                        if (var387) {
                            var161 = var140;
                            var34 = var128;
                            var35 = var160;
                            var36 = var149;
                        }
                        if (var35 < var161) {
                            var var388: Int;
                            var388 = var161;
                            var161 = var35;
                            var35 = var388;
                            var var389: Int;
                            var389 = var34;
                            var34 = var36;
                            var36 = var389;
                        }
                        var var390: Int;
                        var390 = var35 - var161;
                        var var391: Int;
                        var391 = var36 - var34;
                        var var393: Int;
                        var var393T: Int = (var391 < 0 ? -var391 : var391);
                        var393 = Math.floor(var393T);
                        var var397: Int;
                        var397 = Math.floor(var390 / 2.0);
                        var var51: Int;
                        var51 = var34;
                        var var52: Int;
                        var52 = (var34 < var36 ? 1 : -1);
                        var var398: Bool;
                        var398 = true;
                        if (var387) {
                            for (var399 in var161...(var35 + 1)) {
                                var var401: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var var434: LevelMap;
                                var var60: Bool;
                                if (!(var51 >= 0 && var51 < var401.wid && var399 >= 0 && var399 < var401.hei) || (var51 >= 0 && var51 < var401.wid && var399 >= 0 && var399 < var401.hei ? var401.collisions[var51 + var399 * var401.wid] & 1 != 0 : true) && var401.collisions[var51 + var399 * var401.wid] & 4 == 0) {
                                    if (var91) {
                                        if (roundtripReceiver._level == null) {
                                            var434 = null;
                                        } else {
                                            var434 = roundtripReceiver._level.map;
                                        }
                                        if (var51 >= 0 && var51 < var434.wid && var399 >= 0 && var399 < var434.hei) {
                                            if (var434.collisions[var51 + var399 * var434.wid] & 8 != 0) {
                                                if (var434.hasColl(var51, var399 + 1)) {
                                                    var roundtripIndex = var399 - 1;
                                                    var60 = var51 >= 0 && var51 < var434.wid && roundtripIndex >= 0 && roundtripIndex < var434.hei && var434.collisions[var51 + (roundtripIndex) * var434.wid] & 512 != 0;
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
                                var var62: Bool;
                                if (!var60) {
                                    var var488: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var490: Int;
                                    var490 = cast(var15, Int);
                                    var var493: Int;
                                    var493 = var51 + var399 * var488.wid;
                                    if (var493 >= var488.fastSpots.length) {
                                        var62 = false;
                                    } else {
                                        var var498: SpotFlags;
                                        var498 = var488.fastSpots[var493];
                                        if (var498 != null && (var490 > 31 ? var498.high : var498.low) & 1 << var490 != 0) { var62 = true; } else { var62 = false; }
                                    }
                                } else {
                                    var62 = true;
                                }
                                if (!var62) {
                                    var398 = false;
                                    break;
                                }
                                var var508: Int;
                                var508 = var397 - var393;
                                var397 = var508;
                                if (var508 < 0) {
                                    var51 += var52;
                                    var397 += var390;
                                }
                            }
                        } else {
                            for (var515 in var161...(var35 + 1)) {
                                var var517: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var var553: LevelMap;
                                var var608: Bool;
                                if (!(var515 >= 0 && var515 < var517.wid && var51 >= 0 && var51 < var517.hei) || (var515 >= 0 && var515 < var517.wid && var51 >= 0 && var51 < var517.hei ? var517.collisions[var515 + var51 * var517.wid] & 1 != 0 : true) && var517.collisions[var515 + var51 * var517.wid] & 4 == 0) {
                                    if (var91) {
                                        if (roundtripReceiver._level == null) {
                                            var553 = null;
                                        } else {
                                            var553 = roundtripReceiver._level.map;
                                        }
                                        if (var515 >= 0 && var515 < var553.wid && var51 >= 0 && var51 < var553.hei) {
                                            if (var553.collisions[var515 + var51 * var553.wid] & 8 != 0) {
                                                if (var553.hasColl(var515, var51 + 1)) {
                                                    var roundtripIndex = var51 - 1;
                                                    var608 = var515 >= 0 && var515 < var553.wid && roundtripIndex >= 0 && roundtripIndex < var553.hei && var553.collisions[var515 + (roundtripIndex) * var553.wid] & 512 != 0;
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
                                var var618: Bool;
                                if (!var608) {
                                    var var610: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var var612: Int;
                                    var612 = cast(var15, Int);
                                    var var615: Int;
                                    var615 = var515 + var51 * var610.wid;
                                    if (var615 >= var610.fastSpots.length) {
                                        var618 = false;
                                    } else {
                                        var var621: SpotFlags;
                                        var621 = var610.fastSpots[var615];
                                        if (var621 != null && (var612 > 31 ? var621.high : var621.low) & 1 << var612 != 0) { var618 = true; } else { var618 = false; }
                                    }
                                } else {
                                    var618 = true;
                                }
                                if (!var618) {
                                    var398 = false;
                                    break;
                                }
                                var var631: Int;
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
                    var var635: Int;
                    var635 = var128;
                    var var636: Int;
                    var636 = var140;
                    var var637: Int;
                    var637 = var149;
                    var var638: Int;
                    var638 = var160;
                    var var63: ((Int, Int) -> Bool) = (var91 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var63(var128, var140) && var63(var149, var160))) {
                        var119 = false;
                    } else {
                        var var642: Int;
                        var642 = var160 - var140;
                        var var643: Int;
                        var643 = var149 - var128;
                        var var645: Int;
                        var645 = (var642 < 0 ? -var642 : var642);
                        var var647: Int;
                        var647 = (var643 < 0 ? -var643 : var643);
                        var var648: Bool;
                        var648 = var645 > var647;
                        if (var648) {
                            var635 = var140;
                            var636 = var128;
                            var637 = var160;
                            var638 = var149;
                        }
                        if (var637 < var635) {
                            var var649: Int;
                            var649 = var635;
                            var635 = var637;
                            var637 = var649;
                            var var650: Int;
                            var650 = var636;
                            var636 = var638;
                            var638 = var650;
                        }
                        var var651: Int;
                        var651 = var637 - var635;
                        var var652: Int;
                        var652 = var638 - var636;
                        var var656: Int;
                        var var656T: Int = (var652 < 0 ? -var652 : var652);
                        var656 = Math.floor(var656T);
                        var var660: Int;
                        var660 = Math.floor(var651 / 2.0);
                        var var661: Int;
                        var661 = var636;
                        var var662: Int;
                        var662 = (var636 < var638 ? 1 : -1);
                        var var663: Bool;
                        var663 = true;
                        if (var648) {
                            for (var667 in var635...(var637 + 1)) {
                                if (!var63(var661, var667)) {
                                    var663 = false;
                                    break;
                                }
                                var var670: Int;
                                var670 = var660 - var656;
                                var660 = var670;
                                if (var670 < 0) {
                                    var661 += var662;
                                    var660 += var651;
                                }
                            }
                        } else {
                            for (var677 in var635...(var637 + 1)) {
                                if (!var63(var677, var661)) {
                                    var663 = false;
                                    break;
                                }
                                var var680: Int;
                                var680 = var660 - var656;
                                var660 = var680;
                                if (var680 < 0) {
                                    var661 += var662;
                                    var660 += var651;
                                }
                            }
                        }
                        var119 = var663;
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
        cd2._unsetK(205520896);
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
        var var42: Float = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).dir * cast((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, __param, _): __param; }).props.bump, Float);
        var life2: Int = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).life;
        if (life2 > 0 && !(switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).destroyed) {
            var var46: Int = (var42 > 0.0 ? 1 : -1);
            var var56: Float = 0.5 + ((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).dx + (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).bdx + (var42 < 0.0 ? -var42 : var42)) * 5.0;
            var var59: Float;
            if ((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).get_pf() == null) {
                var59 = 0.0;
            } else {
                var var65: Float;
                var65 = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cx + (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).xr;
                var var68: Int;
                if (var46 == -1) {
                    var68 = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).get_pf().left;
                } else {
                    var pf: Platform;
                    pf = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).get_pf();
                    var68 = pf.left + pf.wid - 1 + 1;
                }
                var var76: Float;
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
        var var88: Bool;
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
                var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                get3 = Data.mob.byId.get((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).type);
                (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos = get3;
            }
            (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).lockAiS(cast((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos.props.delay, Float));
            var cd2: tool.Cooldown = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cd;
            cd2._unsetK(205520896);
            var cd4: tool.Cooldown = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cd;
            var cd3: tool.Cooldown = (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).cd;
            if ((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos == null) {
                var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                get4 = Data.mob.byId.get((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).type);
                (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos = get4;
            }
            cd4._setF(1692401664, cast((switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; })._infos.props.delay, Float) * cd3.baseFps, false);
            (switch (chainWith) { case __ClosureCtx_13686.Ctx(_, _, __param): __param; }).rampageSkl.resetCoolDown();
        }
    }
}
