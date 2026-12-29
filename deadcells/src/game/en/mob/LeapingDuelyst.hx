// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_13367;
class LeapingDuelyst extends en.Mob {
    public static var __eclids: Array<Int> = [15405, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.LeapingDuelyst);

    public var longJumpHitArea: tool.Area;
    public var curLongJumpPower: Dynamic;
    public var dodge: OldSkill;
    public var dodgeDist: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "LeapingDuelyst", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        super.setAffectResist(23, 0.5);
        super.setAffectResist(46, 0.5);
        super.setAffectResist(133, 0.15);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.LeapingDuelyst {
        var e: en.mob.LeapingDuelyst = new en.mob.LeapingDuelyst(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/leapingDuelyst.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/leapingDuelyst_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jumpAtk", 11, null, () -> this.cd.fastCheck.exists(1226833920));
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 2, null, () -> this.dodge != null && this.dodge.chargeF > 0.0);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.5, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float) + 3.0, 3.0, null, null, null);
        atk.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk.dynOnExecute = function(__lam0: Float): Void {
            var power2: Dynamic = this.getOldSkillInfos("jump1").power;
            this.curLongJumpPower = power2;
            this.spr.get_anim().stopWithStateAnims();
            this._level.fx.jumpFrom((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 16711680);
            var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, cast 1, false);
            fx.a = 0.4;
            var fxT: h2d.Tile = fx.t;
            fxT.dx = -Std.int(0.5 * fxT.width);
            fxT.dy = -Std.int(0.7 * fxT.height);
            fx.animXr = 0.5;
            fx.animYr = 0.7;
            this.get_mvWalk().hJump(this.dir * (cast(inf.props.distance, Float) + 3.0), 1.2, 2.5, false);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1226833920, this.cd.baseFps, false);
            atk.playReleaseSfx(null, null);
        };
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null);
        this.spr.get_anim().play("jumpAtkLoad", null, null).loop(null);
        return;
    };
        this.longJumpHitArea = new tool.Area(24.0, null);
        this.longJumpHitArea.setRelativePos(this, this.longJumpHitArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, false, null);
        atk1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk1.playChargeSfx(null, null);
        if (ui.Console.ME.flags.exists("area")) {
            var var35: Null<Bool> = true;
            if (var35 == null) {
                var35 = false;
            }
            if (cast(var35, Bool)) {
                for (var23 in atk1.areas) {
                    var var28: pr.Game = pr.Game.ME;
                    var curLevel2: pr.Level = var28.curLevel;
                    var28.curLevel.fx.debugArea(var23, 16711680);
                }
            } else {
                if (atk1.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk1.chargeArea, 16711680);
                }
            }
        }
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var var18: Float;
        var var41: Int;
        var var53: Float;
        var var59: Float;
        var var69: Int;
        this.cancelVelocities();
        this.spr.get_anim().play("atk", null, null);
        atk1.playReleaseSfx(null, null);
        var propsBump: Null<Float> = inf1.props.bump;
        var dir2: Int = this.dir;
        if (this.get_pf() == null) {
            var18 = 0.0;
        } else {
            var var38: Float = this.cx + this.xr;
            if (dir2 == -1) {
                var41 = this.get_pf().left;
            } else {
                var pf: Platform = this.get_pf();
                var41 = pf.left + pf.wid - 1 + 1;
            }
            var var49: Float = var38 - var41;
            var18 = (var49 < 0.0 ? -var49 : var49);
        }
        if (var18 <= 1.0) {
            var53 = 0.0;
        } else {
            var dir3: Int = this.dir;
            if (this.get_pf() == null) {
                var59 = 0.0;
            } else {
                var var65: Float = this.cx + this.xr;
                if (dir3 == -1) {
                    var69 = this.get_pf().left;
                } else {
                    var pf2: Platform = this.get_pf();
                    var69 = pf2.left + pf2.wid - 1 + 1;
                }
                var var77: Float = var65 - var69;
                var59 = (var77 < 0.0 ? -var77 : var77);
            }
            var53 = (var59 <= 2.0 ? 0.5 : 1.0);
        }
        var push: Float = cast(propsBump, Float) * var53;
        this.shortCautiousJump(this.dir, cast(inf1.props.distance, Float), null);
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var e: tool.Team.TeamIterator;
        var cdInst: tool.Cooldown.CdInst;
        if (ui.Console.ME.flags.exists("area")) {
            var var8: Null<Bool> = true;
            if (var8 == null) {
                var8 = false;
            }
            if (cast(var8, Bool)) {
                for (var15 in atk1.areas) {
                    var var20: pr.Game = pr.Game.ME;
                    var curLevel2: pr.Level = var20.curLevel;
                    var20.curLevel.fx.debugArea(var15, 16711680);
                }
            } else {
                if (atk1.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk1.chargeArea, 16711680);
                }
            }
        }
        if (this._team == null) {
            e = null;
        } else {
            var var61: tool.Team = this._team;
            e = var61.opponentsIterator.reset(var61);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                var var68: en.mob.LeapingDuelyst = this;
                if (e1.canBeHitBy(var68) && atk1.getTouchingAreaFor(e1) != null) {
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, e1);
                    if (a.isSuccess()) {
                        var var79: Float = cast(inf1.props.bump, Float) * this.dir;
                        e1.bump(var79, 0.0, null);
                    }
                }
            }
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(2103443456, 0.5 * this.cd.baseFps, false);
        this._level.fx.playEnmAnim("fxAtkLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk1.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("jump3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "jump3";
        }
        var var142: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var142, false, null);
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jump3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, false, null);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        atk2.playChargeSfx(null, null);
        if (ui.Console.ME.flags.exists("area")) {
            var var40: Null<Bool> = true;
            if (var40 == null) {
                var40 = false;
            }
            if (cast(var40, Bool)) {
                for (var25 in atk2.areas) {
                    var var30: pr.Game = pr.Game.ME;
                    var curLevel2: pr.Level = var30.curLevel;
                    var30.curLevel.fx.debugArea(var25, 16711680);
                }
            } else {
                if (atk2.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk2.chargeArea, 16711680);
                }
            }
        }
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var var18: Float;
        var var41: Int;
        var var53: Float;
        var var59: Float;
        var var69: Int;
        this.cancelVelocities();
        this.spr.get_anim().play("atk", null, null);
        atk2.playReleaseSfx(null, null);
        var propsBump: Null<Float> = inf2.props.bump;
        var dir2: Int = this.dir;
        if (this.get_pf() == null) {
            var18 = 0.0;
        } else {
            var var38: Float = this.cx + this.xr;
            if (dir2 == -1) {
                var41 = this.get_pf().left;
            } else {
                var pf: Platform = this.get_pf();
                var41 = pf.left + pf.wid - 1 + 1;
            }
            var var49: Float = var38 - var41;
            var18 = (var49 < 0.0 ? -var49 : var49);
        }
        if (var18 <= 1.0) {
            var53 = 0.0;
        } else {
            var dir3: Int = this.dir;
            if (this.get_pf() == null) {
                var59 = 0.0;
            } else {
                var var65: Float = this.cx + this.xr;
                if (dir3 == -1) {
                    var69 = this.get_pf().left;
                } else {
                    var pf2: Platform = this.get_pf();
                    var69 = pf2.left + pf2.wid - 1 + 1;
                }
                var var77: Float = var65 - var69;
                var59 = (var77 < 0.0 ? -var77 : var77);
            }
            var53 = (var59 <= 2.0 ? 0.5 : 1.0);
        }
        var push: Float = cast(propsBump, Float) * var53;
        this.shortCautiousJump(this.dir, cast(inf2.props.distance, Float), null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var e: tool.Team.TeamIterator;
        if (ui.Console.ME.flags.exists("area")) {
            var var8: Null<Bool> = true;
            if (var8 == null) {
                var8 = false;
            }
            if (cast(var8, Bool)) {
                for (var15 in atk2.areas) {
                    var var20: pr.Game = pr.Game.ME;
                    var curLevel2: pr.Level = var20.curLevel;
                    var20.curLevel.fx.debugArea(var15, 16711680);
                }
            } else {
                if (atk2.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk2.chargeArea, 16711680);
                }
            }
        }
        this._level.fx.playEnmAnim("fxAtkLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        if (this._team == null) {
            e = null;
        } else {
            var var77: tool.Team = this._team;
            e = var77.opponentsIterator.reset(var77);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                var var84: en.mob.LeapingDuelyst = this;
                if (e1.canBeHitBy(var84) && atk2.getTouchingAreaFor(e1) != null) {
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e1);
                    if (a.isSuccess()) {
                        var var98: Float = cast(inf2.props.bump, Float) * this.dir;
                        e1.bump(var98, 0.0, null);
                    }
                }
            }
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("dodge");
        this.dodgeDist = cast(inf3.props.distance, Float);
        this.dodge = super.createOldSkill(inf3.id, null);
        this.dodge.setTimers(inf3.charge, inf3.coolDown, null);
        this.dodge.useSoundsFromMob(inf3);
        this.dodge.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.moveBlocked()) {
            var var26: Int = (-cast(this.dodge.data, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var26) {
                this.onDirChange(var26);
            }
            this.dir = var26;
        }
        this.disableRepellingForS(1.0, true);
        this.shortCautiousJump(cast(this.dodge.data, Int), this.dodgeDist, null);
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(2105540608, 2.0 * this.cd.baseFps, false);
        this.leaveGrenade();
        this.dodge.playReleaseSfx(null, null);
    };
    }

    public function leaveGrenade(): Void {
        var bdir: Int = this.dir;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("grenade");
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
        g.init();
        var gSpr: HSprite = g.spr;
        var pivot2: SpritePivot;
                gSpr.set(null, "duelystBomb");
        g.cd._setF(369098752, cast(inf.props.triggerDelay, Float) * g.cd.baseFps, false);
        g.throwFree(this.dir * 0.1, -0.3);
        this._level.lAudio.playEventAt(hxd.Res.load(inf.sfxRelease).toSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var var26: Bool;
        var var25: LevelMap;
        var var151: Bool;
        var var152: Bool;
        var var202: LevelMap;
        var var221: Bool;
        var var29: LevelMap;
        var var288: LevelMap;
        var var48: Bool;
        var var298: Int;
        var var304: LevelMap;
        var var326: Bool;
        var var43: LevelMap;
        var var395: LevelMap;
        var var53: Bool;
        var var409: Int;
        var var414: Bool;
        var var437: LevelMap;
        var var456: Bool;
        var var470: LevelMap;
        var var524: LevelMap;
        var lib3: Bool;
        var var538: Int;
        var var553: LevelMap;
        var var575: Bool;
        var var589: LevelMap;
        var var646: LevelMap;
        var var654: Bool;
        var var661: Int;
        var groupName2: ((Int, Int) -> Bool);
        var var724: Float;
        var var774: Bool;
        var var780: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var787: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var var799: Float;
        var var827: Float;
        var var938: Float;
        var var940: Float;
        this._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, inf.radius * 24.0, 16711680, 2154421);
        if (this._team == null) {
            e = null;
        } else {
            var var112: tool.Team = this._team;
            e = var112.opponentsIterator.reset(var112);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.canBeHitBy(g)) {
        var sightOneWay: Bool = false;
        var sightSpot: Null<Int> = null;
        var lib2: Entity = g;
        var doorBlocked: Bool;
        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
            var doorMap: LevelMap = (g._level == null ? null : g._level.map);
            var doorCx: Int = e1.cx;
            var doorCy: Int = e1.cy;
            doorBlocked = doorMap.hasColl(doorCx, doorCy);
        } else {
            doorBlocked = false;
        }
        if (doorBlocked) {
            var152 = g.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
        } else {
        var var104: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
        var var115: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
        var var124: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
        var var135: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
        if (sightSpot != null) {
            var var136: Int = var104;
            var var31: Int = var115;
            var var32: Int = var124;
            var var33: Int = var135;
            var var138: LevelMap = (lib2._level == null ? null : lib2._level.map);
            var var18: LevelMap;
            var var39: Bool;
            if (!(var104 >= 0 && var104 < var138.wid && var115 >= 0 && var115 < var138.hei) || var138.hasColl(var104, var115) && var138.collisions[var104 + var115 * var138.wid] & 4 == 0) {
                if (sightOneWay) {
                    var18 = (lib2._level == null ? null : lib2._level.map);
                    var39 = var104 >= 0 && var104 < var18.wid && var115 >= 0 && var115 < var18.hei && (var18.collisions[var104 + var115 * var18.wid] & 8 != 0 && (!(var18.hasColl(var104, var115 + 1)) || ({ var rtIndex = var115 - 1; var104 >= 0 && var104 < var18.wid && rtIndex >= 0 && rtIndex < var18.hei && var18.collisions[var104 + (rtIndex) * var18.wid] & 512 != 0; })));
                } else {
                    var39 = false;
                }
            } else {
                var39 = true;
            }
            var var42: Bool;
            if (!var39) {
                var var224: LevelMap = (lib2._level == null ? null : lib2._level.map);
                var var226: Int;
                var226 = cast(sightSpot, Int);
                var var229: Int;
                var229 = var104 + var115 * var224.wid;
                if (var229 >= var224.fastSpots.length) {
                    var42 = false;
                } else {
                    var var43: SpotFlags;
                    var43 = var224.fastSpots[var229];
                    if (var43 != null && (var226 > 31 ? var43.high : var43.low) & 1 << var226 != 0) { var42 = true; } else { var42 = false; }
                }
            } else {
                var42 = true;
            }
            var var350: Bool;
            if (var42) {
                var var240: LevelMap = (lib2._level == null ? null : lib2._level.map);
                var var37: LevelMap;
                var var45: Bool;
                if (!(var124 >= 0 && var124 < var240.wid && var135 >= 0 && var135 < var240.hei) || var240.hasColl(var124, var135) && var240.collisions[var124 + var135 * var240.wid] & 4 == 0) {
                    if (sightOneWay) {
                        var37 = (lib2._level == null ? null : lib2._level.map);
                        var45 = var124 >= 0 && var124 < var37.wid && var135 >= 0 && var135 < var37.hei && (var37.collisions[var124 + var135 * var37.wid] & 8 != 0 && (!(var37.hasColl(var124, var135 + 1)) || ({ var rtIndex = var135 - 1; var124 >= 0 && var124 < var37.wid && rtIndex >= 0 && rtIndex < var37.hei && var37.collisions[var124 + (rtIndex) * var37.wid] & 512 != 0; })));
                    } else {
                        var45 = false;
                    }
                } else {
                    var45 = true;
                }
                var var46: Bool;
                if (!var45) {
                    var var331: LevelMap = (lib2._level == null ? null : lib2._level.map);
                    var var333: Int;
                    var333 = cast(sightSpot, Int);
                    var var336: Int;
                    var336 = var124 + var135 * var331.wid;
                    if (var336 >= var331.fastSpots.length) {
                        var46 = false;
                    } else {
                        var var341: SpotFlags;
                        var341 = var331.fastSpots[var336];
                        if (var341 != null && (var333 > 31 ? var341.high : var341.low) & 1 << var333 != 0) { var46 = true; } else { var46 = false; }
                    }
                } else {
                    var46 = true;
                }
                var350 = !var46;
            } else {
                var350 = true;
            }
            if (var350) {
                var152 = false;
            } else {
            var var353: Int = var135 - var115;
            var var354: Int = var124 - var104;
            var var356: Int = (var353 < 0 ? -var353 : var353);
            var var358: Int = (var354 < 0 ? -var354 : var354);
            var var359: Bool = var356 > var358;
            if (var359) {
                var136 = var115;
                var31 = var104;
                var32 = var135;
                var33 = var124;
            }
            if (var32 < var136) {
                var var360: Int;
                var360 = var136;
                var136 = var32;
                var32 = var360;
                var var361: Int;
                var361 = var31;
                var31 = var33;
                var33 = var361;
            }
            var var362: Int = var32 - var136;
            var var363: Int = var33 - var31;
            var var365: Int = Math.floor(((var363 < 0 ? -var363 : var363) : Int));
            var var369: Int = Math.floor(var362 / 2.0);
            var var50: Int = var31;
            var var51: Int = (var31 < var33 ? 1 : -1);
            var var370: Bool = true;
            if (var359) {
                for (var371 in var136...var32 + 1) {
                    var var373: LevelMap = (lib2._level == null ? null : lib2._level.map);
                    var var406: LevelMap;
                    var var59: Bool;
                    if (!(var50 >= 0 && var50 < var373.wid && var371 >= 0 && var371 < var373.hei) || (var50 >= 0 && var50 < var373.wid && var371 >= 0 && var371 < var373.hei ? var373.collisions[var50 + var371 * var373.wid] & 1 != 0 : true) && var373.collisions[var50 + var371 * var373.wid] & 4 == 0) {
                        if (sightOneWay) {
                            var406 = (lib2._level == null ? null : lib2._level.map);
                            var59 = var50 >= 0 && var50 < var406.wid && var371 >= 0 && var371 < var406.hei && (var406.collisions[var50 + var371 * var406.wid] & 8 != 0 && (!(var406.hasColl(var50, var371 + 1)) || ({ var rtIndex = var371 - 1; var50 >= 0 && var50 < var406.wid && rtIndex >= 0 && rtIndex < var406.hei && var406.collisions[var50 + (rtIndex) * var406.wid] & 512 != 0; })));
                        } else {
                            var59 = false;
                        }
                    } else {
                        var59 = true;
                    }
                    var var61: Bool;
                    if (!var59) {
                        var var460: LevelMap = (lib2._level == null ? null : lib2._level.map);
                        var var462: Int;
                        var462 = cast(sightSpot, Int);
                        var wid4: Int;
                        var var465: Int;
                        var465 = var50 + var371 * var460.wid;
                        if (var465 >= var460.fastSpots.length) {
                            var61 = false;
                        } else {
                            var var470: SpotFlags;
                            var470 = var460.fastSpots[var465];
                            if (var470 != null && (var462 > 31 ? var470.high : var470.low) & 1 << var462 != 0) { var61 = true; } else { var61 = false; }
                        }
                    } else {
                        var61 = true;
                    }
                    if (!var61) {
                        var370 = false;
                        break;
                    }
                    var var480: Int;
                    var480 = var369 - var365;
                    var369 = var480;
                    if (var480 < 0) {
                        var50 += var51;
                        var369 += var362;
                    }
                }
            } else {
                for (var487 in var136...var32 + 1) {
                    var var489: LevelMap = (lib2._level == null ? null : lib2._level.map);
                    var var525: LevelMap;
                    var var580: Bool;
                    if (!(var487 >= 0 && var487 < var489.wid && var50 >= 0 && var50 < var489.hei) || (var487 >= 0 && var487 < var489.wid && var50 >= 0 && var50 < var489.hei ? var489.collisions[var487 + var50 * var489.wid] & 1 != 0 : true) && var489.collisions[var487 + var50 * var489.wid] & 4 == 0) {
                        if (sightOneWay) {
                            var525 = (lib2._level == null ? null : lib2._level.map);
                            var580 = var487 >= 0 && var487 < var525.wid && var50 >= 0 && var50 < var525.hei && (var525.collisions[var487 + var50 * var525.wid] & 8 != 0 && (!(var525.hasColl(var487, var50 + 1)) || ({ var rtIndex = var50 - 1; var487 >= 0 && var487 < var525.wid && rtIndex >= 0 && rtIndex < var525.hei && var525.collisions[var487 + (rtIndex) * var525.wid] & 512 != 0; })));
                        } else {
                            var580 = false;
                        }
                    } else {
                        var580 = true;
                    }
                    var var590: Bool;
                    if (!var580) {
                        var var582: LevelMap = (lib2._level == null ? null : lib2._level.map);
                        var var584: Int;
                        var584 = cast(sightSpot, Int);
                        var wid7: Int;
                        var var587: Int;
                        var587 = var487 + var50 * var582.wid;
                        if (var587 >= var582.fastSpots.length) {
                            var590 = false;
                        } else {
                            var var593: SpotFlags;
                            var593 = var582.fastSpots[var587];
                            if (var593 != null && (var584 > 31 ? var593.high : var593.low) & 1 << var584 != 0) { var590 = true; } else { var590 = false; }
                        }
                    } else {
                        var590 = true;
                    }
                    if (!var590) {
                        var370 = false;
                        break;
                    }
                    var var603: Int;
                    var603 = var369 - var365;
                    var369 = var603;
                    if (var603 < 0) {
                        var50 += var51;
                        var369 += var362;
                    }
                }
            }
            var152 = var370;
            }
        } else {
        var var607: Int = var104;
        var var608: Int = var115;
        var var609: Int = var124;
        var var610: Int = var135;
        var var62: ((Int, Int) -> Bool) = (sightOneWay ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
        if (!(var62(var104, var115) && var62(var124, var135))) {
            var152 = false;
        } else {
        var var614: Int = var135 - var115;
        var var615: Int = var124 - var104;
        var var617: Int = (var614 < 0 ? -var614 : var614);
        var var619: Int = (var615 < 0 ? -var615 : var615);
        var var620: Bool = var617 > var619;
        if (var620) {
            var607 = var115;
            var608 = var104;
            var609 = var135;
            var610 = var124;
        }
        if (var609 < var607) {
            var var621: Int = var607;
            var607 = var609;
            var609 = var621;
            var var622: Int = var608;
            var608 = var610;
            var610 = var622;
        }
        var var623: Int = var609 - var607;
        var var624: Int = var610 - var608;
        var var628: Int = Math.floor(((var624 < 0 ? -var624 : var624) : Int));
        var var632: Int = Math.floor(var623 / 2.0);
        var var633: Int = var608;
        var var634: Int = (var608 < var610 ? 1 : -1);
        var var635: Bool = true;
        if (var620) {
            for (var639 in var607...var609 + 1) {
                if (!var62(var633, var639)) {
                    var635 = false;
                    break;
                }
                var var642: Int;
                var642 = var632 - var628;
                var632 = var642;
                if (var642 < 0) {
                    var633 += var634;
                    var632 += var623;
                }
            }
        } else {
            for (var649 in var607...var609 + 1) {
                if (!var62(var649, var633)) {
                    var635 = false;
                    break;
                }
                var var652: Int;
                var652 = var632 - var628;
                var632 = var652;
                if (var652 < 0) {
                    var633 += var634;
                    var632 += var623;
                }
            }
        }
        var152 = var635;
        }
        }
        }
            } else {
                var152 = false;
            }
            if (var152) {
                if (e1 == null) {
                    var724 = 99999.0;
                } else {
                    var var725: en.gr.EnemyGrenade = g;
                    var cx5: Float = var725.cx;
                    var var728: en.gr.EnemyGrenade = g;
                    var var732: Float = (cx5 + var728.xr) * 24.0;
                    var var733: en.gr.EnemyGrenade = g;
                    var cy5: Float = var733.cy;
                    var var736: en.gr.EnemyGrenade = g;
                    var var740: Float = (cy5 + var736.yr) * 24.0;
                    var var741: en.gr.EnemyGrenade = g;
                    var var745: Float = var740 - var741.hei * 0.5;
                    var e1Cx7: Float = e1.cx;
                    var var751: Float = (e1Cx7 + e1.xr) * 24.0;
                    var e1Cy7: Float = e1.cy;
                    var var757: Float = (e1Cy7 + e1.yr) * 24.0;
                    var var759: Float = e1.hei * 0.5;
                    var724 = Math.sqrt((var732 - var751) * (var732 - var751) + (var745 - (var757 - var759)) * (var745 - (var757 - var759)));
                }
                var e1Radius: Float = e1.radius;
                var var769: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                var774 = var724 <= e1Radius + var769.radius * 24.0;
            } else {
                var774 = false;
            }
            if (var774) {
                var var775: en.mob.LeapingDuelyst = this;
                var var776: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = inf;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(var775, var776.power, null);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    var780 = inf;
                    props2 = var780.props;
                    e1.bump(cast(var780.props.bump, Float) * bdir, -0.2, null);
                    var787 = inf;
                    props3 = var787.props;
                    e1.setAffectS(8, cast(var787.props.duration, Float));
                }
            }
        }
        var radius3: Float = inf.radius;
        var power4: Dynamic = inf.power;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (power4 == null) {
            var799 = 0.0;
        } else {
            switch (Type.typeof(power4)) {
                case TInt, TFloat:
                    var799 = cast(power4, Float);
                case TBool:
                    var799 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var arr: Array<Float> = power4;
                    var rng: libs.Rand = rangeRng;
                    var det: Bool = rangeDeterministic;
                    if (arr.length == 1) {
                        if (det || Cdb.NO_RANDOM) {
                            var799 = arr[0];
                        } else {
                            var first: Float = arr[0];
                            var spread: Float;
                            if (rng == null) {
                                spread = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var nextSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                                rng.seed = nextSeed;
                                spread = 0.9 + ((Std.int(nextSeed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var rolled: Float = first * spread;
                            var799 = (Type.typeof(arr[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                        }
                    } else if (det) {
                        var799 = (arr[0] + arr[1]) * 0.5;
                    } else if (rng == null) {
                        var low: Float = arr[0];
                        var high: Float = arr[1];
                        var799 = low + Math.random() * (high - low);
                    } else {
                        var base: Float = arr[0];
                        var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                        rng.seed = rolledSeed;
                        var799 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (arr[1] - base);
                    }
                case TClass(String):
                    var799 = cast(Std.parseInt("0x" + (power4 == null ? null : Std.string(power4)).substr(1, 999)), Int);
                default:
                    var799 = 0.0;
            }
        }
        if (!(0.0 >= var799) && g._level != null) {
            for (var19 in g._level.listCurrentQuadElements) {
                if (var19 == null) {
                    var938 = 99999.0;
                } else {
                    if (var19 == null) {
                        var940 = 99999.0;
                    } else {
                        var var942: en.gr.EnemyGrenade = g;
                        var cx7: Float = var942.cx;
                        var var945: en.gr.EnemyGrenade = g;
                        var var947: Float = cx7 + var945.xr;
                        var cx9: Float = var19.cx;
                        var var952: Float = var947 - (cx9 + var19.xr);
                        var var953: en.gr.EnemyGrenade = g;
                        var cy7: Float = var953.cy;
                        var var956: en.gr.EnemyGrenade = g;
                        var var958: Float = cy7 + var956.yr;
                        var var959: en.gr.EnemyGrenade = g;
                        var var961: Float = var958 - 0.020833333333333332 * var959.hei;
                        var cy9: Float = var19.cy;
                        var var965: Float = cy9 + var19.yr;
                        var var967: Float = var965 - 0.020833333333333332 * var19.hei;
                        var940 = var952 * var952 + (var961 - var967) * (var961 - var967);
                    }
                    var938 = Math.sqrt(var940);
                }
                if (var938 < radius3) {
                    var intensityFromDist: Float = g.getIntensityFromDist(var19, radius3);
                    var var975: Float = var799 * intensityFromDist;
                    if (var799 * intensityFromDist <= 0.0) {
                        continue;
                    }
                    var var977: Bool = true;
                    if (g.parent != null) {
                        var var980: en.gr.EnemyGrenade = g;
                        var977 = Std.is(var980.parent, en.Hero);
                    }
                    if (var977) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var975, null, var19);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, var975, null, var19);
                    }
                }
            }
        }
        return;
    };
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            this.spr.get_anim().play("land", null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            super.cancelVelocities();
        }
        if (this.cd.fastCheck.exists(2107637760)) {
            var oldSkill: OldSkill = super.getOldSkill("jump2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "jump2";
            }
            super.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(2107637760);
        }
        if (this.cd.fastCheck.exists(2105540608)) {
            var cd4: tool.Cooldown = this.cd;
            cd4._unsetK(2105540608);
            var d: Float = super.getOldSkillInfos("dodge").lockAiAfter;
            var cd5: tool.Cooldown = this.cd;
            cd5._setF(65011712, d * this.cd.baseFps, false);
            super.lockAiS(d);
        }
    }

    public override function behaviourAi(): Void {
        var var40: Float;
        var var46: Int;
        var var18: Bool;
        var var58: Float;
        var var60: Float;
        var var22: Bool;
        var var126: Float;
        var var134: Int;
        var var24: Bool;
        var var163: Float;
        var var170: Int;
        var var25: Bool;
        var var185: Float;
        var var187: Float;
        var var26: Bool;
        super.behaviourAi();
        var unavailableSkill: tool.skill.OldMobSkill = null;
        var var3: Bool = (this.queuedOldSkill == null ? false : unavailableSkill == null || this.queuedOldSkill.a == unavailableSkill);
        if (!var3) {
            if (this.aTarget != null && this.dodge.isReady()) {
                var aTarget2: Entity = this.aTarget;
                var var8: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                if (super.get_pf() == null) {
                    var40 = 0.0;
                } else {
                    var var43: Float = this.cx + this.xr;
                    if (-var8 == -1) {
                        var46 = super.get_pf().left;
                    } else {
                        var pf: Platform = super.get_pf();
                        var46 = pf.left + pf.wid - 1 + 1;
                    }
                    var var53: Float = var43 - var46;
                    var40 = (var53 < 0.0 ? -var53 : var53);
                }
                var18 = var40 >= 3.0;
            } else {
                var18 = false;
            }
            if (var18) {
                var aTarget3: Entity = this.aTarget;
                if (aTarget3 == null) {
                    var58 = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        var60 = 99999.0;
                    } else {
                        var var69: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var roundtripScale:Float = 0.020833333333333332;
                        var var82: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                        var60 = var69 * var69 + var82 * var82;
                    }
                    var58 = Math.sqrt(var60);
                }
                var22 = var58 <= this.dodgeDist * 0.4;
            } else {
                var22 = false;
            }
            if (var22) {
                var aTarget4: Entity = this.aTarget;
                var dodge2: OldSkill = this.dodge;
                dodge2.prepare(-(aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)));
            }
            if (this.aTarget != null && this.dodge.isReady()) {
                var aTarget5: Entity = this.aTarget;
                var var111: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                if (super.get_pf() == null) {
                    var126 = 0.0;
                } else {
                    var var130: Float = this.cx + this.xr;
                    if (-var111 == -1) {
                        var134 = super.get_pf().left;
                    } else {
                        var pf2: Platform = super.get_pf();
                        var134 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var var143: Float = var130 - var134;
                    var126 = (var143 < 0.0 ? -var143 : var143);
                }
                var24 = var126 <= 3.0;
            } else {
                var24 = false;
            }
            if (var24) {
                var aTarget6: Entity = this.aTarget;
                var var148: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                if (super.get_pf() == null) {
                    var163 = 0.0;
                } else {
                    var var167: Float = this.cx + this.xr;
                    if (var148 == -1) {
                        var170 = super.get_pf().left;
                    } else {
                        var pf3: Platform = super.get_pf();
                        var170 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var var179: Float = var167 - var170;
                    var163 = (var179 < 0.0 ? -var179 : var179);
                }
                var25 = var163 >= this.dodgeDist;
            } else {
                var25 = false;
            }
            if (var25) {
                var aTarget7: Entity = this.aTarget;
                if (aTarget7 == null) {
                    var185 = 99999.0;
                } else {
                    if (aTarget7 == null) {
                        var187 = 99999.0;
                    } else {
                        var var197: Float = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var roundtripScale:Float = 0.020833333333333332;
                        var var212: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget7.cy + aTarget7.yr - roundtripScale * aTarget7.hei);
                        var187 = var197 * var197 + var212 * var212;
                    }
                    var185 = Math.sqrt(var187);
                }
                var26 = var185 <= this.dodgeDist * 0.4;
            } else {
                var26 = false;
            }
            if (var26) {
                var aTarget8: Entity = this.aTarget;
                var dodge3: OldSkill = this.dodge;
                dodge3.prepare(((aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1)) : Int));
            }
        }
    }


    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(2105540608) && !this.cd._hasSetF(2109734912, 0.06 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 7131810);
        }
        if (this.cd.fastCheck.exists(1226833920) && !this.cd._hasSetF(2111832064, 0.06 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16711680);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1226833920)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2107637760, 0.15 * this.cd.baseFps, false);
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var var16: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = var16.getGroundY(this.cx, this.cy);
            lastStablePt2.cx = cx2;
            lastStablePt2.cy = groundY;
            this._level.fx.tailLine(this, 16711680, 0.7, 3.0, null);
            if (super.isUnconscious() || super.moveBlocked()) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._unsetK(1226833920);
            }
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var93: tool.Team;
                var93 = this._team;
                e = var93.opponentsIterator.reset(var93);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var103: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    var longJumpHitArea2: tool.Area;
                    longJumpHitArea2 = this.longJumpHitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (longJumpHitArea2.isCircle) {
                                var var106: Float;
                                if (longJumpHitArea2.relativeTo == null) {
                                    var106 = longJumpHitArea2.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = longJumpHitArea2.relativeTo;
                                    var106 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                var var33: Bool;
                                if (var106 >= (e1.cx + e1.xr) * 24.0 - e1.radius - longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var135: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var135 = longJumpHitArea2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = longJumpHitArea2.relativeTo;
                                        var135 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                    }
                                    var33 = var135 < (e1.cx + e1.xr) * 24.0 + e1.radius + longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var33 = false;
                                }
                                var var36: Bool;
                                if (var33) {
                                    var var166: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var166 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = longJumpHitArea2.relativeTo;
                                            var166 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = longJumpHitArea2.relativeTo;
                                            var166 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var36 = var166 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var36 = false;
                                }
                                if (var36) {
                                    var var225: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var225 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = longJumpHitArea2.relativeTo;
                                            var225 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = longJumpHitArea2.relativeTo;
                                            var225 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var103 = var225 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var103 = false;
                                }
                            } else {
                                var var287: Float;
                                if (longJumpHitArea2.relativeTo == null) {
                                    var287 = longJumpHitArea2.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = longJumpHitArea2.relativeTo;
                                    var287 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                var var338: Bool;
                                if (var287 >= (e1.cx + e1.xr) * 24.0 - e1.radius - longJumpHitArea2.widPx * 0.5) {
                                    var var313: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var313 = longJumpHitArea2.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = longJumpHitArea2.relativeTo;
                                        var313 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                    }
                                    var338 = var313 < (e1.cx + e1.xr) * 24.0 + e1.radius + longJumpHitArea2.widPx * 0.5;
                                } else {
                                    var338 = false;
                                }
                                var var393: Bool;
                                if (var338) {
                                    var var340: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var340 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = longJumpHitArea2.relativeTo;
                                            var340 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = longJumpHitArea2.relativeTo;
                                            var340 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var393 = var340 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - longJumpHitArea2.heiPx * 0.5;
                                } else {
                                    var393 = false;
                                }
                                if (var393) {
                                    var var395: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var395 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = longJumpHitArea2.relativeTo;
                                            var395 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = longJumpHitArea2.relativeTo;
                                            var395 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var103 = var395 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + longJumpHitArea2.heiPx * 0.5;
                                } else {
                                    var103 = false;
                                }
                            }
                        } else {
                            if (longJumpHitArea2.isCircle) {
                                var var453: Float;
                                if (longJumpHitArea2.relativeTo == null) {
                                    var453 = longJumpHitArea2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = longJumpHitArea2.relativeTo;
                                    var453 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                var var469: Float;
                                if (longJumpHitArea2.relativeTo == null) {
                                    var469 = longJumpHitArea2.y;
                                } else {
                                    if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = longJumpHitArea2.relativeTo;
                                        var469 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = longJumpHitArea2.relativeTo;
                                        var469 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + longJumpHitArea2.y;
                                    }
                                }
                                var var511: Float;
                                var511 = (e1.cx + e1.xr) * 24.0;
                                var var521: Float;
                                var521 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var103 = (var453 - var511) * (var453 - var511) + (var469 - var521) * (var469 - var521) <= (longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (longJumpHitArea2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var549: Float;
                                if (longJumpHitArea2.relativeTo == null) {
                                    var549 = longJumpHitArea2.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = longJumpHitArea2.relativeTo;
                                    var549 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                }
                                var var607: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= var549 - longJumpHitArea2.widPx * 0.5 - e1.radius * 0.75) {
                                    var var579: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var579 = longJumpHitArea2.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = longJumpHitArea2.relativeTo;
                                        var579 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + longJumpHitArea2.x * longJumpHitArea2.relativeTo.dir;
                                    }
                                    var607 = (e1.cx + e1.xr) * 24.0 < var579 + longJumpHitArea2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var607 = false;
                                }
                                var var665: Bool;
                                if (var607) {
                                    var var610: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var610 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = longJumpHitArea2.relativeTo;
                                            var610 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = longJumpHitArea2.relativeTo;
                                            var610 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var665 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var610 - longJumpHitArea2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var665 = false;
                                }
                                if (var665) {
                                    var var668: Float;
                                    if (longJumpHitArea2.relativeTo == null) {
                                        var668 = longJumpHitArea2.y;
                                    } else {
                                        if (longJumpHitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = longJumpHitArea2.relativeTo;
                                            var668 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - longJumpHitArea2.relativeTo.hei * 0.5 + longJumpHitArea2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = longJumpHitArea2.relativeTo;
                                            var668 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + longJumpHitArea2.y;
                                        }
                                    }
                                    var103 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var668 + longJumpHitArea2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var103 = false;
                                }
                            }
                        }
                    } else {
                        var103 = false;
                    }
                } else {
                    var103 = false;
                }
                var var759: Bool;
                if (var103) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var var731: Int;
                    var731 = 1728053248 | (e1.__uid & 2097151);
                    var cdBaseFps: Float;
                    cdBaseFps = this.cd.baseFps;
                    var var736: Bool;
                    if (cd4.fastCheck.exists(var731)) {
                        var736 = true;
                    } else {
                        cd4._setF(var731, cdBaseFps, false);
                        var736 = false;
                    }
                    var759 = !var736;
                } else {
                    var759 = false;
                }
                if (var759 && !super.moveBlocked()) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, this.curLongJumpPower, null, e1);
                    if (a.isSuccess()) {
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        cd5._unsetK(1226833920);
                        var var779: Float;
                        var779 = this.dir * cast(super.getOldSkillInfos("jump1").props.bump, Float);
                        e1.bump(var779, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            var cd6: tool.Cooldown;
                            cd6 = this.cd;
                            cd6._unsetK(1226833920);
                            super.get_mvWalk().cancelJump();
                            e1.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
            if (!this.cd.fastCheck.exists(1226833920)) {
                this._level.fx.playEnmAnim("fxJumpAtkLandLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, null);
                this.spr.get_anim().play("jumpAtkLand", null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.LeapingDuelyst.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.LeapingDuelyst.__clid;
    }

    public static function __anon_28206(inf: __ClosureCtx_13367, atk: Float): Void {
        var power2: Dynamic = (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).getOldSkillInfos("jump1").power;
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).curLongJumpPower = power2;
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; })._level.fx.jumpFrom(((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).yr) * 24.0, (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).dir, 16711680);
        var fx: HParticle = (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; })._level.fx.playAnimOld("fxAirDash", ((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).yr) * 24.0, 1, 0.5, cast 1, false);
        fx.a = 0.4;
        var fxT: h2d.Tile = fx.t;
        fxT.dx = -Std.int(0.5 * fxT.width);
        fxT.dy = -Std.int(0.7 * fxT.height);
        fx.animXr = 0.5;
        fx.animYr = 0.7;
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).get_mvWalk().hJump((switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).dir * (cast((switch (inf) { case __ClosureCtx_13367.Ctx(__param, _, _): __param; }).props.distance, Float) + 3.0), 1.2, 2.5, false);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cd;
        cd2._setF(1226833920, (switch (inf) { case __ClosureCtx_13367.Ctx(_, _, __param): __param; }).cd.baseFps, false);
        (switch (inf) { case __ClosureCtx_13367.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
    }
}
