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
        this.spr.get_anim().registerStateAnim("bootlegRaise", 12, 0.0, () -> this.hidden);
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
    });
        this.spr.get_anim().registerStateAnim("bootlegRun", 2, null, function(): Bool {
        if (this.isWalking()) {
            return this.get_isFleeing();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("bootlegWalk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null);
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
        this.bowAtk.addFrontRect((11 : Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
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
        this.bowAtk.dynOnExecute = function(__lam0: Float): Void { __anon_27580(__ClosureCtx_12538.Ctx(inf, this), __lam0); };
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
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
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var var9: Null<Float>;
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
        var pf: Platform = super.get_pf();
        if (pf == null) {
            var var5: LevelMap;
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
            var teleJump2: tool.skill.mobSkill.TeleJump;
            teleJump2 = this.teleJump;
            var teleJumpInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            teleJumpInfos = this.teleJump.infos;
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props2 = teleJumpInfos.props;
            var chooser: tool.DecisionHelper;
            chooser = new tool.DecisionHelper((cast Bresenham.getDisc(jumpOrigin.cx, jumpOrigin.cy, Std.int(cast(teleJumpInfos.props.distance, Float))) : Array<Dynamic>));
            var chooserElementsCount: Int;
            chooserElementsCount = chooser.elementsCount;
            for (var87 in 0...chooserElementsCount) {
                var chooserAll: Array<tool.DecisionHelper.DecisionElement>;
                chooserAll = cast chooser.all;
                var var32: Bool;
                if (!chooser.all[var87].out) {
                    var chooserAll2: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll2 = cast chooser.all;
                    var var93: tool.DecisionHelper.DecisionElement;
                    var93 = chooser.all[var87];
                    var item3: Dynamic;
                    item3 = var93.item;
                    var item2: h2d.col.IPoint;
                    item2 = var93.item;
                    var var98: LevelMap;
                    if (this._level == null) {
                        var98 = null;
                    } else {
                        var98 = this._level.map;
                    }
                    var x2: Int;
                    x2 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    var var107: Int;
                    if (x2 >= 0 && x2 < var98.wid && y2 >= 0 && y2 < var98.hei) {
                        var wid2: Int;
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
                    var chooserAll3: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll3 = cast chooser.all;
                    chooser.all[var87].out = true;
                }
            }
            var chooserElementsCount2: Int;
            chooserElementsCount2 = chooser.elementsCount;
            for (var121 in 0...chooserElementsCount2) {
                var chooserAll4: Array<tool.DecisionHelper.DecisionElement>;
                chooserAll4 = cast chooser.all;
                var var160: Bool;
                if (!chooser.all[var121].out) {
                    var chooserAll5: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll5 = cast chooser.all;
                    var var130: tool.DecisionHelper.DecisionElement;
                    var130 = chooser.all[var121];
                    var item4: Dynamic;
                    item4 = var130.item;
                    var item5: h2d.col.IPoint;
                    item5 = var130.item;
                    var var136: LevelMap;
                    if (this._level == null) {
                        var136 = null;
                    } else {
                        var136 = this._level.map;
                    }
                    var wid5: Int;
                    wid5 = var136.wid;
                    var var145: Platform;
                    var145 = var136.platformGrid[item5.x + item5.y * var136.wid];
                    var aTarget2: Entity;
                    aTarget2 = this.aTarget;
                    if (var145 != this.aTarget.get_pf()) {
                        var var9: LevelMap;
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        var wid6: Int;
                        wid6 = var9.wid;
                        var160 = var9.platformGrid[item5.x + item5.y * var9.wid] == pf;
                    } else {
                        var160 = true;
                    }
                } else {
                    var160 = false;
                }
                if (var160) {
                    var chooserAll6: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll6 = cast chooser.all;
                    chooser.all[var121].out = true;
                }
            }
            var chooserElementsCount3: Int;
            chooserElementsCount3 = chooser.elementsCount;
            for (var169 in 0...chooserElementsCount3) {
                var chooserAll7: Array<tool.DecisionHelper.DecisionElement>;
                chooserAll7 = cast chooser.all;
                var var703: Bool;
                if (!chooser.all[var169].out) {
                    var chooserAll8: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll8 = cast chooser.all;
                    var var178: tool.DecisionHelper.DecisionElement;
                    var178 = chooser.all[var169];
                    var item6: Dynamic;
                    item6 = var178.item;
                    var item7: h2d.col.IPoint;
                    item7 = var178.item;
                    var var184: Int;
                    var184 = jumpOrigin.cx;
                    var jumpOriginCy: Int;
                    jumpOriginCy = jumpOrigin.cy;
                    var var187: Int;
                    var187 = jumpOrigin.cy - 1;
                    var var188: Int;
                    var188 = item7.x;
                    var y3: Int;
                    y3 = item7.y;
                    var var191: Int;
                    var191 = item7.y - 1;
                    var var193: LevelMap;
                    if (this._level == null) {
                        var193 = null;
                    } else {
                        var193 = this._level.map;
                    }
                    var var196: Bool;
                    if (var193 == null) {
                        var196 = true;
                    } else {
                        var var198: LevelMap;
                        if (this._level == null) {
                            var198 = null;
                        } else {
                            var198 = this._level.map;
                        }
                        var var232: LevelMap;
                        var var44: Bool;
                        if (var184 >= 0 && var184 < var198.wid && var187 >= 0 && var187 < var198.hei) {
                            var var218: Bool;
                            if (var184 >= 0 && var184 < var198.wid && var187 >= 0 && var187 < var198.hei) {
                                var wid3: Int;
                                wid3 = var198.wid;
                                var218 = var198.collisions[var184 + var187 * var198.wid] & 1 != 0;
                            } else {
                                var218 = true;
                            }
                            if (var218) {
                                var wid7: Int;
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
                                var var286: LevelMap;
                                if (this._level == null) {
                                    var286 = null;
                                } else {
                                    var286 = this._level.map;
                                }
                                var var288: Int;
                                var288 = cast(null, Int);
                                var wid8: Int;
                                wid8 = var286.wid;
                                var var291: Int;
                                var291 = var184 + var187 * var286.wid;
                                if (var291 >= var286.fastSpots.length) {
                                    var196 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var286.fastSpots;
                                    var var46: SpotFlags;
                                    var46 = var286.fastSpots[var291];
                                    var var305: Bool;
                                    if (var46 != null) {
                                        var var300: Int;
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
                    var var430: Bool;
                    if (var196) {
                        var var309: LevelMap;
                        if (this._level == null) {
                            var309 = null;
                        } else {
                            var309 = this._level.map;
                        }
                        var var312: Bool;
                        if (var309 == null) {
                            var312 = true;
                        } else {
                            var var314: LevelMap;
                            if (this._level == null) {
                                var314 = null;
                            } else {
                                var314 = this._level.map;
                            }
                            var var350: LevelMap;
                            var var47: Bool;
                            if (var188 >= 0 && var188 < var314.wid && var191 >= 0 && var191 < var314.hei) {
                                var var336: Bool;
                                if (var188 >= 0 && var188 < var314.wid && var191 >= 0 && var191 < var314.hei) {
                                    var wid9: Int;
                                    wid9 = var314.wid;
                                    var336 = var314.collisions[var188 + var191 * var314.wid] & 1 != 0;
                                } else {
                                    var336 = true;
                                }
                                if (var336) {
                                    var wid10: Int;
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
                                    var var406: LevelMap;
                                    if (this._level == null) {
                                        var406 = null;
                                    } else {
                                        var406 = this._level.map;
                                    }
                                    var var408: Int;
                                    var408 = cast(null, Int);
                                    var wid11: Int;
                                    wid11 = var406.wid;
                                    var var411: Int;
                                    var411 = var188 + var191 * var406.wid;
                                    if (var411 >= var406.fastSpots.length) {
                                        var312 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var406.fastSpots;
                                        var var417: SpotFlags;
                                        var417 = var406.fastSpots[var411];
                                        var var426: Bool;
                                        if (var417 != null) {
                                            var var421: Int;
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
                    var var433: Bool;
                    if (var430) {
                        var433 = false;
                    } else {
                        var var434: Int;
                        var434 = var191 - var187;
                        var var435: Int;
                        var435 = var188 - var184;
                        var var437: Int;
                        var437 = (var434 < 0 ? -var434 : var434);
                        var var439: Int;
                        var439 = (var435 < 0 ? -var435 : var435);
                        var var440: Bool;
                        var440 = var437 > var439;
                        if (var437 > var439) {
                            var var441: Int;
                            var441 = var184;
                            var184 = var187;
                            var187 = var441;
                            var var442: Int;
                            var442 = var188;
                            var188 = var191;
                            var191 = var442;
                        }
                        if (var188 < var184) {
                            var var443: Int;
                            var443 = var184;
                            var184 = var188;
                            var188 = var443;
                            var var444: Int;
                            var444 = var187;
                            var187 = var191;
                            var191 = var444;
                        }
                        var var445: Int;
                        var445 = var188 - var184;
                        var var446: Int;
                        var446 = var191 - var187;
                        var var447: Int;
                        var447 = Math.floor((var191 - var187 < 0 ? -var446 : var446));
                        var var450: Int;
                        var450 = Math.floor(var445 / 2.0);
                        var var52: Int;
                        var52 = var187;
                        var var53: Int;
                        var53 = (var187 < var191 ? 1 : -1);
                        var var48: Bool;
                        var48 = true;
                        if (var440) {
                            var var56: Int;
                            var56 = var188 + 1;
                            for (var451 in var184...var56) {
                                var var453: LevelMap;
                                if (this._level == null) {
                                    var453 = null;
                                } else {
                                    var453 = this._level.map;
                                }
                                var var55: Bool;
                                if (var453 == null) {
                                    var55 = true;
                                } else {
                                    var var456: LevelMap;
                                    if (this._level == null) {
                                        var456 = null;
                                    } else {
                                        var456 = this._level.map;
                                    }
                                    var var489: LevelMap;
                                    var var63: Bool;
                                    if (var52 >= 0 && var52 < var456.wid && var451 >= 0 && var451 < var456.hei) {
                                        var var475: Bool;
                                        if (var52 >= 0 && var52 < var456.wid && var451 >= 0 && var451 < var456.hei) {
                                            var wid4: Int;
                                            wid4 = var456.wid;
                                            var475 = var456.collisions[var52 + var451 * var456.wid] & 1 != 0;
                                        } else {
                                            var475 = true;
                                        }
                                        if (var475) {
                                            var wid12: Int;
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
                                            var var543: LevelMap;
                                            if (this._level == null) {
                                                var543 = null;
                                            } else {
                                                var543 = this._level.map;
                                            }
                                            var var545: Int;
                                            var545 = cast(null, Int);
                                            var wid13: Int;
                                            wid13 = var543.wid;
                                            var var548: Int;
                                            var548 = var52 + var451 * var543.wid;
                                            if (var548 >= var543.fastSpots.length) {
                                                var55 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var543.fastSpots;
                                                var var554: SpotFlags;
                                                var554 = var543.fastSpots[var548];
                                                var var563: Bool;
                                                if (var554 != null) {
                                                    var var558: Int;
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
                                var var567: Int;
                                var567 = var450 - var447;
                                var450 = var567;
                                if (var567 < 0) {
                                    var52 += var53;
                                    var450 += var445;
                                }
                            }
                        } else {
                            var var573: Int;
                            var573 = var188 + 1;
                            for (var574 in var184...var573) {
                                var var576: LevelMap;
                                if (this._level == null) {
                                    var576 = null;
                                } else {
                                    var576 = this._level.map;
                                }
                                var var579: Bool;
                                if (var576 == null) {
                                    var579 = true;
                                } else {
                                    var var581: LevelMap;
                                    if (this._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = this._level.map;
                                    }
                                    var var617: LevelMap;
                                    var var672: Bool;
                                    if (var574 >= 0 && var574 < var581.wid && var52 >= 0 && var52 < var581.hei) {
                                        var var603: Bool;
                                        if (var574 >= 0 && var574 < var581.wid && var52 >= 0 && var52 < var581.hei) {
                                            var wid14: Int;
                                            wid14 = var581.wid;
                                            var603 = var581.collisions[var574 + var52 * var581.wid] & 1 != 0;
                                        } else {
                                            var603 = true;
                                        }
                                        if (var603) {
                                            var wid15: Int;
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
                                            var var674: LevelMap;
                                            if (this._level == null) {
                                                var674 = null;
                                            } else {
                                                var674 = this._level.map;
                                            }
                                            var var676: Int;
                                            var676 = cast(null, Int);
                                            var wid16: Int;
                                            wid16 = var674.wid;
                                            var var679: Int;
                                            var679 = var574 + var52 * var674.wid;
                                            if (var679 >= var674.fastSpots.length) {
                                                var579 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var674.fastSpots;
                                                var var685: SpotFlags;
                                                var685 = var674.fastSpots[var679];
                                                var var694: Bool;
                                                if (var685 != null) {
                                                    var var689: Int;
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
                                var var698: Int;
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
                    var chooserAll9: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll9 = cast chooser.all;
                    chooser.all[var169].out = true;
                }
            }
            var chooserElementsCount4: Int;
            chooserElementsCount4 = chooser.elementsCount;
            for (var713 in 0...chooserElementsCount4) {
                var chooserAll10: Array<tool.DecisionHelper.DecisionElement>;
                chooserAll10 = cast chooser.all;
                if (!chooser.all[var713].out) {
                    var chooserAll11: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll11 = cast chooser.all;
                    var var722: tool.DecisionHelper.DecisionElement;
                    var722 = chooser.all[var713];
                    var item8: Dynamic;
                    item8 = var722.item;
                    var item9: h2d.col.IPoint;
                    item9 = var722.item;
                    var x3: Int;
                    x3 = item9.x;
                    var var730: Float;
                    var730 = jumpOrigin.cx - item9.x;
                    var y4: Int;
                    y4 = item9.y;
                    var var734: Float;
                    var734 = jumpOrigin.cy - item9.y;
                    var chooserAll12: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll12 = cast chooser.all;
                    var var737: tool.DecisionHelper.DecisionElement;
                    var737 = chooser.all[var713];
                    var737.score += -Math.sqrt(var730 * var730 + var734 * var734);
                }
            }
            var chooserElementsCount5: Int;
            chooserElementsCount5 = chooser.elementsCount;
            for (var746 in 0...chooserElementsCount5) {
                var chooserAll13: Array<tool.DecisionHelper.DecisionElement>;
                chooserAll13 = cast chooser.all;
                if (!chooser.all[var746].out) {
                    var chooserAll14: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll14 = cast chooser.all;
                    var var755: tool.DecisionHelper.DecisionElement;
                    var755 = chooser.all[var746];
                    var item10: Dynamic;
                    item10 = var755.item;
                    var755.item;
                    var chooserAll15: Array<tool.DecisionHelper.DecisionElement>;
                    chooserAll15 = cast chooser.all;
                    var var762: tool.DecisionHelper.DecisionElement;
                    var762 = chooser.all[var746];
                    var762.score += Math.random() * 5.0;
                }
            }
            jumpChoices.push({ jumpOrigin: jumpOrigin, jumpDest: chooser.getBest() });
        }
        var chooser1: tool.DecisionHelper = new tool.DecisionHelper((cast jumpChoices : Array<Dynamic>));
        if (this.aTarget.get_pf() == pf) {
            for (var778 in 0...(chooser1.elementsCount)) {
                var chooser1All: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All = cast chooser1.all;
                if (!chooser1.all[var778].out) {
                    var chooser1All2: Array<tool.DecisionHelper.DecisionElement>;
                    chooser1All2 = cast chooser1.all;
                    var var787: tool.DecisionHelper.DecisionElement;
                    var787 = chooser1.all[var778];
                    var item11: Dynamic;
                    item11 = var787.item;
                    var item12: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
                    item12 = var787.item;
                    var jumpOrigin2: tool.CPoint;
                    jumpOrigin2 = item12.jumpOrigin;
                    var jumpOriginCx: Int;
                    jumpOriginCx = item12.jumpOrigin.cx;
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var795: Int;
                    var795 = jumpOriginCx - this.aTarget.cx;
                    var aTarget4: Entity;
                    aTarget4 = this.aTarget;
                    var chooser1All3: Array<tool.DecisionHelper.DecisionElement>;
                    chooser1All3 = cast chooser1.all;
                    var var799: tool.DecisionHelper.DecisionElement;
                    var799 = chooser1.all[var778];
                    var score2: Float;
                    score2 = var799.score;
                    var var804: Int;
                    var804 = (var795 < -1 ? -1 : (var795 > 1 ? 1 : var795));
                    var var806: Int;
                    if (aTarget4 == null) {
                        var806 = this.dir;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx4: Float;
                        cx4 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var810: Float;
                        var810 = cx4 + this.xr;
                        var cx5: Int;
                        cx5 = aTarget4.cx;
                        var cx6: Float;
                        cx6 = aTarget4.cx;
                        var xr3: Float;
                        xr3 = aTarget4.xr;
                        var806 = ((cx6 + aTarget4.xr) * 24.0 < var810 * 24.0 ? -1 : 1);
                    }
                    var799.score = score2 + (var804 == var806 ? -100.0 : 0.0);
                }
            }
            for (var823 in 0...(chooser1.elementsCount)) {
                var chooser1All4: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All4 = cast chooser1.all;
                if (!chooser1.all[var823].out) {
                    var chooser1All5: Array<tool.DecisionHelper.DecisionElement>;
                    chooser1All5 = cast chooser1.all;
                    var var832: tool.DecisionHelper.DecisionElement;
                    var832 = chooser1.all[var823];
                    var item13: Dynamic;
                    item13 = var832.item;
                    var item14: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
                    item14 = var832.item;
                    var jumpOrigin3: tool.CPoint;
                    jumpOrigin3 = item14.jumpOrigin;
                    var jumpOriginCx2: Int;
                    jumpOriginCx2 = item14.jumpOrigin.cx;
                    var cx7: Int;
                    cx7 = this.cx;
                    var var840: Int;
                    var840 = jumpOriginCx2 - this.cx;
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var chooser1All6: Array<tool.DecisionHelper.DecisionElement>;
                    chooser1All6 = cast chooser1.all;
                    var var844: tool.DecisionHelper.DecisionElement;
                    var844 = chooser1.all[var823];
                    var score3: Float;
                    score3 = var844.score;
                    var var849: Int;
                    var849 = (var840 < -1 ? -1 : (var840 > 1 ? 1 : var840));
                    var var851: Int;
                    if (aTarget5 == null) {
                        var851 = this.dir;
                    } else {
                        var cx8: Int;
                        cx8 = this.cx;
                        var cx9: Float;
                        cx9 = this.cx;
                        var xr4: Float;
                        xr4 = this.xr;
                        var var855: Float;
                        var855 = cx9 + this.xr;
                        var cx10: Int;
                        cx10 = aTarget5.cx;
                        var cx11: Float;
                        cx11 = aTarget5.cx;
                        var xr5: Float;
                        xr5 = aTarget5.xr;
                        var851 = ((cx11 + aTarget5.xr) * 24.0 < var855 * 24.0 ? -1 : 1);
                    }
                    var844.score = score3 + (var849 == var851 ? -50.0 : 0.0);
                }
            }
        }
        for (var868 in 0...(chooser1.elementsCount)) {
            var chooser1All7: Array<tool.DecisionHelper.DecisionElement>;
            chooser1All7 = cast chooser1.all;
            if (!chooser1.all[var868].out) {
                var chooser1All8: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All8 = cast chooser1.all;
                var var877: tool.DecisionHelper.DecisionElement;
                var877 = chooser1.all[var868];
                var item15: Dynamic;
                item15 = var877.item;
                var item16: { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; };
                item16 = var877.item;
                var var899: Bool;
                if (item16.jumpDest != null) {
                    var jumpOrigin4: tool.CPoint;
                    jumpOrigin4 = item16.jumpOrigin;
                    var jumpOriginCx3: Int;
                    jumpOriginCx3 = item16.jumpOrigin.cx;
                    var aTarget6: Entity;
                    aTarget6 = this.aTarget;
                    var var887: Int;
                    var887 = jumpOriginCx3 - this.aTarget.cx;
                    var jumpDest2: { var x: Int; var y: Int; };
                    jumpDest2 = item16.jumpDest;
                    var jumpDestX: Int;
                    jumpDestX = item16.jumpDest.x;
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    var var892: Int;
                    var892 = jumpDestX - this.aTarget.cx;
                    var899 = (var887 < -1 ? -1 : (var887 > 1 ? 1 : var887)) == (var892 < -1 ? -1 : (var892 > 1 ? 1 : var892));
                } else {
                    var899 = false;
                }
                var chooser1All9: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All9 = cast chooser1.all;
                var var902: tool.DecisionHelper.DecisionElement;
                var902 = chooser1.all[var868];
                var902.score += (var899 ? 10.0 : 0.0);
            }
        }
        for (var910 in 0...(chooser1.elementsCount)) {
            var chooser1All10: Array<tool.DecisionHelper.DecisionElement>;
            chooser1All10 = cast chooser1.all;
            if (!chooser1.all[var910].out) {
                var chooser1All11: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All11 = cast chooser1.all;
                var var919: tool.DecisionHelper.DecisionElement;
                var919 = chooser1.all[var910];
                var score4: Float;
                score4 = var919.score;
                var chooser1All12: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All12 = cast chooser1.all;
                var var70: tool.DecisionHelper.DecisionElement;
                var70 = chooser1.all[var910];
                var item17: Dynamic;
                item17 = var70.item;
                var919.score = score4 + ((cast var70.item : { var jumpDest: { var x: Int; var y: Int; }; var jumpOrigin: tool.CPoint; }).jumpDest == null ? -100.0 : 0.0);
            }
        }
        for (var934 in 0...(chooser1.elementsCount)) {
            var chooser1All13: Array<tool.DecisionHelper.DecisionElement>;
            chooser1All13 = cast chooser1.all;
            if (!chooser1.all[var934].out) {
                var chooser1All14: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All14 = cast chooser1.all;
                var var943: tool.DecisionHelper.DecisionElement;
                var943 = chooser1.all[var934];
                var item18: Dynamic;
                item18 = var943.item;
                var943.item;
                var chooser1All15: Array<tool.DecisionHelper.DecisionElement>;
                chooser1All15 = cast chooser1.all;
                var var950: tool.DecisionHelper.DecisionElement;
                var950 = chooser1.all[var934];
                var950.score += Math.random();
            }
        }
        this.fleeDestination = chooser1.getBest();
        super.disableRepellingForS(15.0, false);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var15: Bool;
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
        var var19: Bool;
        if (this.get_isFleeing()) {
            if (this._level != null) {
                var var4: LevelMap;
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                if (var4 != null) {
                    var var33: LevelMap;
                    if (this._level == null) {
                        var33 = null;
                    } else {
                        var33 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var35: Int;
                    var35 = this.cy + 1;
                    var var59: LevelMap;
                    var var61: Int;
                    var var62: Int;
                    if (cx2 < 0 || cx2 >= var33.wid || var35 < 0 || var35 >= var33.hei || var33.collisions[cx2 + var35 * var33.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var9: LevelMap;
                        if (this._level == null) {
                            var9 = null;
                        } else {
                            var9 = this._level.map;
                        }
                        var groundYr: Float;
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
                var moveGoto: Bool;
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
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var25;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var25);
                @:privateAccess out5.pos += 4;
            }
            if (fbits & 1 != 0) {
                var v1: { var x: Int; var y: Int; };
                v1 = v.jumpDest;
                if (v1 == null) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var var67: Int;
                    var67 = 0 + 1;
                    if (var67 >= 0 && var67 < 128) {
                        var out7: haxe.io.BytesBuffer;
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        var b6: hl.Bytes;
                        b6 = (@:privateAccess out7.b);
                        var pos6: Int;
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var67;
                    } else {
                        var out8: haxe.io.BytesBuffer;
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        var b7: hl.Bytes;
                        b7 = (@:privateAccess out8.b);
                        var pos7: Int;
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        var out9: haxe.io.BytesBuffer;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var67);
                        @:privateAccess out9.pos += 4;
                    }
                    var v1X: Int;
                    v1X = v1.x;
                    if (v1X >= 0 && v1X < 128) {
                        var out10: haxe.io.BytesBuffer;
                        out10 = __ctx.out;
                        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                            (@:privateAccess out10.__expand(0));
                        }
                        var b8: hl.Bytes;
                        b8 = (@:privateAccess out10.b);
                        var pos8: Int;
                        pos8 = (@:privateAccess out10.pos);
                        @:privateAccess out10.pos = pos8 + 1;
                        b8[pos8] = v1X;
                    } else {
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
                        b9[pos9] = 128;
                        var out12: haxe.io.BytesBuffer;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                            (@:privateAccess out12.__expand(0));
                        }
                        (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), v1X);
                        @:privateAccess out12.pos += 4;
                    }
                    var v1Y: Int;
                    v1Y = v1.y;
                    if (v1Y >= 0 && v1Y < 128) {
                        var out13: haxe.io.BytesBuffer;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                            (@:privateAccess out13.__expand(0));
                        }
                        var b10: hl.Bytes;
                        b10 = (@:privateAccess out13.b);
                        var pos10: Int;
                        pos10 = (@:privateAccess out13.pos);
                        @:privateAccess out13.pos = pos10 + 1;
                        b10[pos10] = v1Y;
                    } else {
                        var out14: haxe.io.BytesBuffer;
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                            (@:privateAccess out14.__expand(0));
                        }
                        var b11: hl.Bytes;
                        b11 = (@:privateAccess out14.b);
                        var pos11: Int;
                        pos11 = (@:privateAccess out14.pos);
                        @:privateAccess out14.pos = pos11 + 1;
                        b11[pos11] = 128;
                        var out15: haxe.io.BytesBuffer;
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
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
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
        super.unserialize(__ctx);
        var var25: Int = __ctx.input.get(__ctx.inPos++);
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
            var x: Int;
            var y: Int;
            var jumpDest: { var x: Int; var y: Int; } = null;
            if (fbits & 1 != 0) {
                var var39: Int;
                var39 = __ctx.input.get(__ctx.inPos++);
                if (var39 == 128) {
                    var39 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var fbits1: Int;
                fbits1 = var39;
                if (var39 == 0) {
                    jumpDest = null;
                } else {
                    fbits1--;
                    x = __ctx.input.get(__ctx.inPos++);
                    if (x == 128) {
                        x = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    y = __ctx.input.get(__ctx.inPos++);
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
        (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).bowAtk.playReleaseSfx(null, null, false, 0.0, null);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }), (switch (inf) { case __ClosureCtx_12538.Ctx(__param, _): __param; }).power, null);
        var bCx: Int;
        a.onHit = function(this_: Entity, f: Entity) {
        var fCd: tool.Cooldown = f.cd;
        var bCx: Int = 1690304512 | ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).__uid & 2097151);
        fCd._setF(bCx, f.cd.baseFps, false);
    };
        var ang: Float = ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).dir == 1 ? 0.0 : 3.14);
        var var40: Int = ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).elite ? 2 : 1);
        for (i in 0...var40) {
            var var41: Null<Float>;
            var41 = 0.5;
            if (var41 == null) {
                var41 = 1.0;
            }
            var b: en.Bullet;
            b = new en.Bullet((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }), a, ang, var41, "smallArrow");
            b.init();
            bCx = b.cx;
            var bCx2: Float;
            bCx2 = b.cx;
            var bXr: Float;
            bXr = b.xr;
            var var46: Float;
            var46 = bCx2 + b.xr;
            var bCy: Int;
            bCy = b.cy;
            var bCy2: Float;
            bCy2 = b.cy;
            var bYr: Float;
            bYr = b.yr;
            var var53: Float;
            var53 = (bCy2 + b.yr) * 24.0;
            var bHei: Float;
            bHei = b.hei;
            b.setPosPixel(var46 * 24.0, var53 - b.hei * 0.5 + i * 22);
            var var60: en.mob.BootlegBowman;
            var60 = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; });
            var var30: pr.Level;
            var30 = var60._level;
            var fx2: Fx;
            fx2 = var60._level.fx;
            var bCx3: Int;
            bCx3 = b.cx;
            var bCx4: Float;
            bCx4 = b.cx;
            var bXr2: Float;
            bXr2 = b.xr;
            var var65: Float;
            var65 = bCx4 + b.xr;
            var bCy3: Int;
            bCy3 = b.cy;
            var bCy4: Float;
            bCy4 = b.cy;
            var bYr2: Float;
            bYr2 = b.yr;
            var var71: Float;
            var71 = bCy4 + b.yr;
            var bHei2: Float;
            bHei2 = b.hei;
            var var76: Float;
            var76 = b.hei * 0.5;
            var var78: en.mob.BootlegBowman;
            var78 = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; });
            var dir2: Int;
            dir2 = var78.dir;
            fx2.playAnimOld("shot", var65 * 24.0, var71 * 24.0 - var76, var78.dir, null, null, null);
            b.maxDist = (cast 11) * 2.0 * 24.0;
            b.tail = en.BulletTail.Line(16711680, 1.0, null);
            b.sprScaleX = b.sprScaleY = 1.0;
            b.canHit = (this_) -> !this_.cd.fastCheck.exists(1690304512 | ((switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).__uid & 2097151));
            var var92: en.mob.BootlegBowman;
            var92 = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; });
            var var93: pr.Level;
            var93 = var92._level;
            var fx3: Fx;
            fx3 = var92._level.fx;
            var shootX: Float;
            shootX = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).get_shootX();
            var shootY: Float;
            shootY = (switch (inf) { case __ClosureCtx_12538.Ctx(_, __param): __param; }).get_shootY();
            var bBdy: Float;
            bBdy = b.bdy;
            var var101: Float;
            var101 = b.dy + b.bdy;
            var bBdx: Float;
            bBdx = b.bdx;
            fx3.shoot(shootX, shootY, Math.atan2(var101, b.dx + b.bdx), 16711680);
        }
    }
}
