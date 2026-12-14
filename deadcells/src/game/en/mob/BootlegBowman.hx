// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;

enum __ClosureCtx_12538 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.BootlegBowman);
}

class BootlegBowman extends en.mob.BootlegBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BootlegBowman);
    public static var __eclids: Array<Int> = [14634, 16926, 32068, 38538];

    public var fleeDestination: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
    public var bowAtk: tool.skill.OldMobSkill;
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var targetCase: Dynamic;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        this.targetCase = null;
        this.fleeDestination = null;
        super(lvl, x, y, "BootlegBowman", dmgTier, lifeTier, reveal);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.BootlegBowman {
        var e: en.mob.BootlegBowman = new en.mob.BootlegBowman(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public function get_isFleeing(): Bool {
        return this.fleeDestination != null;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BootlegBeheadedBow.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BootlegBeheadedBow0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("bootlegRaise", 12, 0.0, () -> this.hidden, true, null);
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
        this.spr.get_anim().registerStateAnim("bootlegRun", 2, null, function(): Bool {
        if (this.isWalking()) {
            return this.get_isFleeing();
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("bootlegWalk", 1, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("land", "bootlegIdle", "bootlegRaise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "bootlegIdle", "stunIdle", null, null, null);
        this.visible = true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * cast(super.getOldSkillInfos("bowShoot").props.x, Float);
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(super.getOldSkillInfos("bowShoot").props.y, Float);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bowShoot");
        this.bowAtk = super.createOldMobSkill(inf);
        this.bowAtk.addFrontRect((cast 11) * (this.elite ? 2 : 1), 3.0, null, null, null);
        this.bowAtk.dynOnAttackAnim = () -> {
        this.bowAtk.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this.lookAt(this.aTarget);
        return;
    };
        this.bowAtk.dynOnExecute = (__anon_27580).bind(__ClosureCtx_12538.Ctx(inf, this), _);
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 14634) : Array<en.mob.BootlegBowman>)) {
            var1.push(var8);
        }
        return var1;
    };
        this.teleJump.chooseDestination = function(): { var x: Int; var y: Int; } {
        if (this.fleeDestination != null && this.fleeDestination.jumpDest != null) {
            return this.fleeDestination.jumpDest;
        }
        return null;
    };
        var teleJumpChargeStart: (Void -> Void) = this.teleJump.dynOnChargeStart;
        this.teleJump.dynOnChargeStart = () -> {
        if (this.fleeDestination != null) {
            var fleeDestination2: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; } = this.fleeDestination;
            if (fleeDestination2.jumpDest != null) {
                teleJumpChargeStart();
                this.fleeDestination = null;
                return;
            }
        }
        this.fleeDestination = null;
        this.teleJump.interrupt();
        return;
    };
    }

    public override function getMoveSpeedMul(): Float {
        var var9: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.get_isFleeing()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var9 = this._infos.props.speed;
        } else {
            var9 = cast 1;
        }
        return moveSpeedMul * cast(var9, Float);
    }

    public function isInDanger(): Bool {
        var var42: Float;
        var var44: Float;
        var var51: Float;
        var var64: Float;
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero == null) {
            return false;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var dangerDist: Float = cast(this._infos.props.range, Float) * (hero.get_pf() == super.get_pf() ? 2 : 1) * (((this.cx + this.xr) * 24.0 < (hero.cx + hero.xr) * 24.0 ? -1 : 1) == hero.dir ? 1.5 : 1.0);
        if (hero == null) {
            var42 = 99999.0;
        } else {
            if (hero == null) {
                var44 = 99999.0;
            } else {
                var51 = this.cx + this.xr - (hero.cx + hero.xr);
                var64 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                var44 = var51 * var51 + var64 * var64;
            }
            var42 = Math.sqrt(var44);
        }
        return var42 < dangerDist;
    }

    public function flee(): Void {
        var var5: LevelMap;
        var teleJump2: tool.skill.mobSkill.TeleJump;
        var teleJumpInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var chooser: tool.DecisionHelper;
        var chooserElementsCount: Int;
        var chooserAll: Array<tool.DecisionHelper.DecisionElement>;
        var chooserAll2: Array<tool.DecisionHelper.DecisionElement>;
        var var93: tool.DecisionHelper.DecisionElement;
        var item3: Dynamic;
        var item2: h2d.col.IPoint;
        var var98: LevelMap;
        var x2: Int;
        var y2: Int;
        var wid2: Int;
        var var107: Int;
        var var32: Bool;
        var chooserAll3: Array<tool.DecisionHelper.DecisionElement>;
        var chooserElementsCount2: Int;
        var chooserAll4: Array<tool.DecisionHelper.DecisionElement>;
        var chooserAll5: Array<tool.DecisionHelper.DecisionElement>;
        var var130: tool.DecisionHelper.DecisionElement;
        var item4: Dynamic;
        var item5: h2d.col.IPoint;
        var var136: LevelMap;
        var wid5: Int;
        var var145: Platform;
        var aTarget2: Entity;
        var var9: LevelMap;
        var wid6: Int;
        var var160: Bool;
        var chooserAll6: Array<tool.DecisionHelper.DecisionElement>;
        var chooserElementsCount3: Int;
        var chooserAll7: Array<tool.DecisionHelper.DecisionElement>;
        var chooserAll8: Array<tool.DecisionHelper.DecisionElement>;
        var var178: tool.DecisionHelper.DecisionElement;
        var item6: Dynamic;
        var item7: h2d.col.IPoint;
        var var184: Int;
        var jumpOriginCy: Int;
        var var187: Int;
        var var188: Int;
        var y3: Int;
        var var191: Int;
        var var193: LevelMap;
        var var196: Bool;
        var var198: LevelMap;
        var wid3: Int;
        var var218: Bool;
        var wid7: Int;
        var var232: LevelMap;
        var var44: Bool;
        var var286: LevelMap;
        var var288: Int;
        var wid8: Int;
        var var291: Int;
        var fastSpots2: Array<SpotFlags>;
        var var46: SpotFlags;
        var var300: Int;
        var var305: Bool;
        var var309: LevelMap;
        var var312: Bool;
        var var314: LevelMap;
        var wid9: Int;
        var var336: Bool;
        var wid10: Int;
        var var350: LevelMap;
        var var47: Bool;
        var var406: LevelMap;
        var var408: Int;
        var wid11: Int;
        var var411: Int;
        var fastSpots3: Array<SpotFlags>;
        var var417: SpotFlags;
        var var421: Int;
        var var426: Bool;
        var var430: Bool;
        var var433: Bool;
        var var434: Int;
        var var435: Int;
        var var437: Int;
        var var439: Int;
        var var440: Bool;
        var var441: Int;
        var var442: Int;
        var var443: Int;
        var var444: Int;
        var var445: Int;
        var var446: Int;
        var var447: Int;
        var var450: Int;
        var var52: Int;
        var var53: Int;
        var var48: Bool;
        var var56: Int;
        var var453: LevelMap;
        var var55: Bool;
        var var456: LevelMap;
        var wid4: Int;
        var var475: Bool;
        var wid12: Int;
        var var489: LevelMap;
        var var63: Bool;
        var var543: LevelMap;
        var var545: Int;
        var wid13: Int;
        var var548: Int;
        var fastSpots4: Array<SpotFlags>;
        var var554: SpotFlags;
        var var558: Int;
        var var563: Bool;
        var var567: Int;
        var var573: Int;
        var var576: LevelMap;
        var var579: Bool;
        var var581: LevelMap;
        var wid14: Int;
        var var603: Bool;
        var wid15: Int;
        var var617: LevelMap;
        var var672: Bool;
        var var674: LevelMap;
        var var676: Int;
        var wid16: Int;
        var var679: Int;
        var fastSpots5: Array<SpotFlags>;
        var var685: SpotFlags;
        var var689: Int;
        var var694: Bool;
        var var698: Int;
        var var703: Bool;
        var chooserAll9: Array<tool.DecisionHelper.DecisionElement>;
        var chooserElementsCount4: Int;
        var chooserAll10: Array<tool.DecisionHelper.DecisionElement>;
        var chooserAll11: Array<tool.DecisionHelper.DecisionElement>;
        var var722: tool.DecisionHelper.DecisionElement;
        var item8: Dynamic;
        var item9: h2d.col.IPoint;
        var x3: Int;
        var var730: Float;
        var y4: Int;
        var var734: Float;
        var chooserAll12: Array<tool.DecisionHelper.DecisionElement>;
        var var737: tool.DecisionHelper.DecisionElement;
        var chooserElementsCount5: Int;
        var chooserAll13: Array<tool.DecisionHelper.DecisionElement>;
        var chooserAll14: Array<tool.DecisionHelper.DecisionElement>;
        var var755: tool.DecisionHelper.DecisionElement;
        var item10: Dynamic;
        var chooserAll15: Array<tool.DecisionHelper.DecisionElement>;
        var var762: tool.DecisionHelper.DecisionElement;
        var chooser1All: Array<tool.DecisionHelper.DecisionElement>;
        var chooser1All2: Array<tool.DecisionHelper.DecisionElement>;
        var var787: tool.DecisionHelper.DecisionElement;
        var item11: Dynamic;
        var item12: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
        var jumpOrigin2: tool.CPoint;
        var jumpOriginCx: Int;
        var aTarget3: Entity;
        var var795: Int;
        var aTarget4: Entity;
        var chooser1All3: Array<tool.DecisionHelper.DecisionElement>;
        var var799: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var var804: Int;
        var var806: Int;
        var cx3: Int;
        var cx4: Float;
        var xr2: Float;
        var var810: Float;
        var cx5: Int;
        var cx6: Float;
        var xr3: Float;
        var chooser1All4: Array<tool.DecisionHelper.DecisionElement>;
        var chooser1All5: Array<tool.DecisionHelper.DecisionElement>;
        var var832: tool.DecisionHelper.DecisionElement;
        var item13: Dynamic;
        var item14: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
        var jumpOrigin3: tool.CPoint;
        var jumpOriginCx2: Int;
        var cx7: Int;
        var var840: Int;
        var aTarget5: Entity;
        var chooser1All6: Array<tool.DecisionHelper.DecisionElement>;
        var var844: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var var849: Int;
        var var851: Int;
        var cx8: Int;
        var cx9: Float;
        var xr4: Float;
        var var855: Float;
        var cx10: Int;
        var cx11: Float;
        var xr5: Float;
        var chooser1All7: Array<tool.DecisionHelper.DecisionElement>;
        var chooser1All8: Array<tool.DecisionHelper.DecisionElement>;
        var var877: tool.DecisionHelper.DecisionElement;
        var item15: Dynamic;
        var item16: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
        var jumpOrigin4: tool.CPoint;
        var jumpOriginCx3: Int;
        var aTarget6: Entity;
        var var887: Int;
        var jumpDest2: { var x: Int; var y: Int; };
        var jumpDestX: Int;
        var aTarget7: Entity;
        var var892: Int;
        var var899: Bool;
        var chooser1All9: Array<tool.DecisionHelper.DecisionElement>;
        var var902: tool.DecisionHelper.DecisionElement;
        var chooser1All10: Array<tool.DecisionHelper.DecisionElement>;
        var chooser1All11: Array<tool.DecisionHelper.DecisionElement>;
        var var919: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var chooser1All12: Array<tool.DecisionHelper.DecisionElement>;
        var var70: tool.DecisionHelper.DecisionElement;
        var item17: Dynamic;
        var chooser1All13: Array<tool.DecisionHelper.DecisionElement>;
        var chooser1All14: Array<tool.DecisionHelper.DecisionElement>;
        var var943: tool.DecisionHelper.DecisionElement;
        var item18: Dynamic;
        var chooser1All15: Array<tool.DecisionHelper.DecisionElement>;
        var var950: tool.DecisionHelper.DecisionElement;
        var pf: Platform = super.get_pf();
        if (pf == null) {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var cx2: Int = this.cx;
            var groundY: Int = var5.getGroundY(cx2, this.cy);
            pf = var5.platformGrid[cx2 + groundY * var5.wid];
        }
        if (pf == null) {
            return;
        }
        var jumpChoices: Array<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }> = ([] : Array<{ var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }>);
        for (jumpOrigin in pf.getPoints()) {
            teleJump2 = this.teleJump;
            teleJumpInfos = this.teleJump.infos;
            props2 = teleJumpInfos.props;
            chooser = new tool.DecisionHelper((cast Bresenham.getDisc(jumpOrigin.cx, jumpOrigin.cy, Std.int(cast(teleJumpInfos.props.distance, Float))) : Array<Dynamic>));
            chooserElementsCount = chooser.elementsCount;
            for (var87 in 0...chooserElementsCount) {
                chooserAll = cast chooser.all;
                if (!chooser.all[var87].out) {
                    chooserAll2 = cast chooser.all;
                    var93 = chooser.all[var87];
                    item3 = var93.item;
                    item2 = var93.item;
                    if (this._level == null) {
                        var98 = null;
                    } else {
                        var98 = this._level.map;
                    }
                    x2 = item2.x;
                    y2 = item2.y;
                    if (x2 >= 0 && x2 < var98.wid && y2 >= 0 && y2 < var98.hei) {
                        wid2 = var98.wid;
                        var107 = var98.decoGrid[x2 + y2 * var98.wid];
                    } else {
                        var107 = 0;
                    }
                    var32 = var107 & 512 == 0;
                } else {
                    var32 = false;
                }
                if (var32) {
                    chooserAll3 = cast chooser.all;
                    chooser.all[var87].out = true;
                }
            }
            chooserElementsCount2 = chooser.elementsCount;
            for (var121 in 0...chooserElementsCount2) {
                chooserAll4 = cast chooser.all;
                if (!chooser.all[var121].out) {
                    chooserAll5 = cast chooser.all;
                    var130 = chooser.all[var121];
                    item4 = var130.item;
                    item5 = var130.item;
                    if (this._level == null) {
                        var136 = null;
                    } else {
                        var136 = this._level.map;
                    }
                    wid5 = var136.wid;
                    var145 = var136.platformGrid[item5.x + item5.y * var136.wid];
                    aTarget2 = this.aTarget;
                    if (var145 != this.aTarget.get_pf()) {
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        wid6 = var9.wid;
                        var160 = var9.platformGrid[item5.x + item5.y * var9.wid] == pf;
                    } else {
                        var160 = true;
                    }
                } else {
                    var160 = false;
                }
                if (var160) {
                    chooserAll6 = cast chooser.all;
                    chooser.all[var121].out = true;
                }
            }
            chooserElementsCount3 = chooser.elementsCount;
            for (var169 in 0...chooserElementsCount3) {
                chooserAll7 = cast chooser.all;
                if (!chooser.all[var169].out) {
                    chooserAll8 = cast chooser.all;
                    var178 = chooser.all[var169];
                    item6 = var178.item;
                    item7 = var178.item;
                    var184 = jumpOrigin.cx;
                    jumpOriginCy = jumpOrigin.cy;
                    var187 = jumpOrigin.cy - 1;
                    var188 = item7.x;
                    y3 = item7.y;
                    var191 = item7.y - 1;
                    if (this._level == null) {
                        var193 = null;
                    } else {
                        var193 = this._level.map;
                    }
                    if (var193 == null) {
                        var196 = true;
                    } else {
                        if (this._level == null) {
                            var198 = null;
                        } else {
                            var198 = this._level.map;
                        }
                        if (var184 >= 0 && var184 < var198.wid && var187 >= 0 && var187 < var198.hei) {
                            if (var184 >= 0 && var184 < var198.wid && var187 >= 0 && var187 < var198.hei) {
                                wid3 = var198.wid;
                                var218 = var198.collisions[var184 + var187 * var198.wid] & 1 != 0;
                            } else {
                                var218 = true;
                            }
                            if (var218) {
                                wid7 = var198.wid;
                                if (var198.collisions[var184 + var187 * var198.wid] & 4 == 0) {
                                    if (this._level == null) {
                                        var232 = null;
                                    } else {
                                        var232 = this._level.map;
                                    }
                                    if (var184 >= 0 && var184 < var232.wid && var187 >= 0 && var187 < var232.hei) {
                                        if (var232.collisions[var184 + var187 * var232.wid] & 8 != 0) {
                                            if (var184 < 0 || var184 >= var232.wid || var187 + 1 < 0 || var187 + 1 >= var232.hei || var232.collisions[var184 + (var187 + 1) * var232.wid] & 1 != 0) {
                                                var44 = var184 >= 0 && var184 < var232.wid && var187 - 1 >= 0 && var187 - 1 < var232.hei && var232.collisions[var184 + (var187 - 1) * var232.wid] & 512 != 0;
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
                                var44 = true;
                            }
                        } else {
                            if (this._level == null) {
                                var232 = null;
                            } else {
                                var232 = this._level.map;
                            }
                            if (var184 >= 0 && var184 < var232.wid && var187 >= 0 && var187 < var232.hei) {
                                if (var232.collisions[var184 + var187 * var232.wid] & 8 != 0) {
                                    if (var184 < 0 || var184 >= var232.wid || var187 + 1 < 0 || var187 + 1 >= var232.hei || var232.collisions[var184 + (var187 + 1) * var232.wid] & 1 != 0) {
                                        var44 = var184 >= 0 && var184 < var232.wid && var187 - 1 >= 0 && var187 - 1 < var232.hei && var232.collisions[var184 + (var187 - 1) * var232.wid] & 512 != 0;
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
                            if (null != null) {
                                if (this._level == null) {
                                    var286 = null;
                                } else {
                                    var286 = this._level.map;
                                }
                                var288 = cast(null, Int);
                                wid8 = var286.wid;
                                var291 = var184 + var187 * var286.wid;
                                if (var291 >= var286.fastSpots.length) {
                                    var196 = false;
                                } else {
                                    fastSpots2 = cast var286.fastSpots;
                                    var46 = var286.fastSpots[var291];
                                    if (var46 != null) {
                                        if (var288 > 31) {
                                            var300 = var46.high;
                                        } else {
                                            var300 = var46.low;
                                        }
                                        var305 = var300 & 1 << var288 != 0;
                                    } else {
                                        var305 = false;
                                    }
                                    var196 = var305;
                                }
                            } else {
                                var196 = false;
                            }
                        } else {
                            var196 = true;
                        }
                    }
                    if (var196) {
                        if (this._level == null) {
                            var309 = null;
                        } else {
                            var309 = this._level.map;
                        }
                        if (var309 == null) {
                            var312 = true;
                        } else {
                            if (this._level == null) {
                                var314 = null;
                            } else {
                                var314 = this._level.map;
                            }
                            if (var188 >= 0 && var188 < var314.wid && var191 >= 0 && var191 < var314.hei) {
                                if (var188 >= 0 && var188 < var314.wid && var191 >= 0 && var191 < var314.hei) {
                                    wid9 = var314.wid;
                                    var336 = var314.collisions[var188 + var191 * var314.wid] & 1 != 0;
                                } else {
                                    var336 = true;
                                }
                                if (var336) {
                                    wid10 = var314.wid;
                                    if (var314.collisions[var188 + var191 * var314.wid] & 4 == 0) {
                                        if (this._level == null) {
                                            var350 = null;
                                        } else {
                                            var350 = this._level.map;
                                        }
                                        if (var188 >= 0 && var188 < var350.wid && var191 >= 0 && var191 < var350.hei) {
                                            if (var350.collisions[var188 + var191 * var350.wid] & 8 != 0) {
                                                if (var188 < 0 || var188 >= var350.wid || var191 + 1 < 0 || var191 + 1 >= var350.hei || var350.collisions[var188 + (var191 + 1) * var350.wid] & 1 != 0) {
                                                    var47 = var188 >= 0 && var188 < var350.wid && var191 - 1 >= 0 && var191 - 1 < var350.hei && var350.collisions[var188 + (var191 - 1) * var350.wid] & 512 != 0;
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
                                    var47 = true;
                                }
                            } else {
                                if (this._level == null) {
                                    var350 = null;
                                } else {
                                    var350 = this._level.map;
                                }
                                if (var188 >= 0 && var188 < var350.wid && var191 >= 0 && var191 < var350.hei) {
                                    if (var350.collisions[var188 + var191 * var350.wid] & 8 != 0) {
                                        if (var188 < 0 || var188 >= var350.wid || var191 + 1 < 0 || var191 + 1 >= var350.hei || var350.collisions[var188 + (var191 + 1) * var350.wid] & 1 != 0) {
                                            var47 = var188 >= 0 && var188 < var350.wid && var191 - 1 >= 0 && var191 - 1 < var350.hei && var350.collisions[var188 + (var191 - 1) * var350.wid] & 512 != 0;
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
                            if (!var47) {
                                if (null != null) {
                                    if (this._level == null) {
                                        var406 = null;
                                    } else {
                                        var406 = this._level.map;
                                    }
                                    var408 = cast(null, Int);
                                    wid11 = var406.wid;
                                    var411 = var188 + var191 * var406.wid;
                                    if (var411 >= var406.fastSpots.length) {
                                        var312 = false;
                                    } else {
                                        fastSpots3 = cast var406.fastSpots;
                                        var417 = var406.fastSpots[var411];
                                        if (var417 != null) {
                                            if (var408 > 31) {
                                                var421 = var417.high;
                                            } else {
                                                var421 = var417.low;
                                            }
                                            var426 = var421 & 1 << var408 != 0;
                                        } else {
                                            var426 = false;
                                        }
                                        var312 = var426;
                                    }
                                } else {
                                    var312 = false;
                                }
                            } else {
                                var312 = true;
                            }
                        }
                        var430 = !var312;
                    } else {
                        var430 = true;
                    }
                    if (var430) {
                        var433 = false;
                    } else {
                        var434 = var191 - var187;
                        var435 = var188 - var184;
                        var437 = (var434 < 0 ? -var434 : var434);
                        var439 = (var435 < 0 ? -var435 : var435);
                        var440 = var437 > var439;
                        if (var437 > var439) {
                            var441 = var184;
                            var184 = var187;
                            var187 = var441;
                            var442 = var188;
                            var188 = var191;
                            var191 = var442;
                        }
                        if (var188 < var184) {
                            var443 = var184;
                            var184 = var188;
                            var188 = var443;
                            var444 = var187;
                            var187 = var191;
                            var191 = var444;
                        }
                        var445 = var188 - var184;
                        var446 = var191 - var187;
                        var447 = Math.floor((var191 - var187 < 0 ? -var446 : var446));
                        var450 = Math.floor(var445 / 2.0);
                        var52 = var187;
                        var53 = (var187 < var191 ? 1 : -1);
                        var48 = true;
                        if (var440) {
                            var56 = var188 + 1;
                            for (var451 in var184...var56) {
                                if (this._level == null) {
                                    var453 = null;
                                } else {
                                    var453 = this._level.map;
                                }
                                if (var453 == null) {
                                    var55 = true;
                                } else {
                                    if (this._level == null) {
                                        var456 = null;
                                    } else {
                                        var456 = this._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var456.wid && var451 >= 0 && var451 < var456.hei) {
                                        if (var52 >= 0 && var52 < var456.wid && var451 >= 0 && var451 < var456.hei) {
                                            wid4 = var456.wid;
                                            var475 = var456.collisions[var52 + var451 * var456.wid] & 1 != 0;
                                        } else {
                                            var475 = true;
                                        }
                                        if (var475) {
                                            wid12 = var456.wid;
                                            if (var456.collisions[var52 + var451 * var456.wid] & 4 == 0) {
                                                if (this._level == null) {
                                                    var489 = null;
                                                } else {
                                                    var489 = this._level.map;
                                                }
                                                if (var52 >= 0 && var52 < var489.wid && var451 >= 0 && var451 < var489.hei) {
                                                    if (var489.collisions[var52 + var451 * var489.wid] & 8 != 0) {
                                                        if (var52 < 0 || var52 >= var489.wid || var451 + 1 < 0 || var451 + 1 >= var489.hei || var489.collisions[var52 + (var451 + 1) * var489.wid] & 1 != 0) {
                                                            var63 = var52 >= 0 && var52 < var489.wid && var451 - 1 >= 0 && var451 - 1 < var489.hei && var489.collisions[var52 + (var451 - 1) * var489.wid] & 512 != 0;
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
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        if (this._level == null) {
                                            var489 = null;
                                        } else {
                                            var489 = this._level.map;
                                        }
                                        if (var52 >= 0 && var52 < var489.wid && var451 >= 0 && var451 < var489.hei) {
                                            if (var489.collisions[var52 + var451 * var489.wid] & 8 != 0) {
                                                if (var52 < 0 || var52 >= var489.wid || var451 + 1 < 0 || var451 + 1 >= var489.hei || var489.collisions[var52 + (var451 + 1) * var489.wid] & 1 != 0) {
                                                    var63 = var52 >= 0 && var52 < var489.wid && var451 - 1 >= 0 && var451 - 1 < var489.hei && var489.collisions[var52 + (var451 - 1) * var489.wid] & 512 != 0;
                                                } else {
                                                    var63 = true;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                    if (!var63) {
                                        if (null != null) {
                                            if (this._level == null) {
                                                var543 = null;
                                            } else {
                                                var543 = this._level.map;
                                            }
                                            var545 = cast(null, Int);
                                            wid13 = var543.wid;
                                            var548 = var52 + var451 * var543.wid;
                                            if (var548 >= var543.fastSpots.length) {
                                                var55 = false;
                                            } else {
                                                fastSpots4 = cast var543.fastSpots;
                                                var554 = var543.fastSpots[var548];
                                                if (var554 != null) {
                                                    if (var545 > 31) {
                                                        var558 = var554.high;
                                                    } else {
                                                        var558 = var554.low;
                                                    }
                                                    var563 = var558 & 1 << var545 != 0;
                                                } else {
                                                    var563 = false;
                                                }
                                                var55 = var563;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                }
                                if (!var55) {
                                    var48 = false;
                                    break;
                                }
                                var567 = var450 - var447;
                                var450 = var567;
                                if (var567 < 0) {
                                    var52 += var53;
                                    var450 += var445;
                                }
                            }
                        } else {
                            var573 = var188 + 1;
                            for (var574 in var184...var573) {
                                if (this._level == null) {
                                    var576 = null;
                                } else {
                                    var576 = this._level.map;
                                }
                                if (var576 == null) {
                                    var579 = true;
                                } else {
                                    if (this._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = this._level.map;
                                    }
                                    if (var574 >= 0 && var574 < var581.wid && var52 >= 0 && var52 < var581.hei) {
                                        if (var574 >= 0 && var574 < var581.wid && var52 >= 0 && var52 < var581.hei) {
                                            wid14 = var581.wid;
                                            var603 = var581.collisions[var574 + var52 * var581.wid] & 1 != 0;
                                        } else {
                                            var603 = true;
                                        }
                                        if (var603) {
                                            wid15 = var581.wid;
                                            if (var581.collisions[var574 + var52 * var581.wid] & 4 == 0) {
                                                if (this._level == null) {
                                                    var617 = null;
                                                } else {
                                                    var617 = this._level.map;
                                                }
                                                if (var574 >= 0 && var574 < var617.wid && var52 >= 0 && var52 < var617.hei) {
                                                    if (var617.collisions[var574 + var52 * var617.wid] & 8 != 0) {
                                                        if (var574 < 0 || var574 >= var617.wid || var52 + 1 < 0 || var52 + 1 >= var617.hei || var617.collisions[var574 + (var52 + 1) * var617.wid] & 1 != 0) {
                                                            var672 = var574 >= 0 && var574 < var617.wid && var52 - 1 >= 0 && var52 - 1 < var617.hei && var617.collisions[var574 + (var52 - 1) * var617.wid] & 512 != 0;
                                                        } else {
                                                            var672 = true;
                                                        }
                                                    } else {
                                                        var672 = false;
                                                    }
                                                } else {
                                                    var672 = false;
                                                }
                                            } else {
                                                var672 = true;
                                            }
                                        } else {
                                            var672 = true;
                                        }
                                    } else {
                                        if (this._level == null) {
                                            var617 = null;
                                        } else {
                                            var617 = this._level.map;
                                        }
                                        if (var574 >= 0 && var574 < var617.wid && var52 >= 0 && var52 < var617.hei) {
                                            if (var617.collisions[var574 + var52 * var617.wid] & 8 != 0) {
                                                if (var574 < 0 || var574 >= var617.wid || var52 + 1 < 0 || var52 + 1 >= var617.hei || var617.collisions[var574 + (var52 + 1) * var617.wid] & 1 != 0) {
                                                    var672 = var574 >= 0 && var574 < var617.wid && var52 - 1 >= 0 && var52 - 1 < var617.hei && var617.collisions[var574 + (var52 - 1) * var617.wid] & 512 != 0;
                                                } else {
                                                    var672 = true;
                                                }
                                            } else {
                                                var672 = false;
                                            }
                                        } else {
                                            var672 = false;
                                        }
                                    }
                                    if (!var672) {
                                        if (null != null) {
                                            if (this._level == null) {
                                                var674 = null;
                                            } else {
                                                var674 = this._level.map;
                                            }
                                            var676 = cast(null, Int);
                                            wid16 = var674.wid;
                                            var679 = var574 + var52 * var674.wid;
                                            if (var679 >= var674.fastSpots.length) {
                                                var579 = false;
                                            } else {
                                                fastSpots5 = cast var674.fastSpots;
                                                var685 = var674.fastSpots[var679];
                                                if (var685 != null) {
                                                    if (var676 > 31) {
                                                        var689 = var685.high;
                                                    } else {
                                                        var689 = var685.low;
                                                    }
                                                    var694 = var689 & 1 << var676 != 0;
                                                } else {
                                                    var694 = false;
                                                }
                                                var579 = var694;
                                            }
                                        } else {
                                            var579 = false;
                                        }
                                    } else {
                                        var579 = true;
                                    }
                                }
                                if (!var579) {
                                    var48 = false;
                                    break;
                                }
                                var698 = var450 - var447;
                                var450 = var698;
                                if (var698 < 0) {
                                    var52 += var53;
                                    var450 += var445;
                                }
                            }
                        }
                        var433 = var48;
                    }
                    var703 = !var433;
                } else {
                    var703 = false;
                }
                if (var703) {
                    chooserAll9 = cast chooser.all;
                    chooser.all[var169].out = true;
                }
            }
            chooserElementsCount4 = chooser.elementsCount;
            for (var713 in 0...chooserElementsCount4) {
                chooserAll10 = cast chooser.all;
                if (!chooser.all[var713].out) {
                    chooserAll11 = cast chooser.all;
                    var722 = chooser.all[var713];
                    item8 = var722.item;
                    item9 = var722.item;
                    x3 = item9.x;
                    var730 = jumpOrigin.cx - item9.x;
                    y4 = item9.y;
                    var734 = jumpOrigin.cy - item9.y;
                    chooserAll12 = cast chooser.all;
                    var737 = chooser.all[var713];
                    var737.score += -Math.sqrt(var730 * var730 + var734 * var734);
                }
            }
            chooserElementsCount5 = chooser.elementsCount;
            for (var746 in 0...chooserElementsCount5) {
                chooserAll13 = cast chooser.all;
                if (!chooser.all[var746].out) {
                    chooserAll14 = cast chooser.all;
                    var755 = chooser.all[var746];
                    item10 = var755.item;
                    var755.item;
                    chooserAll15 = cast chooser.all;
                    var762 = chooser.all[var746];
                    var762.score += Math.random() * 5.0;
                }
            }
            jumpChoices.push({ jumpOrigin: jumpOrigin, jumpDest: chooser.getBest() });
        }
        var chooser1: tool.DecisionHelper = new tool.DecisionHelper((cast jumpChoices : Array<Dynamic>));
        if (this.aTarget.get_pf() == pf) {
            var chooser1ElementsCount: Int = chooser1.elementsCount;
            for (var778 in 0...chooser1ElementsCount) {
                chooser1All = cast chooser1.all;
                if (!chooser1.all[var778].out) {
                    chooser1All2 = cast chooser1.all;
                    var787 = chooser1.all[var778];
                    item11 = var787.item;
                    item12 = var787.item;
                    jumpOrigin2 = item12.jumpOrigin;
                    jumpOriginCx = item12.jumpOrigin.cx;
                    aTarget3 = this.aTarget;
                    var795 = jumpOriginCx - this.aTarget.cx;
                    aTarget4 = this.aTarget;
                    chooser1All3 = cast chooser1.all;
                    var799 = chooser1.all[var778];
                    score2 = var799.score;
                    var804 = (var795 < -1 ? -1 : (var795 > 1 ? 1 : var795));
                    if (aTarget4 == null) {
                        var806 = this.dir;
                    } else {
                        cx3 = this.cx;
                        cx4 = this.cx;
                        xr2 = this.xr;
                        var810 = cx4 + this.xr;
                        cx5 = aTarget4.cx;
                        cx6 = aTarget4.cx;
                        xr3 = aTarget4.xr;
                        var806 = ((cx6 + aTarget4.xr) * 24.0 < var810 * 24.0 ? -1 : 1);
                    }
                    var799.score = score2 + (var804 == var806 ? -100.0 : 0.0);
                }
            }
            var chooser1ElementsCount2: Int = chooser1.elementsCount;
            for (var823 in 0...chooser1ElementsCount2) {
                chooser1All4 = cast chooser1.all;
                if (!chooser1.all[var823].out) {
                    chooser1All5 = cast chooser1.all;
                    var832 = chooser1.all[var823];
                    item13 = var832.item;
                    item14 = var832.item;
                    jumpOrigin3 = item14.jumpOrigin;
                    jumpOriginCx2 = item14.jumpOrigin.cx;
                    cx7 = this.cx;
                    var840 = jumpOriginCx2 - this.cx;
                    aTarget5 = this.aTarget;
                    chooser1All6 = cast chooser1.all;
                    var844 = chooser1.all[var823];
                    score3 = var844.score;
                    var849 = (var840 < -1 ? -1 : (var840 > 1 ? 1 : var840));
                    if (aTarget5 == null) {
                        var851 = this.dir;
                    } else {
                        cx8 = this.cx;
                        cx9 = this.cx;
                        xr4 = this.xr;
                        var855 = cx9 + this.xr;
                        cx10 = aTarget5.cx;
                        cx11 = aTarget5.cx;
                        xr5 = aTarget5.xr;
                        var851 = ((cx11 + aTarget5.xr) * 24.0 < var855 * 24.0 ? -1 : 1);
                    }
                    var844.score = score3 + (var849 == var851 ? -50.0 : 0.0);
                }
            }
        }
        var chooser1ElementsCount3: Int = chooser1.elementsCount;
        for (var868 in 0...chooser1ElementsCount3) {
            chooser1All7 = cast chooser1.all;
            if (!chooser1.all[var868].out) {
                chooser1All8 = cast chooser1.all;
                var877 = chooser1.all[var868];
                item15 = var877.item;
                item16 = var877.item;
                if (item16.jumpDest != null) {
                    jumpOrigin4 = item16.jumpOrigin;
                    jumpOriginCx3 = item16.jumpOrigin.cx;
                    aTarget6 = this.aTarget;
                    var887 = jumpOriginCx3 - this.aTarget.cx;
                    jumpDest2 = item16.jumpDest;
                    jumpDestX = item16.jumpDest.x;
                    aTarget7 = this.aTarget;
                    var892 = jumpDestX - this.aTarget.cx;
                    var899 = (var887 < -1 ? -1 : (var887 > 1 ? 1 : var887)) == (var892 < -1 ? -1 : (var892 > 1 ? 1 : var892));
                } else {
                    var899 = false;
                }
                chooser1All9 = cast chooser1.all;
                var902 = chooser1.all[var868];
                var902.score += (var899 ? 10.0 : 0.0);
            }
        }
        var chooser1ElementsCount4: Int = chooser1.elementsCount;
        for (var910 in 0...chooser1ElementsCount4) {
            chooser1All10 = cast chooser1.all;
            if (!chooser1.all[var910].out) {
                chooser1All11 = cast chooser1.all;
                var919 = chooser1.all[var910];
                score4 = var919.score;
                chooser1All12 = cast chooser1.all;
                var70 = chooser1.all[var910];
                item17 = var70.item;
                var919.score = score4 + ((cast var70.item : { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }).jumpDest == null ? -100.0 : 0.0);
            }
        }
        var chooser1ElementsCount5: Int = chooser1.elementsCount;
        for (var934 in 0...chooser1ElementsCount5) {
            chooser1All13 = cast chooser1.all;
            if (!chooser1.all[var934].out) {
                chooser1All14 = cast chooser1.all;
                var943 = chooser1.all[var934];
                item18 = var943.item;
                var943.item;
                chooser1All15 = cast chooser1.all;
                var950 = chooser1.all[var934];
                var950.score += Math.random();
            }
        }
        this.fleeDestination = chooser1.getBest();
        super.disableRepellingForS(15.0, false);
    }

    public override function fixedUpdate(): Void {
        var var15: Bool;
        super.fixedUpdate();
        if (!super.aiLocked()) {
            var anim: AnimManager = this.spr.get_anim();
            var15 = (anim.destroyed || anim.stack.length <= 0) && anim.spr.frame == anim.spr.totalFrames() - 1;
        } else {
            var15 = false;
        }
        if (var15) {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function behaviourAi(): Void {
        var var4: LevelMap;
        var var33: LevelMap;
        var cx2: Int;
        var var35: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var59: LevelMap;
        var var61: Int;
        var var62: Int;
        var moveGoto: Bool;
        if (this.get_isFleeing()) {
            if (this._level != null) {
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                if (var4 != null) {
                    if (this._level == null) {
                        var33 = null;
                    } else {
                        var33 = this._level.map;
                    }
                    cx2 = this.cx;
                    var35 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var33.wid || var35 < 0 || var35 >= var33.hei || var33.collisions[cx2 + var35 * var33.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var19 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var59 = null;
                                } else {
                                    var59 = this._level.map;
                                }
                                var61 = this.cx;
                                var62 = this.cy;
                                var19 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var59 = null;
                            } else {
                                var59 = this._level.map;
                            }
                            var61 = this.cx;
                            var62 = this.cy;
                            var19 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19) {
            var fleeDestinationJumpOrigin: tool.CPoint = this.fleeDestination.jumpOrigin;
            if (this.cx == fleeDestinationJumpOrigin.cx && this.cy == this.fleeDestination.jumpOrigin.cy && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
                this.teleJump.prepare(null);
            } else {
                moveGoto = this.move.goto(this.fleeDestination.jumpOrigin.cx, this.fleeDestination.jumpOrigin.cy);
                if (!moveGoto) {
                    this.fleeDestination = null;
                }
            }
        } else {
            super.behaviourAi();
        }
        if (this.isInDanger() && this.aTarget != null) {
            this.flee();
        }
    }

    public override function getCLID(): Int {
        return en.mob.BootlegBowman.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var v1: { var x: Int; var y: Int; };
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var var67: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var v1X: Int;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var v1Y: Int;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out15: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var v: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; } = this.fleeDestination;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            if (v.jumpDest != null) {
                fbits = fbits | 1;
            }
            if (v.jumpOrigin != null) {
                fbits = fbits | 2;
            }
            var var25: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var25;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var25);
                @:privateAccess out5.pos += 4;
            }
            if (fbits & 1 != 0) {
                v1 = v.jumpDest;
                if (v1 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var67 = 0 + 1;
                    if (var67 >= 0 && var67 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var67;
                    } else {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var67);
                        @:privateAccess out9.pos += 4;
                    }
                    v1X = v1.x;
                    if (v1X >= 0 && v1X < 128) {
                        out10 = __ctx.out;
                        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                            (@:privateAccess out10.__expand(0));
                        }
                        b8 = (@:privateAccess out10.b);
                        pos8 = (@:privateAccess out10.pos);
                        @:privateAccess out10.pos = pos8 + 1;
                        b8[pos8] = v1X;
                    } else {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b9 = (@:privateAccess out11.b);
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = 128;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                            (@:privateAccess out12.__expand(0));
                        }
                        (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), v1X);
                        @:privateAccess out12.pos += 4;
                    }
                    v1Y = v1.y;
                    if (v1Y >= 0 && v1Y < 128) {
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                            (@:privateAccess out13.__expand(0));
                        }
                        b10 = (@:privateAccess out13.b);
                        pos10 = (@:privateAccess out13.pos);
                        @:privateAccess out13.pos = pos10 + 1;
                        b10[pos10] = v1Y;
                    } else {
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                            (@:privateAccess out14.__expand(0));
                        }
                        b11 = (@:privateAccess out14.b);
                        pos11 = (@:privateAccess out14.pos);
                        @:privateAccess out14.pos = pos11 + 1;
                        b11[pos11] = 128;
                        out15 = __ctx.out;
                        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                            (@:privateAccess out15.__expand(0));
                        }
                        (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), v1Y);
                        @:privateAccess out15.pos += 4;
                    }
                }
            }
            if (fbits & 2 != 0) {
                __ctx.addKnownRef(v.jumpOrigin);
            }
        }
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("fleeDestination");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var var9: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var9.name = "jumpDest";
        var9.opt = true;
        var var11: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var11[0] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PInt };
        var11[1] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PInt };
        var9.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var11));
        var7[0] = var9;
        var7[1] = cast { name: "jumpOrigin", opt: false, type: hxbit.PropTypeDesc.PSerializable("tool.CPoint") };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.BootlegBowman.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.fleeDestination = null;
        this.targetCase = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var37: Int;
        var var39: Int;
        var fbits1: Int;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var48: Int;
        var x: Int;
        var input5: haxe.io.Bytes;
        var inPos5: Int;
        var var15: Int;
        var y: Int;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var25: Int = input2.get(inPos2);
        if (var25 == 128) {
            var25 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var25;
        if (var25 == 0) {
            this.fleeDestination = null;
        } else {
            fbits--;
            var jumpOrigin: tool.CPoint = null;
            var jumpDest: { var x: Int; var y: Int; } = null;
            if (fbits & 1 != 0) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var37 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var39 = input3.get(inPos3);
                if (var39 == 128) {
                    var39 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                fbits1 = var39;
                if (var39 == 0) {
                    jumpDest = null;
                } else {
                    fbits1--;
                    input4 = __ctx.input;
                    inPos4 = __ctx.inPos;
                    var48 = inPos4;
                    __ctx.inPos = inPos4 + 1;
                    x = input4.get(inPos4);
                    if (x == 128) {
                        x = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    input5 = __ctx.input;
                    inPos5 = __ctx.inPos;
                    var15 = inPos5;
                    __ctx.inPos = inPos5 + 1;
                    y = input5.get(inPos5);
                    if (y == 128) {
                        y = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    jumpDest = { x: x, y: y };
                }
            }
            if (fbits & 2 != 0) {
                jumpOrigin = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
            }
            this.fleeDestination = { jumpDest: jumpDest, jumpOrigin: jumpOrigin };
        }
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegBowman.__eclids;
    }

    public static function __anon_27580(inf: __ClosureCtx_12538, this_: Float): Void {
        var var41: Null<Float>;
        var b: en.Bullet;
        var bCx: Int;
        var bCx2: Float;
        var bXr: Float;
        var var46: Float;
        var bCy: Int;
        var bCy2: Float;
        var bYr: Float;
        var var53: Float;
        var bHei: Float;
        var var60: en.mob.BootlegBowman;
        var var30: pr.Level;
        var fx2: Fx;
        var bCx3: Int;
        var bCx4: Float;
        var bXr2: Float;
        var var65: Float;
        var bCy3: Int;
        var bCy4: Float;
        var bYr2: Float;
        var var71: Float;
        var bHei2: Float;
        var var76: Float;
        var var78: en.mob.BootlegBowman;
        var dir2: Int;
        var var92: en.mob.BootlegBowman;
        var var93: pr.Level;
        var fx3: Fx;
        var shootX: Float;
        var shootY: Float;
        var bBdy: Float;
        var var101: Float;
        var bBdx: Float;
        (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).bowAtk.playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_12538.Ctx(__param, _): __param; }).power, null);
        a.onHit = function(this_: Entity, f: Entity) {
        var cdInst: tool.Cooldown.CdInst;
        var fCd: tool.Cooldown = f.cd;
        var bCx: Int = 1690304512 | ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).__uid & 2097151);
        var var23: Float = Math.ffloor(f.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = fCd.fastCheck.get(bCx);
        if (get2 == null || var23 >= get2.frames || !false) {
            if (var23 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    fCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    fCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var23;
                } else {
                    cdInst = new tool.Cooldown.CdInst(bCx, var23);
                    fCd.fastCheck.set(bCx, cdInst);
                    fCd.cdList.push(cdInst);
                }
            }
        }
    };
        var ang: Float = ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).dir == 1 ? 0.0 : 3.14);
        var var40: Int = ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).elite ? 2 : 1);
        for (i in 0...var40) {
            var41 = 0.5;
            if (var41 == null) {
                var41 = 1.0;
            }
            b = new en.Bullet((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }), a, ang, var41, "smallArrow");
            b.init();
            bCx = b.cx;
            bCx2 = b.cx;
            bXr = b.xr;
            var46 = bCx2 + b.xr;
            bCy = b.cy;
            bCy2 = b.cy;
            bYr = b.yr;
            var53 = (bCy2 + b.yr) * 24.0;
            bHei = b.hei;
            b.setPosPixel(var46 * 24.0, var53 - b.hei * 0.5 + i * 22);
            var60 = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; });
            var30 = var60._level;
            fx2 = var60._level.fx;
            bCx3 = b.cx;
            bCx4 = b.cx;
            bXr2 = b.xr;
            var65 = bCx4 + b.xr;
            bCy3 = b.cy;
            bCy4 = b.cy;
            bYr2 = b.yr;
            var71 = bCy4 + b.yr;
            bHei2 = b.hei;
            var76 = b.hei * 0.5;
            var78 = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; });
            dir2 = var78.dir;
            fx2.playAnimOld("shot", var65 * 24.0, var71 * 24.0 - var76, var78.dir, null, null, null);
            b.maxDist = (cast 11) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            b.sprScaleX = b.sprScaleY = 1.0;
            b.canHit = (this_) -> !this_.cd.fastCheck.exists(1690304512 | ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).__uid & 2097151));
            var92 = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; });
            var93 = var92._level;
            fx3 = var92._level.fx;
            shootX = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).get_shootX();
            shootY = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).get_shootY();
            bBdy = b.bdy;
            var101 = b.dy + b.bdy;
            bBdx = b.bdx;
            fx3.shoot(shootX, shootY, Math.atan2(var101, b.dx + b.bdx), 16711680);
        }
    }
}
