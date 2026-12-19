// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_12165;
class AnchorGuy extends en.Mob {
    public static var __eclids: Array<Int> = [20797, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.AnchorGuy);

    public var anchorTargetCX: Int;
    public var anchorTargetCY: Int;
    public var hasAnchorTarget: Bool;
    public var chain: tool.Chain;
    public var tenseChainLength: Float;
    public var runFactor: Float;
    public var anchorBullet: en.bu.Anchor;
    public var anchorAmmo: en.bu.AnchorAmmo;
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var oneWayToDestroyCandidates: Array<en.inter.BreakableOneWay>;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.anchorAmmo = null;
        this.anchorBullet = null;
        this.runFactor = 1.0;
        this.tenseChainLength = Math.POSITIVE_INFINITY;
        this.anchorTargetCY = 0;
        this.anchorTargetCX = 0;
        super(lvl, x, y, "AnchorGuy", dmgTier, lifeTier);
        if (Main.GAME_VERSION < 2) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.hei = 44.400000000000006;
        this.radius = 18.240000000000002;
        this.hasAnchorTarget = false;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.AnchorGuy {
        var e: en.mob.AnchorGuy = new en.mob.AnchorGuy(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_anchorPointX(): Float {
        if (this.anchorBullet != null) {
            var anchorBullet2: en.bu.Anchor = this.anchorBullet;
            return (anchorBullet2.cx + anchorBullet2.xr) * 24.0;
        }
        if (this.anchorAmmo != null) {
            var anchorAmmo2: en.bu.AnchorAmmo = this.anchorAmmo;
            return (anchorAmmo2.cx + anchorAmmo2.xr) * 24.0;
        }
        return super.get_headX();
    }

    public function get_anchorPointY(): Float {
        if (this.anchorBullet != null) {
            var anchorBullet2: en.bu.Anchor = this.anchorBullet;
            return (anchorBullet2.cy + anchorBullet2.yr) * 24.0 - anchorBullet2.hei * 0.5;
        }
        if (this.anchorAmmo != null) {
            var anchorAmmo2: en.bu.AnchorAmmo = this.anchorAmmo;
            return (anchorAmmo2.cy + anchorAmmo2.yr) * 24.0 - anchorAmmo2.hei * 0.5;
        }
        return super.get_headY() + 10.0;
    }

    public override function init(): Void {
        super.init();
        this.oneWayToDestroyCandidates = ([] : Array<en.inter.BreakableOneWay>);
        this.chain = new tool.Chain(null, null, (null : Null<h3d.mat.Texture>));
        this.chain.canCollide = true;
        var chain2: tool.Chain = this.chain;
        var var13: pr.Level = this._level;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        chain2.init(var13, this._infos.props.chainSegmentCount, this, null);
        this.chain.getEndX = () -> this.get_anchorPointX();
        this.chain.getEndY = () -> this.get_anchorPointY();
        this.chain.getStartX = () -> this.get_headX();
        this.chain.getStartY = () -> this.get_headY() + 10.0;
        this.chain.offsetY = -this.hei * 0.5;
        this.tenseChainLength = this.chain.getNbSegments() * this.chain.segmentLength * 0.9;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.runFactor = cast(this._infos.props.runFactor, Float);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.chain != null) {
            this.chain.dispose();
        }
        this.chain = null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/AnchorBoy.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/AnchorBoy0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jump", 11, null, function(): Bool {
        if (this.isFalling()) {
            return !this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        if (this.isFalling()) {
            return this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stunAnchor", 8, null, function(): Bool {
        if (this.isStun()) {
            return this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stunNoAnchor", 8, null, function(): Bool {
        if (this.isStun()) {
            return !this.isAnchorMode();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 5, null, function(): Bool {
        if (!this.isAnchorMode()) {
            return this.isWalking();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> this.isAnchorMode());
        this.spr.get_anim().registerStateAnim("idleNoAnchor", 0, null, () -> !this.isAnchorMode());
        var anim: AnimManager = this.spr.get_anim();
        var var109_src = ["land"];
        var var28: Array<String> = ["idle"];
        for (var109 in var109_src) {
            for (var112 in var28) {
                anim.registerTransition(var109, var112, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public function isStun(): Bool {
        if (this.affects[8].length > 0 && super.getHighestAffectDurationS(8) > 0.15 || this.cd.fastCheck.exists(555745280)) {
            return true;
        }
        var var23: Bool;
        if (this._level != null) {
            var var12: LevelMap;
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            if (var12 != null) {
                var var34: LevelMap;
                if (this._level == null) {
                    var34 = null;
                } else {
                    var34 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var38: Int;
                var38 = this.cy + 1;
                var var63: LevelMap;
                var var65: Int;
                var var66: Int;
                if (var34.hasColl(cx2, var38)) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var15: LevelMap;
                    if (this._level == null) {
                        var15 = null;
                    } else {
                        var15 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var15.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var23 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var63 = null;
                            } else {
                                var63 = this._level.map;
                            }
                            var65 = this.cx;
                            var66 = this.cy;
                            var23 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var63 = null;
                        } else {
                            var63 = this._level.map;
                        }
                        var65 = this.cx;
                        var66 = this.cy;
                        var23 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                    } else {
                        var23 = false;
                    }
                }
            } else {
                var23 = false;
            }
        } else {
            var23 = false;
        }
        if (var23) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }

    public function isFalling(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var2: LevelMap = (this._level == null ? null : this._level.map);
            if (var2 != null) {
                var var30: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var32: Int;
                var32 = this.cy + 1;
                var var55: LevelMap;
                var var57: Int;
                var var58: Int;
                if (cx2 < 0 || cx2 >= var30.wid || var32 < 0 || var32 >= var30.hei || var30.collisions[cx2 + var32 * var30.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var8: LevelMap = (this._level == null ? null : this._level.map);
                    var groundYr: Float;
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var55 = null;
                            } else {
                                var55 = this._level.map;
                            }
                            var57 = this.cx;
                            var58 = this.cy;
                            var18 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var55 = null;
                        } else {
                            var55 = this._level.map;
                        }
                        var57 = this.cx;
                        var58 = this.cy;
                        var18 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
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
        if (!var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return true;
        }
        var var80: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var80 = 0.0;
            } else {
                var80 = get2.frames;
            }
        } else {
            return false;
        }
        return var80 / this.cd.baseFps >= 0.1;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("anchorThrow");
        var a: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        a.addFrontRect(inf.radius, cast(inf.props.height, Float), inf.props.triggerDistance, null, null);
        a.addAboveRect(2.0 * inf.radius + cast(inf.props.triggerDistance, Float) / 2.0, cast(inf.props.height, Float) / 2.0, -cast(inf.props.triggerDistance, Float) / 2.0, null);
        a.canUse = this.isAnchorMode;
        a.dynOnChargeStart = () -> {
        this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        a.playChargeSfx(null, null);
        this.anchorTargetCX = this.aTarget.cx;
        this.anchorTargetCY = this.aTarget.cy;
        return;
    };
        a.dynOnCharging = (this_) -> {
        var propsDelay: Float = cast(inf.props.delay, Float);
        if (propsDelay < this_ && !this.hasAnchorTarget) {
            this.anchorTargetCX = this.aTarget.cx;
            this.anchorTargetCY = this.aTarget.cy;
            this.hasAnchorTarget = true;
        }
        this._level.fx.chargeCaster(this, this_, 16711680);
        return;
    };
        a.dynOnChargeComplete = function(): Void { __anon_27311(__ClosureCtx_12165.Ctx(inf, this)); };
        a.dynOnAttackAnim = () -> {
        this.spr.get_anim().play(inf.execAnim, null, null);
        a.playReleaseSfx(null, null);
        return;
    };
        a.dynOnTouchEntity = (e) -> {};
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 20797) : Array<en.mob.AnchorGuy>)) {
            var1.push(var8);
        }
        return var1;
    };
        this.teleJump.chooseDestination = this.getAnchorPosition;
        this.teleJump.onJumpEndCallback = function() {
        if (this.anchorAmmo != null) {
            this.anchorAmmo.destroy();
            this.anchorAmmo = null;
        }
        this.removeAllAffects(64);
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("slash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk.addFrontRect(inf1.radius, cast(inf1.props.height, Float), null, null, null);
        atk.canUse = this.isAnchorMode;
        atk.dynOnChargeStart = () -> {
        var loop2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        var oneWayToDestroyCandidates2: Array<Dynamic> = this.oneWayToDestroyCandidates;
        oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        for (entity in this._level.listCurrentQuadElements) {
            if (atk.getTouchingAreaFor(entity) != null && Std.is(entity, en.inter.BreakableOneWay)) {
                this.oneWayToDestroyCandidates.push((cast entity : en.inter.BreakableOneWay));
            }
        }
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        var var74: (Void -> Array<Dynamic>) = () -> {
        this._level.fx.playEnmAnim(inf1.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk.getCastSpeed(), false);
        this._level.viewport.shakeS(0.0, 0.4, 0.4);
        this.setAffectS(63, cast(inf1.props.delay, Float));
        for (e in this.oneWayToDestroyCandidates) {
            e.kill();
        }
        var oneWayToDestroyCandidates2: Array<Dynamic> = this.oneWayToDestroyCandidates;
        oneWayToDestroyCandidates2.splice(0, oneWayToDestroyCandidates2.length);
        return oneWayToDestroyCandidates2;
    };
        var var75: (Void -> Void);
        var75 = var74;
        atk.dynOnChargeComplete = var75;
        atk.dynOnTouchEntity = (inf) -> {
        var var14: Bool;
        var var10: LevelMap;
        var var97: Bool;
        var var141: Int;
        var var30: Int;
        var var31: Int;
        var var32: Int;
        var var143: LevelMap;
        var var17: LevelMap;
        var var38: Bool;
        var var229: LevelMap;
        var var231: Int;
        var var234: Int;
        var var41: Bool;
        var var42: SpotFlags;
        var var239: Int;
        var var245: LevelMap;
        var var36: LevelMap;
        var var45: Bool;
        var var336: LevelMap;
        var var338: Int;
        var var341: Int;
        var var46: Bool;
        var var346: SpotFlags;
        var var350: Int;
        var var355: Bool;
        var var358: Int;
        var var359: Int;
        var var361: Int;
        var var363: Int;
        var var364: Bool;
        var var365: Int;
        var var366: Int;
        var var367: Int;
        var var368: Int;
        var var370: Int;
        var var374: Int;
        var var50: Int;
        var var51: Int;
        var var375: Bool;
        var var53: Int;
        var var378: LevelMap;
        var wid2: Int;
        var var397: Bool;
        var wid3: Int;
        var var411: LevelMap;
        var var59: Bool;
        var var465: LevelMap;
        var var467: Int;
        var wid4: Int;
        var var470: Int;
        var var61: Bool;
        var var475: SpotFlags;
        var var479: Int;
        var var485: Int;
        var var491: Int;
        var var494: LevelMap;
        var wid5: Int;
        var var516: Bool;
        var wid6: Int;
        var var530: LevelMap;
        var var585: Bool;
        var var587: LevelMap;
        var var589: Int;
        var wid7: Int;
        var var592: Int;
        var var595: Bool;
        var var598: SpotFlags;
        var var602: Int;
        var var608: Int;
        var var612: Int;
        var var613: Int;
        var var614: Int;
        var var615: Int;
        var var62: ((Int, Int) -> Bool);
        var var621: Int;
        var var622: Int;
        var var624: Int;
        var var626: Int;
        var var627: Bool;
        var var628: Int;
        var var629: Int;
        var var630: Int;
        var var631: Int;
        var var635: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var642: Bool;
        var var645: Int;
        var var649: Int;
        var var655: Int;
        var var659: Int;
        var var6: Entity = this;
        if (!Std.is(inf, en.inter.Door) && !Std.is(inf, en.active.EtheralDoorSocle)) {
            var14 = false;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var infCx: Int = inf.cx;
            var infCy: Int = inf.cy;
            var14 = var10.hasColl(infCx, infCy);
        }
        if (var14) {
            var97 = this.sightCheckCase(inf.cx - 1, inf.cy, false, null) || this.sightCheckCase(inf.cx + 1, inf.cy, false, null);
        } else {
            var var106: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var120: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            var var129: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
            var var140: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
            if (null != null) {
                var141 = var106;
                var30 = var120;
                var31 = var129;
                var32 = var140;
                if (var6._level == null) {
                    var143 = null;
                } else {
                    var143 = var6._level.map;
                }
                if (var106 >= 0 && var106 < var143.wid && var120 >= 0 && var120 < var143.hei) {
                    if (var143.hasColl(var106, var120) && var143.collisions[var106 + var120 * var143.wid] & 4 == 0) {
                        if (false) {
                            if (var6._level == null) {
                                var17 = null;
                            } else {
                                var17 = var6._level.map;
                            }
                            if (var106 >= 0 && var106 < var17.wid && var120 >= 0 && var120 < var17.hei) {
                                if (var17.collisions[var106 + var120 * var17.wid] & 8 != 0) {
                                    if (var17.hasColl(var106, var120 + 1)) {
                                        var38 = var106 >= 0 && var106 < var17.wid && var120 - 1 >= 0 && var120 - 1 < var17.hei && var17.collisions[var106 + (var120 - 1) * var17.wid] & 512 != 0;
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
                            var38 = false;
                        }
                    } else {
                        var38 = true;
                    }
                } else {
                    if (false) {
                        if (var6._level == null) {
                            var17 = null;
                        } else {
                            var17 = var6._level.map;
                        }
                        if (var106 >= 0 && var106 < var17.wid && var120 >= 0 && var120 < var17.hei) {
                            if (var17.collisions[var106 + var120 * var17.wid] & 8 != 0) {
                                if (var17.hasColl(var106, var120 + 1)) {
                                    var38 = var106 >= 0 && var106 < var17.wid && var120 - 1 >= 0 && var120 - 1 < var17.hei && var17.collisions[var106 + (var120 - 1) * var17.wid] & 512 != 0;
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
                        var38 = false;
                    }
                }
                if (!var38) {
                    if (var6._level == null) {
                        var229 = null;
                    } else {
                        var229 = var6._level.map;
                    }
                    var231 = cast(null, Int);
                    var234 = var106 + var120 * var229.wid;
                    if (var234 >= var229.fastSpots.length) {
                        var41 = false;
                    } else {
                        var42 = var229.fastSpots[var234];
                        if (var42 != null && (var231 > 31 ? var42.high : var42.low) & 1 << var231 != 0) { var41 = true; } else { var41 = false; }
                    }
                } else {
                    var41 = true;
                }
                if (var41) {
                    if (var6._level == null) {
                        var245 = null;
                    } else {
                        var245 = var6._level.map;
                    }
                    if (var129 >= 0 && var129 < var245.wid && var140 >= 0 && var140 < var245.hei) {
                        if (var245.hasColl(var129, var140) && var245.collisions[var129 + var140 * var245.wid] & 4 == 0) {
                            if (false) {
                                if (var6._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = var6._level.map;
                                }
                                if (var129 >= 0 && var129 < var36.wid && var140 >= 0 && var140 < var36.hei) {
                                    if (var36.collisions[var129 + var140 * var36.wid] & 8 != 0) {
                                        if (var36.hasColl(var129, var140 + 1)) {
                                            var45 = var129 >= 0 && var129 < var36.wid && var140 - 1 >= 0 && var140 - 1 < var36.hei && var36.collisions[var129 + (var140 - 1) * var36.wid] & 512 != 0;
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
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                    } else {
                        if (false) {
                            if (var6._level == null) {
                                var36 = null;
                            } else {
                                var36 = var6._level.map;
                            }
                            if (var129 >= 0 && var129 < var36.wid && var140 >= 0 && var140 < var36.hei) {
                                if (var36.collisions[var129 + var140 * var36.wid] & 8 != 0) {
                                    if (var36.hasColl(var129, var140 + 1)) {
                                        var45 = var129 >= 0 && var129 < var36.wid && var140 - 1 >= 0 && var140 - 1 < var36.hei && var36.collisions[var129 + (var140 - 1) * var36.wid] & 512 != 0;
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
                            var45 = false;
                        }
                    }
                    if (!var45) {
                        if (var6._level == null) {
                            var336 = null;
                        } else {
                            var336 = var6._level.map;
                        }
                        var338 = cast(null, Int);
                        var341 = var129 + var140 * var336.wid;
                        if (var341 >= var336.fastSpots.length) {
                            var46 = false;
                        } else {
                            var346 = var336.fastSpots[var341];
                            if (var346 != null && (var338 > 31 ? var346.high : var346.low) & 1 << var338 != 0) { var46 = true; } else { var46 = false; }
                        }
                    } else {
                        var46 = true;
                    }
                    var355 = !var46;
                } else {
                    var355 = true;
                }
                if (var355) {
                    var97 = false;
                } else {
                    var358 = var140 - var120;
                    var359 = var129 - var106;
                    var361 = (var358 < 0 ? -var358 : var358);
                    var363 = (var359 < 0 ? -var359 : var359);
                    var364 = var361 > var363;
                    if (var361 > var363) {
                        var141 = var120;
                        var30 = var106;
                        var31 = var140;
                        var32 = var129;
                    }
                    if (var31 < var141) {
                        var365 = var141;
                        var141 = var31;
                        var31 = var365;
                        var366 = var30;
                        var30 = var32;
                        var32 = var366;
                    }
                    var367 = var31 - var141;
                    var368 = var32 - var30;
                    var var370T: Int = (var368 < 0 ? -var368 : var368);
                    var370 = Math.floor(var370T);
                    var374 = Math.floor(var367 / 2.0);
                    var50 = var30;
                    var51 = (var30 < var32 ? 1 : -1);
                    var375 = true;
                    if (var364) {
                        var53 = var31 + 1;
                        for (var376 in var141...var53) {
                            if (var6._level == null) {
                                var378 = null;
                            } else {
                                var378 = var6._level.map;
                            }
                            if (var50 >= 0 && var50 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                if (var50 >= 0 && var50 < var378.wid && var376 >= 0 && var376 < var378.hei) {
                                    wid2 = var378.wid;
                                    var397 = var378.collisions[var50 + var376 * var378.wid] & 1 != 0;
                                } else {
                                    var397 = true;
                                }
                                if (var397) {
                                    wid3 = var378.wid;
                                    if (var378.collisions[var50 + var376 * var378.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var411 = null;
                                            } else {
                                                var411 = var6._level.map;
                                            }
                                            if (var50 >= 0 && var50 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                                if (var411.collisions[var50 + var376 * var411.wid] & 8 != 0) {
                                                    if (var411.hasColl(var50, var376 + 1)) {
                                                        var59 = var50 >= 0 && var50 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var50 + (var376 - 1) * var411.wid] & 512 != 0;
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
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var411 = null;
                                    } else {
                                        var411 = var6._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var411.wid && var376 >= 0 && var376 < var411.hei) {
                                        if (var411.collisions[var50 + var376 * var411.wid] & 8 != 0) {
                                            if (var411.hasColl(var50, var376 + 1)) {
                                                var59 = var50 >= 0 && var50 < var411.wid && var376 - 1 >= 0 && var376 - 1 < var411.hei && var411.collisions[var50 + (var376 - 1) * var411.wid] & 512 != 0;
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
                                    var59 = false;
                                }
                            }
                            if (!var59) {
                                if (var6._level == null) {
                                    var465 = null;
                                } else {
                                    var465 = var6._level.map;
                                }
                                var467 = cast(null, Int);
                                wid4 = var465.wid;
                                var470 = var50 + var376 * var465.wid;
                                if (var470 >= var465.fastSpots.length) {
                                    var61 = false;
                                } else {
                                    var475 = var465.fastSpots[var470];
                                    if (var475 != null && (var467 > 31 ? var475.high : var475.low) & 1 << var467 != 0) { var61 = true; } else { var61 = false; }
                                }
                            } else {
                                var61 = true;
                            }
                            if (!var61) {
                                var375 = false;
                                break;
                            }
                            var485 = var374 - var370;
                            var374 = var485;
                            if (var485 < 0) {
                                var50 += var51;
                                var374 += var367;
                            }
                        }
                    } else {
                        var491 = var31 + 1;
                        for (var492 in var141...var491) {
                            if (var6._level == null) {
                                var494 = null;
                            } else {
                                var494 = var6._level.map;
                            }
                            if (var492 >= 0 && var492 < var494.wid && var50 >= 0 && var50 < var494.hei) {
                                if (var492 >= 0 && var492 < var494.wid && var50 >= 0 && var50 < var494.hei) {
                                    wid5 = var494.wid;
                                    var516 = var494.collisions[var492 + var50 * var494.wid] & 1 != 0;
                                } else {
                                    var516 = true;
                                }
                                if (var516) {
                                    wid6 = var494.wid;
                                    if (var494.collisions[var492 + var50 * var494.wid] & 4 == 0) {
                                        if (false) {
                                            if (var6._level == null) {
                                                var530 = null;
                                            } else {
                                                var530 = var6._level.map;
                                            }
                                            if (var492 >= 0 && var492 < var530.wid && var50 >= 0 && var50 < var530.hei) {
                                                if (var530.collisions[var492 + var50 * var530.wid] & 8 != 0) {
                                                    if (var530.hasColl(var492, var50 + 1)) {
                                                        var585 = var492 >= 0 && var492 < var530.wid && var50 - 1 >= 0 && var50 - 1 < var530.hei && var530.collisions[var492 + (var50 - 1) * var530.wid] & 512 != 0;
                                                    } else {
                                                        var585 = true;
                                                    }
                                                } else {
                                                    var585 = false;
                                                }
                                            } else {
                                                var585 = false;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    } else {
                                        var585 = true;
                                    }
                                } else {
                                    var585 = true;
                                }
                            } else {
                                if (false) {
                                    if (var6._level == null) {
                                        var530 = null;
                                    } else {
                                        var530 = var6._level.map;
                                    }
                                    if (var492 >= 0 && var492 < var530.wid && var50 >= 0 && var50 < var530.hei) {
                                        if (var530.collisions[var492 + var50 * var530.wid] & 8 != 0) {
                                            if (var530.hasColl(var492, var50 + 1)) {
                                                var585 = var492 >= 0 && var492 < var530.wid && var50 - 1 >= 0 && var50 - 1 < var530.hei && var530.collisions[var492 + (var50 - 1) * var530.wid] & 512 != 0;
                                            } else {
                                                var585 = true;
                                            }
                                        } else {
                                            var585 = false;
                                        }
                                    } else {
                                        var585 = false;
                                    }
                                } else {
                                    var585 = false;
                                }
                            }
                            if (!var585) {
                                if (var6._level == null) {
                                    var587 = null;
                                } else {
                                    var587 = var6._level.map;
                                }
                                var589 = cast(null, Int);
                                wid7 = var587.wid;
                                var592 = var492 + var50 * var587.wid;
                                if (var592 >= var587.fastSpots.length) {
                                    var595 = false;
                                } else {
                                    var598 = var587.fastSpots[var592];
                                    if (var598 != null && (var589 > 31 ? var598.high : var598.low) & 1 << var589 != 0) { var595 = true; } else { var595 = false; }
                                }
                            } else {
                                var595 = true;
                            }
                            if (!var595) {
                                var375 = false;
                                break;
                            }
                            var608 = var374 - var370;
                            var374 = var608;
                            if (var608 < 0) {
                                var50 += var51;
                                var374 += var367;
                            }
                        }
                    }
                    var97 = var375;
                }
            } else {
                var612 = var106;
                var613 = var120;
                var614 = var129;
                var615 = var140;
                if (false) {
                    var62 = this.isPositionEmptyWithoutOneWay;
                } else {
                    var62 = this.isPositionEmpty;
                }
                if (var62(var106, var120) && var62(var129, var140)) {
                    var621 = var140 - var120;
                    var622 = var129 - var106;
                    var624 = (var621 < 0 ? -var621 : var621);
                    var626 = (var622 < 0 ? -var622 : var622);
                    var627 = var624 > var626;
                    if (var624 > var626) {
                        var612 = var120;
                        var613 = var106;
                        var614 = var140;
                        var615 = var129;
                    }
                    if (var614 < var612) {
                        var628 = var612;
                        var612 = var614;
                        var614 = var628;
                        var629 = var613;
                        var613 = var615;
                        var615 = var629;
                    }
                    var630 = var614 - var612;
                    var631 = var615 - var613;
                    var var635T: Int = (var631 < 0 ? -var631 : var631);
                    var635 = Math.floor(var635T);
                    var639 = Math.floor(var630 / 2.0);
                    var640 = var613;
                    var641 = (var613 < var615 ? 1 : -1);
                    var642 = true;
                    if (var627) {
                        var645 = var614 + 1;
                        for (var646 in var612...var645) {
                            if (!var62(var640, var646)) {
                                var642 = false;
                                break;
                            }
                            var649 = var639 - var635;
                            var639 = var649;
                            if (var649 < 0) {
                                var640 += var641;
                                var639 += var630;
                            }
                        }
                    } else {
                        var655 = var614 + 1;
                        for (var656 in var612...var655) {
                            if (!var62(var656, var640)) {
                                var642 = false;
                                break;
                            }
                            var659 = var639 - var635;
                            var639 = var659;
                            if (var659 < 0) {
                                var640 += var641;
                                var639 += var630;
                            }
                        }
                    }
                    var97 = var642;
                } else {
                    var97 = false;
                }
            }
        }
        if (!var97) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (a.isSuccess()) {
            inf.bump(this.dir * cast(inf1.props.bump, Float), 0.4, null);
        }
        return;
    };
    }

    public override function inDetectArea(e: Entity): Bool {
        var distanceMax: Float = cast 15;
        var var4: Room;
        if (this._level == null) {
            var4 = null;
        } else {
            var var6: LevelMap = (this._level == null ? null : this._level.map);
            var4 = var6.getRoomAt(this.cx, this.cy);
        }
        var var123: Bool;
        if (var4 != null) {
            var var69: Room;
            if (e._level == null) {
                var69 = null;
            } else {
                var var71: LevelMap = (e._level == null ? null : e._level.map);
                var69 = var71.getRoomAt(e.cx, e.cy);
            }
            if (var69 != null) {
                var var77: Int;
                if (this._level == null) {
                    var77 = -1;
                } else {
                    var var79: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var87: Int = (cx2 >= 0 && cx2 < var79.wid && cy2 >= 0 && cy2 < var79.hei ? var79.cellToRoom[cx2 + cy2 * var79.wid] : -1);
                    var77 = var87;
                }
                var var92: Int;
                if (e._level == null) {
                    var92 = -1;
                } else {
                    var var94: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var var106: Int = (eCx >= 0 && eCx < var94.wid && eCy >= 0 && eCy < var94.hei ? var94.cellToRoom[eCx + eCy * var94.wid] : -1);
                    var92 = var106;
                }
                if (var77 != var92) {
                    var var111: Room;
                    if (this._level == null) {
                        var111 = null;
                    } else {
                        var var113: LevelMap = (this._level == null ? null : this._level.map);
                        var111 = var113.getRoomAt(this.cx, this.cy);
                    }
                    var var18: Room;
                    if (e._level == null) {
                        var18 = null;
                    } else {
                        var var119: LevelMap = (e._level == null ? null : e._level.map);
                        var18 = var119.getRoomAt(e.cx, e.cy);
                    }
                    var123 = var111.isConnected(var18);
                } else {
                    var123 = true;
                }
            } else {
                var123 = false;
            }
        } else {
            var123 = false;
        }
        var var27: Bool;
        if (var123) {
            var var19: Float;
            if (e == null) {
                var19 = 99999.0;
            } else {
                var var124: Float;
                if (e == null) {
                    var124 = 99999.0;
                } else {
                    var var131: Float;
                    var131 = this.cx + this.xr - (e.cx + e.xr);
                    var var144: Float;
                    var144 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var124 = var131 * var131 + var144 * var144;
                }
                var19 = Math.sqrt(var124);
            }
            var27 = var19 <= distanceMax;
        } else {
            var27 = false;
        }
        var var28: Null<Int>;
        var var8: Entity;
        var var31: Bool;
        if (var27) {
            var28 = null;
            var8 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var31 = false;
            } else {
                var var152: LevelMap = (this._level == null ? null : this._level.map);
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var31 = var152.hasColl(eCx2, eCy2);
            }
        } else {
            return false;
        }
        if (var31) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var193: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var206: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var215: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var228: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var28 != null) {
            var var229: Int = var193;
            var var230: Int = var206;
            var var231: Int = var215;
            var var35: Int = var228;
            var var233: LevelMap = (this._level == null ? null : this._level.map);
            var var12: LevelMap;
            var var41: Bool;
            if (var193 >= 0 && var193 < var233.wid && var206 >= 0 && var206 < var233.hei) {
                if (var233.hasColl(var193, var206) && var233.collisions[var193 + var206 * var233.wid] & 4 == 0) {
                    if (this._level == null) {
                        var12 = null;
                    } else {
                        var12 = this._level.map;
                    }
                    if (var193 >= 0 && var193 < var12.wid && var206 >= 0 && var206 < var12.hei) {
                        if (var12.collisions[var193 + var206 * var12.wid] & 8 != 0) {
                            if (var12.hasColl(var193, var206 + 1)) {
                                var41 = var193 >= 0 && var193 < var12.wid && var206 - 1 >= 0 && var206 - 1 < var12.hei && var12.collisions[var193 + (var206 - 1) * var12.wid] & 512 != 0;
                            } else {
                                var41 = true;
                            }
                        } else {
                            var41 = false;
                        }
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = true;
                }
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                if (var193 >= 0 && var193 < var12.wid && var206 >= 0 && var206 < var12.hei) {
                    if (var12.collisions[var193 + var206 * var12.wid] & 8 != 0) {
                        if (var12.hasColl(var193, var206 + 1)) {
                            var41 = var193 >= 0 && var193 < var12.wid && var206 - 1 >= 0 && var206 - 1 < var12.hei && var12.collisions[var193 + (var206 - 1) * var12.wid] & 512 != 0;
                        } else {
                            var41 = true;
                        }
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = false;
                }
            }
            var var44: Bool;
            if (!var41) {
                var var319: LevelMap = (this._level == null ? null : this._level.map);
                var var321: Int;
                var321 = cast(var28, Int);
                var var324: Int;
                var324 = var193 + var206 * var319.wid;
                if (var324 >= var319.fastSpots.length) {
                    var44 = false;
                } else {
                    var var45: SpotFlags;
                    var45 = var319.fastSpots[var324];
                    if (var45 != null && (var321 > 31 ? var45.high : var45.low) & 1 << var321 != 0) { var44 = true; } else { var44 = false; }
                }
            } else {
                var44 = true;
            }
            var var445: Bool;
            if (var44) {
                var var335: LevelMap = (this._level == null ? null : this._level.map);
                var var39: LevelMap;
                var var47: Bool;
                if (var215 >= 0 && var215 < var335.wid && var228 >= 0 && var228 < var335.hei) {
                    if (var335.hasColl(var215, var228) && var335.collisions[var215 + var228 * var335.wid] & 4 == 0) {
                        if (this._level == null) {
                            var39 = null;
                        } else {
                            var39 = this._level.map;
                        }
                        if (var215 >= 0 && var215 < var39.wid && var228 >= 0 && var228 < var39.hei) {
                            if (var39.collisions[var215 + var228 * var39.wid] & 8 != 0) {
                                if (var39.hasColl(var215, var228 + 1)) {
                                    var47 = var215 >= 0 && var215 < var39.wid && var228 - 1 >= 0 && var228 - 1 < var39.hei && var39.collisions[var215 + (var228 - 1) * var39.wid] & 512 != 0;
                                } else {
                                    var47 = true;
                                }
                            } else {
                                var47 = false;
                            }
                        } else {
                            var47 = false;
                        }
                    } else {
                        var47 = true;
                    }
                } else {
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.map;
                    }
                    if (var215 >= 0 && var215 < var39.wid && var228 >= 0 && var228 < var39.hei) {
                        if (var39.collisions[var215 + var228 * var39.wid] & 8 != 0) {
                            if (var39.hasColl(var215, var228 + 1)) {
                                var47 = var215 >= 0 && var215 < var39.wid && var228 - 1 >= 0 && var228 - 1 < var39.hei && var39.collisions[var215 + (var228 - 1) * var39.wid] & 512 != 0;
                            } else {
                                var47 = true;
                            }
                        } else {
                            var47 = false;
                        }
                    } else {
                        var47 = false;
                    }
                }
                var var48: Bool;
                if (!var47) {
                    var var426: LevelMap = (this._level == null ? null : this._level.map);
                    var var428: Int;
                    var428 = cast(var28, Int);
                    var var431: Int;
                    var431 = var215 + var228 * var426.wid;
                    if (var431 >= var426.fastSpots.length) {
                        var48 = false;
                    } else {
                        var var436: SpotFlags;
                        var436 = var426.fastSpots[var431];
                        if (var436 != null && (var428 > 31 ? var436.high : var436.low) & 1 << var428 != 0) { var48 = true; } else { var48 = false; }
                    }
                } else {
                    var48 = true;
                }
                var445 = !var48;
            } else {
                var445 = true;
            }
            if (var445) {
                return false;
            }
            var var448: Int = var228 - var206;
            var var449: Int = var215 - var193;
            var var451: Int = (var448 < 0 ? -var448 : var448);
            var var453: Int = (var449 < 0 ? -var449 : var449);
            var var454: Bool = var451 > var453;
            if (var451 > var453) {
                var229 = var206;
                var230 = var193;
                var231 = var228;
                var35 = var215;
            }
            if (var231 < var229) {
                var var455: Int;
                var455 = var229;
                var229 = var231;
                var231 = var455;
                var var456: Int;
                var456 = var230;
                var230 = var35;
                var35 = var456;
            }
            var var457: Int = var231 - var229;
            var var458: Int = var35 - var230;
            var var460T: Int = (var458 < 0 ? -var458 : var458);
            var var460: Int = Math.floor(var460T);
            var var464: Int = Math.floor(var457 / 2.0);
            var var52: Int = var230;
            var var53: Int = (var230 < var35 ? 1 : -1);
            var var465: Bool = true;
            if (var454) {
                var var55: Int;
                var55 = var231 + 1;
                for (var466 in var229...var55) {
                    var var468: LevelMap = (var8._level == null ? null : var8._level.map);
                    var var501: LevelMap;
                    var var61: Bool;
                    if (var52 >= 0 && var52 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                        var var487: Bool;
                        if (var52 >= 0 && var52 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                            var wid2: Int;
                            wid2 = var468.wid;
                            var487 = var468.collisions[var52 + var466 * var468.wid] & 1 != 0;
                        } else {
                            var487 = true;
                        }
                        if (var487) {
                            var wid3: Int;
                            wid3 = var468.wid;
                            if (var468.collisions[var52 + var466 * var468.wid] & 4 == 0) {
                                if (var8._level == null) {
                                    var501 = null;
                                } else {
                                    var501 = var8._level.map;
                                }
                                if (var52 >= 0 && var52 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                    if (var501.collisions[var52 + var466 * var501.wid] & 8 != 0) {
                                        if (var501.hasColl(var52, var466 + 1)) {
                                            var61 = var52 >= 0 && var52 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var52 + (var466 - 1) * var501.wid] & 512 != 0;
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = false;
                                }
                            } else {
                                var61 = true;
                            }
                        } else {
                            var61 = true;
                        }
                    } else {
                        if (var8._level == null) {
                            var501 = null;
                        } else {
                            var501 = var8._level.map;
                        }
                        if (var52 >= 0 && var52 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                            if (var501.collisions[var52 + var466 * var501.wid] & 8 != 0) {
                                if (var501.hasColl(var52, var466 + 1)) {
                                    var61 = var52 >= 0 && var52 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var52 + (var466 - 1) * var501.wid] & 512 != 0;
                                } else {
                                    var61 = true;
                                }
                            } else {
                                var61 = false;
                            }
                        } else {
                            var61 = false;
                        }
                    }
                    var var63: Bool;
                    if (!var61) {
                        var var555: LevelMap = (var8._level == null ? null : var8._level.map);
                        var var557: Int;
                        var557 = cast(var28, Int);
                        var wid4: Int;
                        wid4 = var555.wid;
                        var var560: Int;
                        var560 = var52 + var466 * var555.wid;
                        if (var560 >= var555.fastSpots.length) {
                            var63 = false;
                        } else {
                            var var565: SpotFlags;
                            var565 = var555.fastSpots[var560];
                            if (var565 != null && (var557 > 31 ? var565.high : var565.low) & 1 << var557 != 0) { var63 = true; } else { var63 = false; }
                        }
                    } else {
                        var63 = true;
                    }
                    if (!var63) {
                        var465 = false;
                        break;
                    }
                    var var575: Int;
                    var575 = var464 - var460;
                    var464 = var575;
                    if (var575 < 0) {
                        var52 += var53;
                        var464 += var457;
                    }
                }
            } else {
                var var581: Int;
                var581 = var231 + 1;
                for (var582 in var229...var581) {
                    var var584: LevelMap = (var8._level == null ? null : var8._level.map);
                    var var620: LevelMap;
                    var var675: Bool;
                    if (var582 >= 0 && var582 < var584.wid && var52 >= 0 && var52 < var584.hei) {
                        var var606: Bool;
                        if (var582 >= 0 && var582 < var584.wid && var52 >= 0 && var52 < var584.hei) {
                            var wid5: Int;
                            wid5 = var584.wid;
                            var606 = var584.collisions[var582 + var52 * var584.wid] & 1 != 0;
                        } else {
                            var606 = true;
                        }
                        if (var606) {
                            var wid6: Int;
                            wid6 = var584.wid;
                            if (var584.collisions[var582 + var52 * var584.wid] & 4 == 0) {
                                if (var8._level == null) {
                                    var620 = null;
                                } else {
                                    var620 = var8._level.map;
                                }
                                if (var582 >= 0 && var582 < var620.wid && var52 >= 0 && var52 < var620.hei) {
                                    if (var620.collisions[var582 + var52 * var620.wid] & 8 != 0) {
                                        if (var620.hasColl(var582, var52 + 1)) {
                                            var675 = var582 >= 0 && var582 < var620.wid && var52 - 1 >= 0 && var52 - 1 < var620.hei && var620.collisions[var582 + (var52 - 1) * var620.wid] & 512 != 0;
                                        } else {
                                            var675 = true;
                                        }
                                    } else {
                                        var675 = false;
                                    }
                                } else {
                                    var675 = false;
                                }
                            } else {
                                var675 = true;
                            }
                        } else {
                            var675 = true;
                        }
                    } else {
                        if (var8._level == null) {
                            var620 = null;
                        } else {
                            var620 = var8._level.map;
                        }
                        if (var582 >= 0 && var582 < var620.wid && var52 >= 0 && var52 < var620.hei) {
                            if (var620.collisions[var582 + var52 * var620.wid] & 8 != 0) {
                                if (var620.hasColl(var582, var52 + 1)) {
                                    var675 = var582 >= 0 && var582 < var620.wid && var52 - 1 >= 0 && var52 - 1 < var620.hei && var620.collisions[var582 + (var52 - 1) * var620.wid] & 512 != 0;
                                } else {
                                    var675 = true;
                                }
                            } else {
                                var675 = false;
                            }
                        } else {
                            var675 = false;
                        }
                    }
                    var var685: Bool;
                    if (!var675) {
                        var var677: LevelMap = (var8._level == null ? null : var8._level.map);
                        var var679: Int;
                        var679 = cast(var28, Int);
                        var wid7: Int;
                        wid7 = var677.wid;
                        var var682: Int;
                        var682 = var582 + var52 * var677.wid;
                        if (var682 >= var677.fastSpots.length) {
                            var685 = false;
                        } else {
                            var var688: SpotFlags;
                            var688 = var677.fastSpots[var682];
                            if (var688 != null && (var679 > 31 ? var688.high : var688.low) & 1 << var679 != 0) { var685 = true; } else { var685 = false; }
                        }
                    } else {
                        var685 = true;
                    }
                    if (!var685) {
                        var465 = false;
                        break;
                    }
                    var var698: Int;
                    var698 = var464 - var460;
                    var464 = var698;
                    if (var698 < 0) {
                        var52 += var53;
                        var464 += var457;
                    }
                }
            }
            return var465;
        }
        var var702: Int = var193;
        var var703: Int = var206;
        var var704: Int = var215;
        var var705: Int = var228;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = this.isPositionEmptyWithoutOneWay;
        var var710: Int;
        var var712: Int;
        if (isPositionEmptyWithoutOneWay2(var193, var206) && isPositionEmptyWithoutOneWay2(var215, var228)) {
            var var709: Int = var228 - var206;
            var710 = var215 - var193;
            var712 = (var709 < 0 ? -var709 : var709);
        } else {
            return false;
        }
        var var714: Int = (var710 < 0 ? -var710 : var710);
        var var715: Bool = var712 > var714;
        if (var712 > var714) {
            var702 = var206;
            var703 = var193;
            var704 = var228;
            var705 = var215;
        }
        if (var704 < var702) {
            var var716: Int = var702;
            var702 = var704;
            var704 = var716;
            var var717: Int = var703;
            var703 = var705;
            var705 = var717;
        }
        var var718: Int = var704 - var702;
        var var719: Int = var705 - var703;
        var var723T: Int = (var719 < 0 ? -var719 : var719);
        var var723: Int = Math.floor(var723T);
        var var727: Int = Math.floor(var718 / 2.0);
        var var728: Int = var703;
        var var729: Int = (var703 < var705 ? 1 : -1);
        var var730: Bool = true;
        if (var715) {
            var var733: Int = var704 + 1;
            for (var734 in var702...var733) {
                if (!isPositionEmptyWithoutOneWay2(var728, var734)) {
                    var730 = false;
                    break;
                }
                var var737: Int;
                var737 = var727 - var723;
                var727 = var737;
                if (var737 < 0) {
                    var728 += var729;
                    var727 += var718;
                }
            }
        } else {
            var var743: Int = var704 + 1;
            for (var744 in var702...var743) {
                if (!isPositionEmptyWithoutOneWay2(var744, var728)) {
                    var730 = false;
                    break;
                }
                var var747: Int;
                var747 = var727 - var723;
                var727 = var747;
                if (var747 < 0) {
                    var728 += var729;
                    var727 += var718;
                }
            }
        }
        return var730;
    }

    public function getAnchorPosition(): { var x: Int; var y: Int; } {
        return { x: this.anchorAmmo.cx, y: this.anchorAmmo.cy };
    }

    public function isAnchorMode(): Bool {
        return this.anchorBullet == null && this.anchorAmmo == null;
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var2: Float = (!this.isAnchorMode() ? this.runFactor : 1.0);
        return moveSpeedMul * var2;
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.canRunToAnchorAmmo()) {
            this.move.goto(this.anchorAmmo.cx, this.cy);
            return;
        }
        var var23: Bool;
        if (this._level != null) {
            var var10: LevelMap;
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            if (var10 != null) {
                var var35: LevelMap;
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var39: Int;
                var39 = this.cy + 1;
                var var63: LevelMap;
                var var65: Int;
                var var66: Int;
                if (var35.hasColl(cx2, var39)) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var13: LevelMap;
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var23 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var63 = null;
                            } else {
                                var63 = this._level.map;
                            }
                            var65 = this.cx;
                            var66 = this.cy;
                            var23 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var63 = null;
                        } else {
                            var63 = this._level.map;
                        }
                        var65 = this.cx;
                        var66 = this.cy;
                        var23 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                    } else {
                        var23 = false;
                    }
                }
            } else {
                var23 = false;
            }
        } else {
            var23 = false;
        }
        if (var23 && this.anchorAmmo != null && this.anchorBullet == null && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            super.setAttackTarget(this.anchorAmmo);
            this.teleJump.prepare(null);
            return;
        }
        super.behaviourAi();
    }

    public function canRunToAnchorAmmo(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var2: LevelMap = (this._level == null ? null : this._level.map);
            if (var2 != null) {
                var var28: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var30: Int;
                var30 = this.cy + 1;
                var var53: LevelMap;
                var var55: Int;
                var var56: Int;
                if (cx2 < 0 || cx2 >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[cx2 + var30 * var28.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var8: LevelMap = (this._level == null ? null : this._level.map);
                    var groundYr: Float;
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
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
        if (var18 && this.anchorAmmo != null && this.anchorAmmo.get_pf() != null && this.anchorAmmo.get_pf() == super.get_pf() && this.anchorBullet == null) {
            return !super.moveBlocked();
        }
        return false;
    }

    public override function onDie(): Void {
        if (this.anchorAmmo != null) {
            this.anchorAmmo.destroy();
            this.anchorAmmo = null;
        }
        if (this.anchorBullet != null) {
            this.anchorBullet.destroy();
            this.anchorBullet = null;
        }
        super.onDie();
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.chain.setVisible(!this.isOutOfGame && this.visible);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.chain != null) {
            this.chain.update();
            var endX: Float = this.chain.getEndX();
            var endY: Float = this.chain.getEndY();
            var startX: Float = this.chain.getStartX();
            var startY: Float = this.chain.getStartY();
            var chainLength: Float = Math.sqrt((endX - startX) * (endX - startX) + (endY - startY) * (endY - startY));
            if (this.chain.mode == tool.ChainMode.InverseKinematic) {
                if (this.anchorBullet != null && this.tenseChainLength < chainLength) {
                    this.chain.setMode(tool.ChainMode.ForwardKinematic);
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(1891631104, 5.0 * this.cd.baseFps, false);
                }
            } else {
                if (chainLength < this.tenseChainLength * 0.8) {
                    this.chain.setMode(tool.ChainMode.InverseKinematic);
                    if (this.spr != null) {
                        var spr2: HSprite;
                        spr2 = this.spr;
                        spr2.posChanged = true;
                        spr2.rotation = 0.0;
                    }
                } else {
                    if (!this.cd.fastCheck.exists(1891631104)) {
                        this.chain.setMode(tool.ChainMode.InverseKinematic);
                        if (this.spr != null) {
                            var spr3: HSprite;
                            spr3 = this.spr;
                            spr3.posChanged = true;
                            spr3.rotation = 0.0;
                        }
                        if (this.anchorAmmo != null) {
                            this.anchorAmmo.destroy();
                            this.anchorAmmo = null;
                        }
                        if (this.anchorBullet != null) {
                            this.anchorBullet.destroy();
                            this.anchorBullet = null;
                        }
                    }
                }
            }
        }
        if (this.canRunToAnchorAmmo()) {
            var anchorAmmo2: en.bu.AnchorAmmo = this.anchorAmmo;
            var var88: Float;
            if (anchorAmmo2 == null) {
                var88 = 99999.0;
            } else {
                var var90: Float;
                if (anchorAmmo2 == null) {
                    var90 = 99999.0;
                } else {
                    var var100: Float;
                    var100 = this.cx + this.xr - (anchorAmmo2.cx + anchorAmmo2.xr);
                    var var115: Float;
                    var115 = this.cy + this.yr - 0.020833333333333332 * this.hei - (anchorAmmo2.cy + anchorAmmo2.yr - 0.020833333333333332 * anchorAmmo2.hei);
                    var90 = var100 * var100 + var115 * var115;
                }
                var88 = Math.sqrt(var90);
            }
            if (var88 <= 1.0) {
                this.anchorAmmo.destroy();
                this.anchorAmmo = null;
            }
        }
    }

    public override function onLeaveMap(): Void {
        super.kill();
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (var2.hasColl(cx2, cy2)) {
            if (!this.cd.fastCheck.exists(333447168)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(333447168, 99999.0 * this.cd.baseFps, false);
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(335544320, this.cd.baseFps, false);
            }
            if (!this.cd.fastCheck.exists(335544320)) {
                super.kill();
            }
        } else {
            if (this.cd.fastCheck.exists(333447168)) {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                cd4._unsetK(333447168);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AnchorGuy.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.AnchorGuy.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.AnchorGuy.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.anchorTargetCX = 0;
        this.anchorTargetCY = 0;
        this.tenseChainLength = Math.POSITIVE_INFINITY;
        this.runFactor = 1.0;
        this.anchorBullet = null;
        this.anchorAmmo = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }

    public static function __anon_27311(inf: __ClosureCtx_12165): Void {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).power, null);
        var propsSpeed: Float = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.speed, Float);
        var anchorTargetCX2: Int = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCX;
        var anchorTargetCY2: Int = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCY;
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get2;
        }
        var glowInnerColor2: Int = cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.glowInnerColor, Int);
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get3;
        }
        var anchor: en.bu.Anchor = new en.bu.Anchor((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }), a, propsSpeed, anchorTargetCX2, anchorTargetCY2, glowInnerColor2, cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.glowOuterColor, Int), (switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).sfxHit);
        anchor.init();
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet = anchor;
        var anchorBullet2: en.bu.Anchor = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet;
        var var65: Null<Float> = 2.0;
        if (var65 == null) {
            var65 = 1.0;
        }
        anchorBullet2.removeAllLights(true);
        anchorBullet2.createLight(16758801, 1.2 * cast(var65, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.maxDist = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.distance, Float) * 24.0;
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get4;
        }
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.trailColor1 = cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.flesh1, Int);
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos == null) {
            var get5: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos = get5;
        }
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.trailColor2 = cast((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; })._infos.flesh2, Int);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.tail = en.BulletTail.Line(16758801, 0.4, null);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.onBulletHit = function(this_: Entity, e: tool.atk.AttackData) {
        var var6: Int;
        var anchor: Float;
        if (e != null && e.isSuccess()) {
            if (this_ == null) {
                var6 = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).dir;
            } else {
                anchor = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).xr;
                var6 = ((this_.cx + this_.xr) * 24.0 < anchor * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.bump, Float);
            this_.bump(var6 * propsBump, 0.1, null);
            var propsDuration: Float = cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.duration, Float);
            this_.setAffectS(8, propsDuration);
        }
    };
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorBullet.onTouchGroundCallback = function() {
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).chain != null) {
            (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).chain.setMode(tool.ChainMode.InverseKinematic);
        }
        if ((switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).spr != null) {
            var spr2: HSprite = (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).spr;
            spr2.posChanged = true;
            spr2.rotation = 0.0;
        }
    };
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCX = 0;
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).anchorTargetCY = 0;
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).hasAnchorTarget = false;
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).setAffectS(64, 99999.0);
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).setAffectS(8, cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.duration2, Float));
        (switch (inf) { case __ClosureCtx_12165.Ctx(_, __param): __param; }).lockAiS(cast((switch (inf) { case __ClosureCtx_12165.Ctx(__param, _): __param; }).props.duration2, Float));
    }

}
