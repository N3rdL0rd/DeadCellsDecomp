// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_14200;
class Stomper extends en.Mob {
    public static var __eclids: Array<Int> = [36422, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Stomper);

    public var stomp: tool.CPoint;
    public var stompTcx: Int;
    public var jumpInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var useIdleA: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.useIdleA = true;
        super(lvl, x, y, "Stomper", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.setAffectResist(8, 1.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Stomper {
        var e: en.mob.Stomper = new en.mob.Stomper(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
    super.initGfx();
    var get4: SpriteLib = Assets.lib.get("atlas/stomper.atlas");
    var loader: hxd.res.Loader = hxd.Res.get_loader();
    super.initSprite(get4, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/stomper0_n.png", hxd.res.Image) : hxd.res.Image)));
    this.spr.get_anim().registerStateAnim("jumpLoop", 20, null, function(): Bool {
        var var8: Float;
        var var7: Bool;
        if (this.cd.fastCheck.exists(1226833920)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(1226833920);
            if (get2 == null) {
                var8 = 0.0;
            } else {
                var8 = get2.frames;
            }
            var7 = var8 / this.cd.baseFps > 0.1;
        } else {
            var7 = false;
        }
        if (!var7) {
            var var25: Float;
            if (this.cd.fastCheck.exists(73400320)) {
                var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
                if (get3 == null) {
                    var25 = 0.0;
                } else {
                    var25 = get3.frames;
                }
            } else {
                return false;
            }
            return var25 / this.cd.baseFps >= 0.1;
        }
        return true;
    });
    this.spr.get_anim().registerStateAnim("land", 12, null, function(): Bool {
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var51 = (this._level == null ? null : this._level.map);
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var51 = (this._level == null ? null : this._level.map);
                    var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
            return this.cd.fastCheck.exists(2086666240);
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("jumpLoop", 11, null, function(): Bool {
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var51 = (this._level == null ? null : this._level.map);
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var51 = (this._level == null ? null : this._level.map);
                    var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
    this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var18 = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var51 = (this._level == null ? null : this._level.map);
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var51 = (this._level == null ? null : this._level.map);
                    var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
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
    });
    this.spr.get_anim().registerStateAnim("walk", 3, null, this.isWalking);
    this.spr.get_anim().registerStateAnim("idleB", 2, 1.5, function(): Bool {
        if (this.cd.fastCheck.exists(-2067791872)) {
            return !this.useIdleA;
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("idleA", 1, 1.5, function(): Bool {
        if (this.cd.fastCheck.exists(-2067791872)) {
            return this.useIdleA;
        }
        return false;
    });
    this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    this.spr.get_anim().registerTransition("atk", "*", "atkIdle", null, null, null);
    this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
    this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", cast 2, null, null);
    this.spr.get_anim().registerTransition("idle", "jumpLoad", "idleJumpLoad", cast 1, null, null);
    this.spr.get_anim().registerTransition("jumpLoop", "idle", "jumpLoopIdle", cast 2, null, null);
    this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", cast 2, null, null);
    this.spr.get_anim().registerTransition("stun", "idle", "stunIlde", null, null, null);
    this.sprScaleX = this.sprScaleY = 0.75;
    this.stomp = new tool.CPoint(0, 0);
    this.stompTcx = -1;
}

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(-2065694720, 0.1 * this.cd.baseFps, false);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var count: Int = 0;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var18) {
            return !this.cd.fastCheck.exists(1226833920);
        }
        return false;
    };
        atk.addFrontRect(inf.radius, 4.0, null, null, null);
        atk.dynOnChargeStart = function(): Void {
            if (atk.data == null) {
                count = cast(inf.props.count, Int);
            } else {
                var var11: en.mob.Stomper = this;
                var var52: Int = (var11.dir * -1 >= 0 ? 1 : -1);
                if (var11.onDirChange != null && var11.dir != var52) {
                    var11.onDirChange(var52);
                }
                var11.dir = var52;
            }
            var loop2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            atk.playChargeSfx(null, null);
            var tcx: Int = this.getStompTcx(cast(inf.props.distance, Float));
            var var29: LevelMap = (this._level == null ? null : this._level.map);
            var y: Int = var29.getGroundY(this.cx, this.cy);
            var d: Float = inf.charge;
            var propsMove: Float = cast(inf.props.move, Float);
            var var92: Int = this.cx + this.dir * Std.int(propsMove) - tcx;
            var dist: Int = (var92 < 0 ? -var92 : var92);
            for (dx in 0...dist) {
                var var95: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                var95 = inf;
                var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                props2 = var95.props;
                var propsMove2: Float;
                propsMove2 = cast(props2.move, Float);
                var var98: en.mob.Stomper;
                var98 = this;
                var var99: pr.Level;
                var99 = var98._level;
                var fx2: Fx;
                fx2 = var98._level.fx;
                var var103: Int;
                var103 = this.cx + this.dir * Std.int(propsMove2);
                var var104: en.mob.Stomper;
                var104 = this;
                var dir2: Int;
                dir2 = var104.dir;
                fx2.groundAreaAnnounce((var103 + dx * dir2 + 0.5) * 24.0, (y + 1) * 24, 8445153, dx / (dist - 1), inf.charge);
            }
        };
        atk.dynOnAttackAnim = () -> {
        var var66: Float;
        var var72: Float;
        var var75: Int;
        var pf: Platform;
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        var var47: Float = cast(inf.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var53: Int = (var47 > 0.0 ? 1 : -1);
            var var63: Float = 0.5 + (this.dx + this.bdx + (var47 < 0.0 ? -var47 : var47)) * 5.0;
            if (this.get_pf() == null) {
                var66 = 0.0;
            } else {
                var72 = this.cx + this.xr;
                if (var53 == -1) {
                    var75 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var75 = pf.left + pf.wid - 1 + 1;
                }
                var var83: Float = var72 - var75;
                var66 = (var83 < 0.0 ? -var83 : var83);
            }
            if (var63 < var66) {
                this.bump(var47, 0.0, true);
            }
        }
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void {
            this._level.viewport.shakeS(0.2, 0.5, 1.0);
            var stomp2: tool.CPoint = this.stomp;
            var propsMove: Float = cast(inf.props.move, Float);
            var var32: Int = this.cx + this.dir * Std.int(propsMove);
            var var16: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = var16.getGroundY(this.cx, this.cy);
            stomp2.cx = var32;
            stomp2.cy = groundY;
            this.stompTcx = this.getStompTcx(cast(inf.props.distance, Float));
            if (--count > 0) {
                atk.resetCoolDown();
                var oldSkill: OldSkill = this.getOldSkill("cc");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "cc";
                }
                var var60: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(var60, false, 1);
            }
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump");
        this.jumpInf = inf1;
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnAttackAnim = () -> {};
        s.dynOnExecute = (inf) -> {
        var var9: Float;
        var d: Float;
        var propsDistance: Float = cast(inf1.props.distance, Float);
        if (this.aTarget == null) {
            var9 = 999.0;
        } else {
            var var36: Int = this.cx - this.aTarget.cx;
            var9 = (var36 < 0 ? -var36 : var36) - 2;
        }
        if (propsDistance < var9) {
            d = propsDistance;
        } else {
            d = var9;
        }
        this.get_mvWalk().hJump(this.dir * d, cast(inf1.props.height, Float), cast(inf1.props.speed, Float), false);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1226833920, 99999.0 * this.cd.baseFps, false);
        this.spr.get_anim().stopWithStateAnims();
        s.playReleaseSfx(null, null);
        return;
    };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 36422) : Array<en.mob.Stomper>)) {
            var1.push(var8);
        }
        return var1;
    };
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this._level.viewport.bumpAng(1.57, cast 2);
            this._level.viewport.shakeS(0.0, 0.3, 1.0);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            super.getOldSkill("jump").playHitSfx(null, null);
            var t: Float = this.jumpInf.lockAiAfter;
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(-2063597568, t * this.cd.baseFps, false);
            super.lockAiS(t);
        }
    }

    public function getStompTcx(maxDist: Float): Int {
        var cx2: Int = this.cx;
        var dir2: Int = this.dir;
        var var5: Float;
        if (super.get_pf() == null) {
            var5 = 0.0;
        } else {
            var var14: Float = this.cx + this.xr;
            var var16: Int;
            if (dir2 == -1) {
                var16 = super.get_pf().left;
            } else {
                var pf: Platform;
                pf = super.get_pf();
                var16 = pf.left + pf.wid - 1 + 1;
            }
            var var23: Float = var14 - var16;
            var5 = (var23 < 0.0 ? -var23 : var23);
        }
        var var25: Float = (var5 < maxDist ? var5 : maxDist);
        return cx2 + Std.int(var25 * this.dir);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e.canBeHitBy(this) && super.isOpponent(e) && this.cd.fastCheck.exists(1226833920) && !e.cd.fastCheck.exists(-2061500416)) {
            if (e.affects[3].length <= 0 && !Std.is(e, en.Interactive)) {
                var eCd: tool.Cooldown;
                eCd = e.cd;
                eCd._setF(-2061500416, cast(this.jumpInf.props.effectCD, Float) * e.cd.baseFps, false);
                e.setAffectS(8, cast(this.jumpInf.props.stunTime, Float));
                e.bump(this.dir * cast(this.jumpInf.props.bump, Float), -0.1, null);
            }
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.aTarget == null || !this.aTarget.canBeDetected()) {
            this.behaviour_platformPatrol();
        } else {
            var var23: Bool;
            if (!super.hasSkillCharging()) {
                if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                    var groundMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var groundX: Int = this.cx;
                    var groundY: Int = this.cy + 1;
                    if (!(groundMap3.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                            var slopeX: Int = this.cx;
                            var slopeY: Int = this.cy;
                            var23 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    } else {
                        var23 = true;
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
            var var166: Bool;
            if (var23 && this.queuedOldSkill == null && this.aTarget.get_pf() == super.get_pf()) {
                var aTarget2: Entity = this.aTarget;
                var var35: Bool;
                var rtFlag0:Bool = false;
                var rtLimit0:Null<Int> = null;
                var rtOwner0:Entity = this;
                if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var var134: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int = aTarget2.cx;
                    var cy2: Int = aTarget2.cy;
                    var35 = var134.hasColl(cx3, cy2);
                } else {
                    var35 = false;
                }
                if (var35) {
                    var166 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                } else {
                    var var172: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var var178: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var var184: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var var190: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (rtLimit0 != null) {
                        var var191: Int = var172;
                        var var192: Int = var178;
                        var var193: Int = var184;
                        var var43: Int = var190;
                        var var195: LevelMap;
                        if ((this : Entity)._level == null) {
                            var195 = null;
                        } else {
                            var195 = (this : Entity)._level.map;
                        }
                        var var228: LevelMap;
                        var var48: Bool;
                        if (!(var172 >= 0 && var172 < var195.wid && var178 >= 0 && var178 < var195.hei) || var195.hasColl(var172, var178) && var195.collisions[var172 + var178 * var195.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    var228 = null;
                                } else {
                                    var228 = (this : Entity)._level.map;
                                }
                                if (var172 >= 0 && var172 < var228.wid && var178 >= 0 && var178 < var228.hei) {
                                    if (var228.collisions[var172 + var178 * var228.wid] & 8 != 0) {
                                        if (var228.hasColl(var172, var178 + 1)) {
                                            var rtIndex = var178 - 1;
                                            var48 = var172 >= 0 && var172 < var228.wid && rtIndex >= 0 && rtIndex < var228.hei && var228.collisions[var172 + (rtIndex) * var228.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = true;
                        }
                        var var51: Bool;
                        if (!var48) {
                            var var282: LevelMap;
                            if ((this : Entity)._level == null) {
                                var282 = null;
                            } else {
                                var282 = (this : Entity)._level.map;
                            }
                            var var284: Int = cast(rtLimit0, Int);
                            var var287: Int = var172 + var178 * var282.wid;
                            if (var287 >= var282.fastSpots.length) {
                                var51 = false;
                            } else {
                                var var52: SpotFlags = var282.fastSpots[var287];
                                if (var52 != null && (var284 > 31 ? var52.high : var52.low) & 1 << var284 != 0) { var51 = true; } else { var51 = false; }
                            }
                        } else {
                            var51 = true;
                        }
                        var var408: Bool;
                        if (var51) {
                            var var298: LevelMap;
                            if ((this : Entity)._level == null) {
                                var298 = null;
                            } else {
                                var298 = (this : Entity)._level.map;
                            }
                            var var25: LevelMap;
                            var var54: Bool;
                            if (!(var184 >= 0 && var184 < var298.wid && var190 >= 0 && var190 < var298.hei) || var298.hasColl(var184, var190) && var298.collisions[var184 + var190 * var298.wid] & 4 == 0) {
                                if (rtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        var25 = null;
                                    } else {
                                        var25 = (this : Entity)._level.map;
                                    }
                                    if (var184 >= 0 && var184 < var25.wid && var190 >= 0 && var190 < var25.hei) {
                                        if (var25.collisions[var184 + var190 * var25.wid] & 8 != 0) {
                                            if (var25.hasColl(var184, var190 + 1)) {
                                                var rtIndex = var190 - 1;
                                                var54 = var184 >= 0 && var184 < var25.wid && rtIndex >= 0 && rtIndex < var25.hei && var25.collisions[var184 + (rtIndex) * var25.wid] & 512 != 0;
                                            } else {
                                                var54 = true;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            } else {
                                var54 = true;
                            }
                            var var55: Bool;
                            if (!var54) {
                                var var389: LevelMap;
                                if ((this : Entity)._level == null) {
                                    var389 = null;
                                } else {
                                    var389 = (this : Entity)._level.map;
                                }
                                var var391: Int = cast(rtLimit0, Int);
                                var var394: Int = var184 + var190 * var389.wid;
                                if (var394 >= var389.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    var var399: SpotFlags = var389.fastSpots[var394];
                                    if (var399 != null && (var391 > 31 ? var399.high : var399.low) & 1 << var391 != 0) { var55 = true; } else { var55 = false; }
                                }
                            } else {
                                var55 = true;
                            }
                            var408 = !var55;
                        } else {
                            var408 = true;
                        }
                        if (var408) {
                            var166 = false;
                        } else {
                            var var411: Int = var190 - var178;
                            var var412: Int = var184 - var172;
                            var var414: Int = (var411 < 0 ? -var411 : var411);
                            var var416: Int = (var412 < 0 ? -var412 : var412);
                            var var417: Bool = var414 > var416;
                            if (var417) {
                                var191 = var178;
                                var192 = var172;
                                var193 = var190;
                                var43 = var184;
                            }
                            if (var193 < var191) {
                                var var418: Int = var191;
                                var191 = var193;
                                var193 = var418;
                                var var419: Int = var192;
                                var192 = var43;
                                var43 = var419;
                            }
                            var var420: Int = var193 - var191;
                            var var421: Int = var43 - var192;
                            var var423T: Int = (var421 < 0 ? -var421 : var421);
                            var var423: Int = Math.floor(var423T);
                            var var427: Int = Math.floor(var420 / 2.0);
                            var var59: Int = var192;
                            var var60: Int = (var192 < var43 ? 1 : -1);
                            var var428: Bool = true;
                            if (var417) {
                                for (var429 in var191...(var193 + 1)) {
                                    var var431: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var68: Bool;
                                    if (!(var59 >= 0 && var59 < var431.wid && var429 >= 0 && var429 < var431.hei) || (var59 >= 0 && var59 < var431.wid && var429 >= 0 && var429 < var431.hei ? var431.collisions[var59 + var429 * var431.wid] & 1 != 0 : true) && var431.collisions[var59 + var429 * var431.wid] & 4 == 0) {
                                        if (rtFlag0) {
                                            var var464: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            if (var59 >= 0 && var59 < var464.wid && var429 >= 0 && var429 < var464.hei) {
                                                if (var464.collisions[var59 + var429 * var464.wid] & 8 != 0) {
                                                    if (var464.hasColl(var59, var429 + 1)) {
                                                        var rtIndex = var429 - 1;
                                                        var68 = var59 >= 0 && var59 < var464.wid && rtIndex >= 0 && rtIndex < var464.hei && var464.collisions[var59 + (rtIndex) * var464.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    } else {
                                        var68 = true;
                                    }
                                    var var70: Bool;
                                    if (!var68) {
                                        var var518: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        var var520: Int = cast(rtLimit0, Int);
                                        var var523: Int = var59 + var429 * var518.wid;
                                        if (var523 >= var518.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            var var528: SpotFlags = var518.fastSpots[var523];
                                            if (var528 != null && (var520 > 31 ? var528.high : var528.low) & 1 << var520 != 0) { var70 = true; } else { var70 = false; }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var428 = false;
                                        break;
                                    }
                                    var427 -= var423;
                                    if (var427 < 0) {
                                        var59 += var60;
                                        var427 += var420;
                                    }
                                }
                            } else {
                                for (var545 in var191...(var193 + 1)) {
                                    var var547: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var638: Bool;
                                    if (!(var545 >= 0 && var545 < var547.wid && var59 >= 0 && var59 < var547.hei) || (var545 >= 0 && var545 < var547.wid && var59 >= 0 && var59 < var547.hei ? var547.collisions[var545 + var59 * var547.wid] & 1 != 0 : true) && var547.collisions[var545 + var59 * var547.wid] & 4 == 0) {
                                        if (rtFlag0) {
                                            var var583: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            if (var545 >= 0 && var545 < var583.wid && var59 >= 0 && var59 < var583.hei) {
                                                if (var583.collisions[var545 + var59 * var583.wid] & 8 != 0) {
                                                    if (var583.hasColl(var545, var59 + 1)) {
                                                        var rtIndex = var59 - 1;
                                                        var638 = var545 >= 0 && var545 < var583.wid && rtIndex >= 0 && rtIndex < var583.hei && var583.collisions[var545 + (rtIndex) * var583.wid] & 512 != 0;
                                                    } else {
                                                        var638 = true;
                                                    }
                                                } else {
                                                    var638 = false;
                                                }
                                            } else {
                                                var638 = false;
                                            }
                                        } else {
                                            var638 = false;
                                        }
                                    } else {
                                        var638 = true;
                                    }
                                    var var648: Bool;
                                    if (!var638) {
                                        var var640: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        var var642: Int = cast(rtLimit0, Int);
                                        var var645: Int = var545 + var59 * var640.wid;
                                        if (var645 >= var640.fastSpots.length) {
                                            var648 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            var var651: SpotFlags = var640.fastSpots[var645];
                                            if (var651 != null && (var642 > 31 ? var651.high : var651.low) & 1 << var642 != 0) { var648 = true; } else { var648 = false; }
                                        }
                                    } else {
                                        var648 = true;
                                    }
                                    if (!var648) {
                                        var428 = false;
                                        break;
                                    }
                                    var427 -= var423;
                                    if (var427 < 0) {
                                        var59 += var60;
                                        var427 += var420;
                                    }
                                }
                            }
                            var166 = var428;
                        }
                    } else {
                        var var665: Int = var172;
                        var var666: Int = var178;
                        var var667: Int = var184;
                        var var668: Int = var190;
                        var var71: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(var71(var172, var178) && var71(var184, var190))) {
                            var166 = false;
                        } else {
                            var var672: Int = var190 - var178;
                            var var673: Int = var184 - var172;
                            var var675: Int = (var672 < 0 ? -var672 : var672);
                            var var677: Int = (var673 < 0 ? -var673 : var673);
                            var var678: Bool = var675 > var677;
                            if (var678) {
                                var665 = var178;
                                var666 = var172;
                                var667 = var190;
                                var668 = var184;
                            }
                            if (var667 < var665) {
                                var var679: Int = var665;
                                var665 = var667;
                                var667 = var679;
                                var var680: Int = var666;
                                var666 = var668;
                                var668 = var680;
                            }
                            var var681: Int = var667 - var665;
                            var var682: Int = var668 - var666;
                            var var686T: Int = (var682 < 0 ? -var682 : var682);
                            var var686: Int = Math.floor(var686T);
                            var var690: Int = Math.floor(var681 / 2.0);
                            var var691: Int = var666;
                            var var692: Int = (var666 < var668 ? 1 : -1);
                            var var693: Bool = true;
                            if (var678) {
                                for (var697 in var665...(var667 + 1)) {
                                    if (!var71(var691, var697)) {
                                        var693 = false;
                                        break;
                                    }
                                    var690 -= var686;
                                    if (var690 < 0) {
                                        var691 += var692;
                                        var690 += var681;
                                    }
                                }
                            } else {
                                for (var707 in var665...(var667 + 1)) {
                                    if (!var71(var707, var691)) {
                                        var693 = false;
                                        break;
                                    }
                                    var690 -= var686;
                                    if (var690 < 0) {
                                        var691 += var692;
                                        var690 += var681;
                                    }
                                }
                            }
                            var166 = var693;
                        }
                    }
                }
            } else {
                var166 = false;
            }
            var var741: Bool;
            if (var166) {
                var aTarget3: Entity = this.aTarget;
                var var716: Int = (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                var var725: Float;
                if (super.get_pf() == null) {
                    var725 = 0.0;
                } else {
                    var var22: Float = this.cx + this.xr;
                    var var730: Int;
                    if (var716 == -1) {
                        var730 = super.get_pf().left;
                    } else {
                        var pf: Platform = super.get_pf();
                        var730 = pf.left + pf.wid - 1 + 1;
                    }
                    var var738: Float = var22 - var730;
                    var725 = (var738 < 0.0 ? -var738 : var738);
                }
                var741 = var725 > 1.0;
            } else {
                var741 = false;
            }
            var var754: Bool;
            if (var741 && super.lookAtDelayed(this.aTarget)) {
                var var751: Float = this.cx + this.xr - (this.aTarget.cx + this.aTarget.xr);
                var754 = (var751 < 0.0 ? -var751 : var751) >= cast(this.jumpInf.props.triggerDistance, Float);
            } else {
                var754 = false;
            }
            if (var754 && super.getOldSkill("jump").isReady()) {
                super.getOldSkill("jump").prepare(null);
            } else {
                var var822: Bool;
                if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                    var groundMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var groundX: Int = this.cx;
                    var groundY: Int = this.cy + 1;
                    if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                            var slopeX: Int = this.cx;
                            var slopeY: Int = this.cy;
                            var822 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                        } else {
                            var822 = false;
                        }
                    } else {
                        var822 = true;
                    }
                } else {
                    var822 = false;
                }
                if (var822) {
                    this.move.stop();
                    var var894: Bool;
                    if (!super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
                        var aTarget4: Entity = this.aTarget;
                        if (aTarget4._level != null && (aTarget4._level == null ? null : aTarget4._level.map) != null) {
                            var groundMap: LevelMap = (aTarget4._level == null ? null : aTarget4._level.map);
                            var groundX: Int = aTarget4.cx;
                            var groundY: Int = aTarget4.cy + 1;
                            if (!(groundMap.hasColl(groundX, groundY) && aTarget4.yr >= (aTarget4._level == null ? null : aTarget4._level.map).getGroundYr(aTarget4.cx, aTarget4.cy, aTarget4.xr, aTarget4.yr) && aTarget4.dy == 0.0)) {
                                if (!aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1) {
                                    var slopeMap: LevelMap = (aTarget4._level == null ? null : aTarget4._level.map);
                                    var slopeX: Int = aTarget4.cx;
                                    var slopeY: Int = aTarget4.cy;
                                    var894 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                                } else {
                                    var894 = false;
                                }
                            } else {
                                var894 = true;
                            }
                        } else {
                            var894 = false;
                        }
                    } else {
                        var894 = false;
                    }
                    if (var894 && this.aTarget.get_pf() != super.get_pf()) {
                        this.teleJump.prepare(null);
                    }
                }
            }
        }
    }

    public override function behaviour_platformPatrol(): Void {
        if (!this.cd.fastCheck.exists(-2067791872)) {
            super.behaviour_platformPatrol();
        }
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

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(1226833920) && (super.isUnconscious() || super.moveBlocked())) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
        }
        super.fixedUpdate();
        var var27: Bool;
        if (this.aTarget == null) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        var27 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var27 = false;
                    }
                } else {
                    var27 = true;
                }
            } else {
                var27 = false;
            }
        } else {
            var27 = false;
        }
        if (var27 && this.life > 0 && !this.destroyed && !this.cd.fastCheck.exists(-2059403264)) {
            {
                var stompCd: tool.Cooldown = this.cd;
                var stompTimer = this.cd;
                stompCd._setF(-2067791872, (2.0 + Math.random()) * stompTimer.baseFps, false);
            }
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var get4: tool.Cooldown.CdInst = this.cd.fastCheck.get(-2067791872);
            var var151: Float;
            if (get4 == null) {
                var151 = 0.0;
            } else {
                var151 = get4.frames;
            }
            cd4._setF(-2059403264, (var151 / this.cd.baseFps + (4.0 + Math.random() * 4.0)) * cd5.baseFps, false);
            this.move.stop();
            this.useIdleA = Std.random(2) == 0;
        }
        if (this.stompTcx != -1) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
            var oldSkill: OldSkill = super.getOldSkill("cc");
            var a: tool.atk.AttackData;
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc";
            }
            var atk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            var i: Int = 0;
            var propsMove: Int = Std.int(cast(inf.props.move, Float));
            while (i < propsMove) {
                i++;
                this._level.fx.heavyIceStomp((this.stomp.cx + 0.5) * 24.0, (this.stomp.cy + 1) * 24, 8445153, 11133661);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var var215: tool.Team;
                    var215 = this._team;
                    e = var215.opponentsIterator.reset(var215);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var var48: Bool;
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        var var236: Float;
                        var236 = (this.stomp.cx + 0.5) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        var48 = (var236 < 0.0 ? -var236 : var236) <= 36.0;
                    } else {
                        var48 = false;
                    }
                    if (var48 && e1.cy == this.stomp.cy && !e1.cd.fastCheck.exists(-2057306112)) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        a.addTag(7);
                        tool.atk.AttackUtils.hit(a, e1);
                        var e1Cd: tool.Cooldown = e1.cd;
                        var effectCooldown: tool.Cooldown = e1.cd;
                        e1Cd._setF(-2057306112, cast(inf.props.effectCD, Float) * (1.0 / atk.getCastSpeed()) * effectCooldown.baseFps, false);
                    }
                }
                var stomp2: tool.CPoint;
                stomp2 = this.stomp;
                var cx3: Int;
                cx3 = stomp2.cx;
                var var288: Int;
                var288 = (this.stomp.cx > this.stompTcx ? -1 : 1);
                stomp2.cx = cx3 + var288;
                if (this.stomp.cx == this.stompTcx) {
                    this.stompTcx = -1;
                    break;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Stomper.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Stomper.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.stomp);
        var stompTcx2: Int = this.stompTcx;
        if (stompTcx2 >= 0 && stompTcx2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = stompTcx2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), stompTcx2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.jumpData);
        var var39: Int = (this.useIdleA ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var39;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("stomp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("stompTcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.fieldsNames.push("useIdleA");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Stomper.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.useIdleA = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.stomp = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var var17: Int = __ctx.input.get(__ctx.inPos++);
        if (var17 == 128) {
            var17 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.stompTcx = var17;
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
        this.useIdleA = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_28809(count: __ClosureCtx_14200): Void {
        if ((switch (count) { case __ClosureCtx_14200.Ctx(_, _, __param, _): __param; }).data == null) {
            var var4: Array<Int> = (switch (count) { case __ClosureCtx_14200.Ctx(__param, _, _, _): __param; });
            var4[0] = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.count, Int);
        } else {
            var var11: en.mob.Stomper = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; });
            var var52: Int = (var11.dir * -1 >= 0 ? 1 : -1);
            if (var11.onDirChange != null && var11.dir != var52) {
                var11.onDirChange(var52);
            }
            var11.dir = var52;
        }
        var loop2: AnimManager = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).spr.get_anim().play((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).chargeAnimSpd, Float);
        }
        (switch (count) { case __ClosureCtx_14200.Ctx(_, _, __param, _): __param; }).playChargeSfx(null, null);
        var tcx: Int = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).getStompTcx(cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.distance, Float));
        var var29: LevelMap = ((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level == null ? null : (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level.map);
        var y: Int = var29.getGroundY((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx, (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cy);
        var d: Float = (switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).charge;
        var propsMove: Float = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.move, Float);
        var var92: Int = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx + (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).dir * Std.int(propsMove) - tcx;
        var dist: Int = (var92 < 0 ? -var92 : var92);
        for (dx in 0...dist) {
            var var95: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var95 = (switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; });
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props2 = var95.props;
            var propsMove2: Float;
            propsMove2 = cast(var95.props.move, Float);
            var var98: en.mob.Stomper;
            var98 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; });
            var var99: pr.Level;
            var99 = var98._level;
            var fx2: Fx;
            fx2 = var98._level.fx;
            var var103: Int;
            var103 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx + (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).dir * Std.int(propsMove2);
            var var104: en.mob.Stomper;
            var104 = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; });
            var dir2: Int;
            dir2 = var104.dir;
            fx2.groundAreaAnnounce((var103 + dx * var104.dir + 0.5) * 24.0, (y + 1) * 24, 8445153, dx / (dist - 1), (switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).charge);
        }
    }

    public static function __anon_28811(count: __ClosureCtx_14200, inf: Float): Void {
        (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level.viewport.shakeS(0.2, 0.5, 1.0);
        var stomp2: tool.CPoint = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).stomp;
        var propsMove: Float = cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.move, Float);
        var var32: Int = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx + (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).dir * Std.int(propsMove);
        var var16: LevelMap = ((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level == null ? null : (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; })._level.map);
        var groundY: Int = var16.getGroundY((switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cx, (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).cy);
        stomp2.cx = var32;
        stomp2.cy = groundY;
        (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).stompTcx = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).getStompTcx(cast((switch (count) { case __ClosureCtx_14200.Ctx(_, __param, _, _): __param; }).props.distance, Float));
        var var18: Array<Int> = (switch (count) { case __ClosureCtx_14200.Ctx(__param, _, _, _): __param; });
        var var53: Int = var18[0] - 1;
        var18[0] = var53;
        if (var53 > 0) {
            (switch (count) { case __ClosureCtx_14200.Ctx(_, _, __param, _): __param; }).resetCoolDown();
            var oldSkill: OldSkill = (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).getOldSkill("cc");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "cc";
            }
            var var60: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            (switch (count) { case __ClosureCtx_14200.Ctx(_, _, _, __param): __param; }).queueAttack(var60, false, 1);
        }
    }

}
