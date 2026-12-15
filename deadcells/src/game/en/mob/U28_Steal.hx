// This file has been completely decompiled.
package en.mob;

import level.LevelAudio;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

enum __ClosureCtx_14288 {
    Ctx(arg0: en.mob.U28_Steal, arg1: ((Float) -> Void));
}

enum __ClosureCtx_14290 {
    Ctx(arg0: en.mob.U28_Steal, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

class U28_Steal extends en.Mob {
    public static var __eclids: Array<Int> = [17725, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.U28_Steal);

    public var jumpBack: OldSkill;
    public var jumpIn: OldSkill;
    public var runSkl: tool.skill.OldMobSkill;
    public var nextIsJumpBack: Bool;
    public var jumpInDir: Int;
    public var comboHit: Bool;
    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var onGoldPile: Bool;
    public var goldPile: en.inter.PileOfGold;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.onGoldPile = false;
        this.comboHit = false;
        this.jumpInDir = 0;
        this.nextIsJumpBack = false;
        super(lvl, x, y, "U28_Steal", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.U28_Steal {
        var e: en.mob.U28_Steal = new en.mob.U28_Steal(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.getGoldPile();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/guillainThief.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/guillainThief0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fly", 12, null, function(): Bool {
        var get2: LevelMap;
        var var31: LevelMap;
        var arg0Cx: Int;
        var var33: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var56: LevelMap;
        var var58: Int;
        var var59: Int;
        var var80: Array<Dynamic>;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var31 = null;
                } else {
                    var31 = this._level.map;
                }
                arg0Cx = this.cx;
                var33 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var31.wid || var33 < 0 || var33 >= var31.hei || var31.collisions[arg0Cx + var33 * var31.wid] & 1 != 0) {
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
                                var56 = null;
                            } else {
                                var56 = this._level.map;
                            }
                            var58 = this.cx;
                            var59 = this.cy;
                            var18 = var58 >= 0 && var58 < var56.wid && var59 >= 0 && var59 < var56.hei && var56.collisions[var58 + var59 * var56.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var56 = null;
                        } else {
                            var56 = this._level.map;
                        }
                        var58 = this.cx;
                        var59 = this.cy;
                        var18 = var58 >= 0 && var58 < var56.wid && var59 >= 0 && var59 < var56.hei && var56.collisions[var58 + var59 * var56.wid] & 512 != 0;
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
        if (!var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.cd.fastCheck.exists(140509184)) {
            var80 = this.affects[8];
        } else {
            return false;
        }
        return var80.length <= 0;
    });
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
        this.spr.get_anim().registerStateAnim("frisk", 3, 0.8 + Math.random() * 0.3999999999999999, () -> this.onGoldPile);
        this.spr.get_anim().registerStateAnim("run", 2, null, () -> this.cd.fastCheck.exists(1744830464) && this.dx != 0.0, true);
        this.spr.get_anim().registerStateAnim("walk", 1, null, () -> this.isWalking() && this.queuedOldSkill == null, true);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null, true);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("frisk", "idle", "friskIdle", null, null, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "run" && (f == 3 || f == 9)) {
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_steal_step.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.getOldSkillInfos("run").props.height, null, null);
            }
        }
    };
    }

    public function getGoldPile(): Void {
        var cx2: Float;
        var cy2: Float;
        var pileCx: Float;
        var pileCy: Float;
        var lAudio2: LevelAudio;
        var loadCache2: hxd.res.Sound;
        var goldPile2: en.inter.PileOfGold;
        var goldPile3: en.inter.PileOfGold;
        var s: Event;
        for (pile in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43511) : Array<en.inter.PileOfGold>)) {
            cx2 = this.cx;
            cy2 = this.cy;
            pileCx = pile.cx;
            pileCy = pile.cy;
            if (Math.sqrt((cx2 - pileCx) * (cx2 - pileCx) + (cy2 - pileCy) * (cy2 - pileCy)) < 5.0) {
                super.lookAt(pile);
                this.goldPile = pile;
                this.onGoldPile = true;
                lAudio2 = this._level.lAudio;
                loadCache2 = (cast hxd.Res.get_loader().loadCache("sfx/enm/bank_steal_rummage.wav", hxd.res.Sound) : hxd.res.Sound);
                goldPile2 = this.goldPile;
                goldPile3 = this.goldPile;
                s = lAudio2.playEventAt(loadCache2, (goldPile2.cx + goldPile2.xr) * 24.0, (goldPile3.cy + goldPile3.yr) * 24.0 - goldPile3.hei * 0.5, null, null, null);
                s.holdWhile(function(): Bool {
        if (this.onGoldPile) {
            if (this.life > 0) {
                return !this.destroyed;
            }
            return false;
        }
        return false;
    }, true, 0.0, null);
                return;
            }
        }
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Dynamic> {
        var var1: Array<Entity> = ([] : Array<Entity>);
        for (var8 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17725) : Array<en.mob.U28_Steal>)) {
            var1.push(var8);
        }
        return var1;
    };
        var teleJumpExec: ((Float) -> Void) = this.teleJump.dynOnExecute;
        this.teleJump.dynOnExecute = function(__lam0: Float): Void { __anon_28865(__ClosureCtx_14288.Ctx(this, teleJumpExec), __lam0); };
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("run");
        this.runSkl = super.createOldMobSkill(inf);
        this.runSkl.dynOnChargeStart = function() {
        var var9: Int;
        this.cancelChain();
        this.runSkl.playChargeSfx(null, function(): Bool {
        if (this.life > 0 && !this.destroyed && !this.isUnconscious()) {
            return this.cd.fastCheck.exists(1744830464);
        }
        return false;
        }, false, 0.0, null);
        var arg0ATarget: Entity = this.aTarget;
        if (arg0ATarget == null) {
            var9 = this.dir;
        } else {
            var9 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        this.jumpInDir = var9;
        this.spr.get_anim().play("rage", null, null);
        this._level.fx.wakeUp(this);
        this.comboHit = false;
    };
        this.runSkl.dynOnExecute = function(__lam0: Float): Void { __anon_28868(__ClosureCtx_14290.Ctx(this, inf), __lam0); };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc");
        var atkCCJump: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atkCCJump.addFrontCircle(inf1.radius, false, null);
        atkCCJump.canUse = function(): Bool {
        if (!this.cd.fastCheck.exists(1744830464)) {
            return this.cd.fastCheck.exists(140509184);
        }
        return true;
    };
        atkCCJump.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atkCCJump.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA_fly", null, null);
        atkCCJump.playChargeSfx(null, null, false, 0.0, null);
        return;
    };
        atkCCJump.dynOnChargeComplete = () -> {
        var var79: Float;
        var var85: Float;
        var var88: Int;
        var pf: Platform;
        var var96: Float;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1744830464);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(140509184);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        this.spr.get_anim().play("atkA", null, null);
        atkCCJump.playReleaseSfx(null, null, false, 0.0, null);
        var var61: Float = cast(inf1.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var66: Int = (var61 > 0.0 ? 1 : -1);
            var var76: Float = 0.5 + (this.dx + this.bdx + (var61 < 0.0 ? -var61 : var61)) * 5.0;
            if (this.get_pf() == null) {
                var79 = 0.0;
            } else {
                var85 = this.cx + this.xr;
                if (var66 == -1) {
                    var88 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var88 = pf.left + pf.wid - 1 + 1;
                }
                var96 = var85 - var88;
                var79 = (var96 < 0.0 ? -var96 : var96);
            }
            if (var76 < var79) {
                this.bump(var61, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atkCCJump.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        var var136: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var136, false, null);
        return;
    };
        atkCCJump.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (a.isSuccess() && Std.is(inf, en.Hero)) {
            this.stealMoneyToHero(inf, cast(inf1.props.count, Int));
            this.comboHit = true;
            this.nextIsJumpBack = true;
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("ccWithoutRun");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk.addFrontCircle(inf2.radius, false, null);
        atk.canUse = () -> {
        if (!this.cd.fastCheck.exists(1744830464) && !this.cd.fastCheck.exists(140509184)) {
            return atkCCJump.coolDownF == 0.0;
        }
        return false;
    };
        atk.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk.playChargeSfx(null, null, false, 0.0, null);
        this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), this);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var var79: Float;
        var var85: Float;
        var var88: Int;
        var pf: Platform;
        var var96: Float;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1744830464);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(140509184);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        this.spr.get_anim().play("atkA", null, null);
        atk.playReleaseSfx(null, null, false, 0.0, null);
        var var61: Float = cast(inf2.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var66: Int = (var61 > 0.0 ? 1 : -1);
            var var76: Float = 0.5 + (this.dx + this.bdx + (var61 < 0.0 ? -var61 : var61)) * 5.0;
            if (this.get_pf() == null) {
                var79 = 0.0;
            } else {
                var85 = this.cx + this.xr;
                if (var66 == -1) {
                    var88 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var88 = pf.left + pf.wid - 1 + 1;
                }
                var96 = var85 - var88;
                var79 = (var96 < 0.0 ? -var96 : var96);
            }
            if (var76 < var79) {
                this.bump(var61, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        var var136: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var136, false, null);
        return;
    };
        atk.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (a.isSuccess() && Std.is(inf, en.Hero)) {
            this.stealMoneyToHero(inf, cast(inf2.props.count, Int));
            this.comboHit = true;
            this.nextIsJumpBack = true;
        }
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk1.addFrontCircle(inf3.radius, false, null);
        atk1.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atk1.dynOnChargeComplete = () -> {
        var var48: Float;
        var var54: Float;
        var var57: Int;
        var pf: Platform;
        var var65: Float;
        var var31: Float = cast(inf3.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var35: Int = (var31 > 0.0 ? 1 : -1);
            var var45: Float = 0.5 + (this.dx + this.bdx + (var31 < 0.0 ? -var31 : var31)) * 5.0;
            if (this.get_pf() == null) {
                var48 = 0.0;
            } else {
                var54 = this.cx + this.xr;
                if (var35 == -1) {
                    var57 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var57 = pf.left + pf.wid - 1 + 1;
                }
                var65 = var54 - var57;
                var48 = (var65 < 0.0 ? -var65 : var65);
            }
            if (var45 < var48) {
                this.bump(var31, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk1.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        var var100: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(var100, false, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkB", null, null);
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
        if (this.comboHit) {
            a.addTag(10);
        }
        tool.atk.AttackUtils.hit(a, inf);
        if (a.isSuccess() && Std.is(inf, en.Hero)) {
            this.comboHit = true;
            this.stealMoneyToHero(inf, cast(inf3.props.count, Int));
            this.nextIsJumpBack = true;
        }
        return;
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk2.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atk2.addFrontCircle(inf4.radius, false, null);
        atk2.dynOnChargeComplete = () -> {
        var var55: Float;
        var var61: Float;
        var var64: Int;
        var pf: Platform;
        var var72: Float;
        var jumpBackChargeF: Float;
        var cx2: Float;
        var cy2: Float;
        var aTargetCx: Float;
        var aTargetCy: Float;
        var var34: Bool;
        var aTarget2: Entity;
        var jumpBack2: OldSkill;
        var var139: Int;
        var var145: Float;
        this.spr.get_anim().play("atkC", null, null);
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        var var38: Float = cast(inf4.props.bump, Float) * this.dir;
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var42: Int = (var38 > 0.0 ? 1 : -1);
            var var52: Float = 0.5 + (this.dx + this.bdx + (var38 < 0.0 ? -var38 : var38)) * 5.0;
            if (this.get_pf() == null) {
                var55 = 0.0;
            } else {
                var61 = this.cx + this.xr;
                if (var42 == -1) {
                    var64 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var64 = pf.left + pf.wid - 1 + 1;
                }
                var72 = var61 - var64;
                var55 = (var72 < 0.0 ? -var72 : var72);
            }
            if (var52 < var55) {
                this.bump(var38, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk2.getCastSpeed(), null);
        if (this.nextIsJumpBack) {
            if (this.aTarget != null) {
                jumpBackChargeF = this.jumpBack.chargeF;
                if (!(0.0 < jumpBackChargeF)) {
                    cx2 = this.cx;
                    cy2 = this.cy;
                    aTargetCx = this.aTarget.cx;
                    aTargetCy = this.aTarget.cy;
                    var34 = Math.sqrt((cx2 - aTargetCx) * (cx2 - aTargetCx) + (cy2 - aTargetCy) * (cy2 - aTargetCy)) < 6.0;
                } else {
                    var34 = false;
                }
            } else {
                var34 = false;
            }
            if (var34) {
                aTarget2 = this.aTarget;
                jumpBack2 = this.jumpBack;
                if (aTarget2 == null) {
                    var139 = this.dir;
                } else {
                    var145 = this.cx + this.xr;
                    var139 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var145 * 24.0 ? -1 : 1);
                }
                jumpBack2.prepare(-var139);
            }
        }
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var jumpBackChargeF: Float;
        var cx2: Float;
        var cy2: Float;
        var aTargetCx: Float;
        var aTargetCy: Float;
        var var18: Bool;
        var aTarget2: Entity;
        var jumpBack2: OldSkill;
        var var57: Int;
        var var63: Float;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
        if (this.comboHit) {
            a.addTag(7);
            a.addTag(8);
        }
        tool.atk.AttackUtils.hit(a, inf);
        this.comboHit = false;
        if (a.isSuccess() && Std.is(inf, en.Hero)) {
            this.stealMoneyToHero(inf, cast(inf4.props.count, Int));
            if (this.aTarget != null) {
                jumpBackChargeF = this.jumpBack.chargeF;
                if (!(0.0 < jumpBackChargeF)) {
                    cx2 = this.cx;
                    cy2 = this.cy;
                    aTargetCx = this.aTarget.cx;
                    aTargetCy = this.aTarget.cy;
                    var18 = Math.sqrt((cx2 - aTargetCx) * (cx2 - aTargetCx) + (cy2 - aTargetCy) * (cy2 - aTargetCy)) < 6.0;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            if (var18) {
                aTarget2 = this.aTarget;
                jumpBack2 = this.jumpBack;
                if (aTarget2 == null) {
                    var57 = this.dir;
                } else {
                    var63 = this.cx + this.xr;
                    var57 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var63 * 24.0 ? -1 : 1);
                }
                jumpBack2.prepare(-var57);
            }
        }
        return;
    };
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpOut");
        this.jumpBack = new OldSkill(inf5.id, this, (inf) -> {
        var var9: LevelMap;
        var var54: LevelMap;
        var cx2: Int;
        var var60: Int;
        var yr2: Float;
        var var13: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var18: Float;
        var dy2: Float;
        var var95: LevelMap;
        var var99: Int;
        var var101: Int;
        var var23: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.cd.fastCheck.exists(492830720)) {
            if (this._level != null) {
                if (this._level == null) {
                    var9 = null;
                } else {
                    var9 = this._level.map;
                }
                if (var9 != null) {
                    if (this._level == null) {
                        var54 = null;
                    } else {
                        var54 = this._level.map;
                    }
                    cx2 = this.cx;
                    var60 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var54.wid || var60 < 0 || var60 >= var54.hei || var54.collisions[cx2 + var60 * var54.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var13 = null;
                        } else {
                            var13 = this._level.map;
                        }
                        cx3 = this.cx;
                        cy2 = this.cy;
                        var18 = this.xr;
                        var18 = var13.getGroundYr(cx3, cy2, var18, this.yr);
                        if (yr2 >= var18) {
                            dy2 = this.dy;
                            if (dy2 != 0.0) {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var95 = null;
                                    } else {
                                        var95 = this._level.map;
                                    }
                                    var99 = this.cx;
                                    var101 = this.cy;
                                    var23 = var99 >= 0 && var99 < var95.wid && var101 >= 0 && var101 < var95.hei && var95.collisions[var99 + var101 * var95.wid] & 512 != 0;
                                } else {
                                    var23 = false;
                                }
                            } else {
                                var23 = true;
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var95 = null;
                                } else {
                                    var95 = this._level.map;
                                }
                                var99 = this.cx;
                                var101 = this.cy;
                                var23 = var99 >= 0 && var99 < var95.wid && var101 >= 0 && var101 < var95.hei && var95.collisions[var99 + var101 * var95.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var95 = null;
                            } else {
                                var95 = this._level.map;
                            }
                            var99 = this.cx;
                            var101 = this.cy;
                            var23 = var99 >= 0 && var99 < var95.wid && var101 >= 0 && var101 < var95.hei && var95.collisions[var99 + var101 * var95.wid] & 512 != 0;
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
        } else {
            var23 = false;
        }
        if (var23) {
            return;
        }
        this._level.fx.dash(this, cast(this.jumpBack.data, Int), 7628951);
        this.get_mvWalk().cancelJump();
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var jumpBackData: Int = cast(this.jumpBack.data, Int);
        var propsMove: Float = cast(inf5.props.move, Float);
        mvWalk.hJump(jumpBackData * propsMove, cast(inf5.props.height, Float), 3.0 / (cast(inf5.props.move, Float) / 5.0), true);
        this.jumpBack.playReleaseSfx(null, null, false, 0.0, null);
        this.setAffectS(63, 0.6);
        var cd2: tool.Cooldown = this.cd;
        var var161: Float = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(618659840);
        if (get2 == null || !(var161 < get2.frames) || !false) {
            if (var161 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var161;
                } else {
                    cdInst = new tool.Cooldown.CdInst(618659840, var161);
                    cd2.fastCheck.set(618659840, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var188: Float = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(140509184);
        if (get3 == null || !(var188 < get3.frames) || !false) {
            if (var188 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var188;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(140509184, var188);
                    cd3.fastCheck.set(140509184, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.comboHit = false;
        this.nextIsJumpBack = false;
        return;
    });
        this.jumpBack.dynOnChargeComplete = function() {
        var var3: Int;
        if (this.aTarget != null) {
            var arg0ATarget: Entity = this.aTarget;
            if (arg0ATarget == null) {
                var3 = this.dir;
            } else {
                var3 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var19: Int = (var3 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var19) {
                this.onDirChange(var19);
            }
            this.dir = var19;
        }
    };
        this.jumpBack.dynOnInterrupt = function(r: Float) {
        var var4: Int;
        if (this.aTarget != null) {
            var arg0ATarget: Entity = this.aTarget;
            if (arg0ATarget == null) {
                var4 = this.dir;
            } else {
                var4 = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var20: Int = (var4 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var20) {
                this.onDirChange(var20);
            }
            this.dir = var20;
        }
    };
        this.jumpBack.useSoundsFromMob(inf5);
        this.jumpBack.setTimers(inf5.charge, inf5.coolDown, null);
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("jumpIn");
        this.jumpIn = new OldSkill(inf6.id, this, (inf) -> {
        var var16: Int;
        var var50: Float;
        var var15: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1744830464);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.comboHit = false;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var jumpInDir2: Int = this.jumpInDir;
            if (aTarget2 == null) {
                var16 = this.dir;
            } else {
                var50 = this.cx + this.xr;
                var16 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var50 * 24.0 ? -1 : 1);
            }
            var15 = jumpInDir2 != var16 || Math.abs(this.cx - this.aTarget.cx) < 3.5;
        } else {
            var15 = true;
        }
        if (var15) {
            this.jumpIn.interrupt();
            return;
        }
        this.setAffectS(63, 0.6);
        var cd3: tool.Cooldown = this.cd;
        var var80: Float = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(140509184);
        if (get3 == null || !(var80 < get3.frames) || !false) {
            if (var80 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var80;
                } else {
                    cdInst = new tool.Cooldown.CdInst(140509184, var80);
                    cd3.fastCheck.set(140509184, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.dash(this, cast(this.jumpBack.data, Int), 7628951);
        this.get_mvWalk().cancelJump();
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget3: Entity = this.aTarget;
        mvWalk.hJumpTo((aTarget3.cx + aTarget3.xr) * 24.0 + this.aTarget.dx * 144.0, cast(inf6.props.height, Float), cast(inf6.props.move, Float));
        this.jumpIn.playReleaseSfx(null, null, false, 0.0, null);
        return;
    });
        this.jumpIn.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        this.jumpIn.useSoundsFromMob(inf6);
        this.jumpIn.setTimers(inf6.charge, inf6.coolDown, null);
    }

    public override function getMoveSpeedMul(): Float {
        var speedMul: Float = 1.0;
        if (this.cd.fastCheck.exists(1744830464) && super.get_mvWalk().curJump == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            speedMul = cast(this._infos.props.speed, Float);
        } else {
            if (this.aTarget != null) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                speedMul = cast(this._infos.props.speed, Float) / 2.5;
            }
        }
        speedMul = (this.onGoldPile ? 0.0 : speedMul);
        return super.getMoveSpeedMul() * speedMul;
    }

    public function stealMoneyToHero(hero: Entity, count: Int): Void {
        var var31: Float;
        var var54: Int;
        if (hero._level.game.data.money == 0) {
            return;
        }
        var loosedGoldFact: Float = 0.0;
        if (hero._level.game.data.money < count) {
            var31 = count / hero._level.game.data.money;
            loosedGoldFact = var31;
            (cast hero : en.Hero).substractMoney(hero._level.game.data.money);
        } else {
            var31 = 1.0;
            loosedGoldFact = 1.0;
            (cast hero : en.Hero).substractMoney(count);
        }
        if (var31 > 0.0) {
            var aTarget2: Entity = this.aTarget;
            var aTarget3: Entity = this.aTarget;
            var aTarget4: Entity = this.aTarget;
            var fx2: Fx = this._level.fx;
            var var43: Float = aTarget2.cx + aTarget2.xr;
            var var53: Float = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
            if (aTarget4 == null) {
                var54 = this.dir;
            } else {
                var54 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            fx2.hitLooseGold(var43 * 24.0, var53, var54, Std.int(loosedGoldFact * 7.0), Std.int(loosedGoldFact * 20.0));
        }
    }

    public override function behaviourAi(): Void {
        var var8: LevelMap;
        var var108: LevelMap;
        var cx2: Int;
        var var111: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var134: LevelMap;
        var var136: Int;
        var var137: Int;
        var var27: Room;
        var var166: LevelMap;
        var var29: Room;
        var var173: LevelMap;
        var var28: Bool;
        var var21: Float;
        var var32: Float;
        var var33: Bool;
        var var194: Int;
        var var205: LevelMap;
        var var208: LevelMap;
        var cx4: Int;
        var var213: Int;
        var yr3: Float;
        var var233: LevelMap;
        var var40: Bool;
        var var245: LevelMap;
        var var247: Int;
        var var248: Int;
        var var277: LevelMap;
        var var280: LevelMap;
        var cx5: Int;
        var var285: Int;
        var yr4: Float;
        var var305: LevelMap;
        var var42: Bool;
        var var317: LevelMap;
        var var319: Int;
        var var320: Int;
        var viewport2: Viewport;
        var var358: Float;
        var var35: Float;
        var propsNear: Int;
        var var369: Float;
        var var377: Float;
        var var59: Bool;
        var var386: LevelMap;
        var var389: LevelMap;
        var cx6: Int;
        var var394: Int;
        var yr5: Float;
        var var414: LevelMap;
        var var61: Bool;
        var var428: LevelMap;
        var var430: Int;
        var var431: Int;
        var var452: Bool;
        var aTarget5: Entity;
        var var472: Int;
        var var486: Bool;
        var aTarget6: Entity;
        var var68: Bool;
        var var496: LevelMap;
        var cx7: Int;
        var cy2: Int;
        var var528: Bool;
        var var537: Int;
        var var550: Int;
        var var559: Int;
        var var571: Int;
        var var572: Int;
        var var573: Int;
        var var574: Int;
        var var73: Int;
        var var576: LevelMap;
        var var609: LevelMap;
        var var78: Bool;
        var var663: LevelMap;
        var var665: Int;
        var var668: Int;
        var var80: Bool;
        var var81: SpotFlags;
        var var676: Int;
        var var682: LevelMap;
        var var24: LevelMap;
        var var82: Bool;
        var var773: LevelMap;
        var var775: Int;
        var var778: Int;
        var var83: Bool;
        var var783: SpotFlags;
        var var787: Int;
        var var792: Bool;
        var var795: Int;
        var var796: Int;
        var var798: Int;
        var var800: Int;
        var var801: Bool;
        var var802: Int;
        var var803: Int;
        var var804: Int;
        var var805: Int;
        var var807: Int;
        var var811: Int;
        var var87: Int;
        var var88: Int;
        var var812: Bool;
        var var90: Int;
        var var815: LevelMap;
        var wid2: Int;
        var var834: Bool;
        var wid3: Int;
        var var848: LevelMap;
        var var854: Array<Int>;
        var var855: Int;
        var var857: Int;
        var var859: Int;
        var var96: Bool;
        var var902: LevelMap;
        var var904: Int;
        var wid4: Int;
        var var907: Int;
        var var98: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var912: SpotFlags;
        var var916: Int;
        var var922: Int;
        var var928: Int;
        var var931: LevelMap;
        var wid5: Int;
        var var953: Bool;
        var wid6: Int;
        var var967: LevelMap;
        var var973: Array<Int>;
        var var974: Int;
        var var976: Int;
        var var978: Int;
        var var1022: Bool;
        var var1024: LevelMap;
        var var1026: Int;
        var wid7: Int;
        var var1029: Int;
        var var1032: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1035: SpotFlags;
        var var1039: Int;
        var var1045: Int;
        var var1049: Int;
        var var1050: Int;
        var var1051: Int;
        var var1052: Int;
        var var99: ((Int, Int) -> Bool);
        var var1056: Int;
        var var1057: Int;
        var var1059: Int;
        var var1061: Int;
        var var1062: Bool;
        var var1063: Int;
        var var1064: Int;
        var var1065: Int;
        var var1066: Int;
        var var1070: Int;
        var var1074: Int;
        var var1075: Int;
        var var1076: Int;
        var var1077: Bool;
        var var1080: Int;
        var var1082: Bool;
        var var1084: Int;
        var var1090: Int;
        var var1092: Bool;
        var var1094: Int;
        var cx8: Float;
        var cy3: Float;
        var aTargetCx2: Float;
        var aTargetCy: Float;
        var var1120: Bool;
        var var1125: Room;
        var var1127: LevelMap;
        var var1133: Room;
        var var1135: LevelMap;
        var var1139: Bool;
        if (this.cd.fastCheck.exists(73400320) || this.cd.fastCheck.exists(618659840)) {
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
                    var108 = null;
                } else {
                    var108 = this._level.map;
                }
                cx2 = this.cx;
                var111 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var108.wid || var111 < 0 || var111 >= var108.hei || var108.collisions[cx2 + var111 * var108.wid] & 1 != 0) {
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
                                var134 = null;
                            } else {
                                var134 = this._level.map;
                            }
                            var136 = this.cx;
                            var137 = this.cy;
                            var22 = var136 >= 0 && var136 < var134.wid && var137 >= 0 && var137 < var134.hei && var134.collisions[var136 + var137 * var134.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var134 = null;
                        } else {
                            var134 = this._level.map;
                        }
                        var136 = this.cx;
                        var137 = this.cy;
                        var22 = var136 >= 0 && var136 < var134.wid && var137 >= 0 && var137 < var134.hei && var134.collisions[var136 + var137 * var134.wid] & 512 != 0;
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
        if (var22 && this.aTarget != null && this.cd.fastCheck.exists(1744830464) && !this.cd.fastCheck.exists(140509184) && !this.cd.fastCheck.exists(492830720)) {
            if (this._level == null) {
                var27 = null;
            } else {
                if (this._level == null) {
                    var166 = null;
                } else {
                    var166 = this._level.map;
                }
                var27 = var166.getRoomAt(this.cx, this.cy);
            }
            var aTarget2: Entity = this.aTarget;
            if (aTarget2._level == null) {
                var29 = null;
            } else {
                if (aTarget2._level == null) {
                    var173 = null;
                } else {
                    var173 = aTarget2._level.map;
                }
                var29 = var173.getRoomAt(aTarget2.cx, aTarget2.cy);
            }
            var28 = var27 == var29;
        } else {
            var28 = false;
        }
        if (var28) {
            var cx3: Float = this.cx;
            var21 = this.cy;
            var aTargetCx: Float = this.aTarget.cx;
            var32 = this.aTarget.cy;
            var33 = Math.sqrt((cx3 - aTargetCx) * (cx3 - aTargetCx) + (var21 - var32) * (var21 - var32)) < 7.0;
        } else {
            var33 = false;
        }
        if (var33 && Math.abs(this.cx - this.aTarget.cx) > 3.5) {
            var aTarget3: Entity = this.aTarget;
            var jumpIn2: OldSkill = this.jumpIn;
            if (aTarget3 == null) {
                var194 = this.dir;
            } else {
                var194 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            jumpIn2.prepare(var194);
        }
        if (this._level != null) {
            if (this._level == null) {
                var205 = null;
            } else {
                var205 = this._level.map;
            }
            if (var205 != null) {
                if (this._level == null) {
                    var208 = null;
                } else {
                    var208 = this._level.map;
                }
                cx4 = this.cx;
                var213 = this.cy + 1;
                if (cx4 < 0 || cx4 >= var208.wid || var213 < 0 || var213 >= var208.hei || var208.collisions[cx4 + var213 * var208.wid] & 1 != 0) {
                    yr3 = this.yr;
                    if (this._level == null) {
                        var233 = null;
                    } else {
                        var233 = this._level.map;
                    }
                    var21 = var233.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr3 >= var21 && this.dy == 0.0) {
                        var40 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var245 = null;
                            } else {
                                var245 = this._level.map;
                            }
                            var247 = this.cx;
                            var248 = this.cy;
                            var40 = var247 >= 0 && var247 < var245.wid && var248 >= 0 && var248 < var245.hei && var245.collisions[var247 + var248 * var245.wid] & 512 != 0;
                        } else {
                            var40 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var245 = null;
                        } else {
                            var245 = this._level.map;
                        }
                        var247 = this.cx;
                        var248 = this.cy;
                        var40 = var247 >= 0 && var247 < var245.wid && var248 >= 0 && var248 < var245.hei && var245.collisions[var247 + var248 * var245.wid] & 512 != 0;
                    } else {
                        var40 = false;
                    }
                }
            } else {
                var40 = false;
            }
        } else {
            var40 = false;
        }
        if (var40 && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            var aTarget4: Entity = this.aTarget;
            if (aTarget4._level != null) {
                if (aTarget4._level == null) {
                    var277 = null;
                } else {
                    var277 = aTarget4._level.map;
                }
                if (var277 != null) {
                    if (aTarget4._level == null) {
                        var280 = null;
                    } else {
                        var280 = aTarget4._level.map;
                    }
                    cx5 = aTarget4.cx;
                    var285 = aTarget4.cy + 1;
                    if (cx5 < 0 || cx5 >= var280.wid || var285 < 0 || var285 >= var280.hei || var280.collisions[cx5 + var285 * var280.wid] & 1 != 0) {
                        yr4 = aTarget4.yr;
                        if (aTarget4._level == null) {
                            var305 = null;
                        } else {
                            var305 = aTarget4._level.map;
                        }
                        var32 = var305.getGroundYr(aTarget4.cx, aTarget4.cy, aTarget4.xr, aTarget4.yr);
                        if (yr4 >= var32 && aTarget4.dy == 0.0) {
                            var42 = true;
                        } else {
                            if (!aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1) {
                                if (aTarget4._level == null) {
                                    var317 = null;
                                } else {
                                    var317 = aTarget4._level.map;
                                }
                                var319 = aTarget4.cx;
                                var320 = aTarget4.cy;
                                var42 = var319 >= 0 && var319 < var317.wid && var320 >= 0 && var320 < var317.hei && var317.collisions[var319 + var320 * var317.wid] & 512 != 0;
                            } else {
                                var42 = false;
                            }
                        }
                    } else {
                        if (!aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1) {
                            if (aTarget4._level == null) {
                                var317 = null;
                            } else {
                                var317 = aTarget4._level.map;
                            }
                            var319 = aTarget4.cx;
                            var320 = aTarget4.cy;
                            var42 = var319 >= 0 && var319 < var317.wid && var320 >= 0 && var320 < var317.hei && var317.collisions[var319 + var320 * var317.wid] & 512 != 0;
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
        } else {
            var42 = false;
        }
        if (var42 && this.aTarget.get_pf() != super.get_pf() && this._level.game.user.br_hasAggressiveMobs()) {
            this.teleJump.prepare(null);
        }
        if (!this.cd.fastCheck.exists(1744830464) && !this.cd.fastCheck.exists(492830720)) {
            if (pr.Game.ME.curLevel == this._level) {
                if (this._level.viewport != null) {
                    viewport2 = this._level.viewport;
                    var358 = this.cx + this.xr;
                    var35 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    propsNear = Std.int(cast(this._infos.props.near, Float));
                    var369 = var358 * 24.0 - viewport2.x;
                    if (((viewport2.wid >> 1) + propsNear : Float) >= (var369 < 0.0 ? -var369 : var369)) {
                        var377 = var35 - viewport2.y;
                        var59 = (var377 < 0.0 ? -var377 : var377) <= ((viewport2.hei >> 1) + propsNear : Float);
                    } else {
                        var59 = false;
                    }
                } else {
                    var59 = false;
                }
            } else {
                var59 = false;
            }
            if (var59) {
                if (this._level != null) {
                    if (this._level == null) {
                        var386 = null;
                    } else {
                        var386 = this._level.map;
                    }
                    if (var386 != null) {
                        if (this._level == null) {
                            var389 = null;
                        } else {
                            var389 = this._level.map;
                        }
                        cx6 = this.cx;
                        var394 = this.cy + 1;
                        if (cx6 < 0 || cx6 >= var389.wid || var394 < 0 || var394 >= var389.hei || var389.collisions[cx6 + var394 * var389.wid] & 1 != 0) {
                            yr5 = this.yr;
                            if (this._level == null) {
                                var414 = null;
                            } else {
                                var414 = this._level.map;
                            }
                            var35 = var414.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr5 >= var35 && this.dy == 0.0) {
                                var61 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var428 = null;
                                    } else {
                                        var428 = this._level.map;
                                    }
                                    var430 = this.cx;
                                    var431 = this.cy;
                                    var61 = var430 >= 0 && var430 < var428.wid && var431 >= 0 && var431 < var428.hei && var428.collisions[var430 + var431 * var428.wid] & 512 != 0;
                                } else {
                                    var61 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var428 = null;
                                } else {
                                    var428 = this._level.map;
                                }
                                var430 = this.cx;
                                var431 = this.cy;
                                var61 = var430 >= 0 && var430 < var428.wid && var431 >= 0 && var431 < var428.hei && var428.collisions[var430 + var431 * var428.wid] & 512 != 0;
                            } else {
                                var61 = false;
                            }
                        }
                    } else {
                        var61 = false;
                    }
                } else {
                    var61 = false;
                }
            } else {
                var61 = false;
            }
            var452 = var61 && !this.cd.fastCheck.exists(65011712);
        } else {
            var452 = false;
        }
        if (var452) {
            if (!(0.0 < this.runSkl.chargeF)) {
                if (this.affects[8].length <= 0) {
                    if (this.affects[23].length <= 0 && this.aTarget != null) {
                        aTarget5 = this.aTarget;
                        if (aTarget5 == null) {
                            var472 = this.dir;
                        } else {
                            var472 = ((aTarget5.cx + aTarget5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        var486 = var472 == this.dir;
                    } else {
                        var486 = false;
                    }
                } else {
                    var486 = false;
                }
            } else {
                var486 = false;
            }
            if (var486 && this.aTarget.get_pf() == super.get_pf()) {
                aTarget6 = this.aTarget;
                if (!Std.is(aTarget6, en.inter.Door) && !Std.is(aTarget6, en.active.EtheralDoorSocle)) {
                    var68 = false;
                } else {
                    if (this._level == null) {
                        var496 = null;
                    } else {
                        var496 = this._level.map;
                    }
                    cx7 = aTarget6.cx;
                    cy2 = aTarget6.cy;
                    var68 = cx7 < 0 || cx7 >= var496.wid || cy2 < 0 || cy2 >= var496.hei || var496.collisions[cx7 + cy2 * var496.wid] & 1 != 0;
                }
                if (var68) {
                    var528 = super.sightCheckCase(aTarget6.cx - 1, aTarget6.cy, false, null) || super.sightCheckCase(aTarget6.cx + 1, aTarget6.cy, false, null);
                } else {
                    var537 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var550 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var559 = Std.int((aTarget6.cx + aTarget6.xr) * 24.0 / 24.0);
                    var571 = Std.int(((aTarget6.cy + aTarget6.yr) * 24.0 - aTarget6.hei * 0.5) / 24.0);
                    if (null != null) {
                        var572 = var537;
                        var573 = var550;
                        var574 = var559;
                        var73 = var571;
                        if (this._level == null) {
                            var576 = null;
                        } else {
                            var576 = this._level.map;
                        }
                        if (var537 >= 0 && var537 < var576.wid && var550 >= 0 && var550 < var576.hei) {
                            if (var537 < 0 || var537 >= var576.wid || var550 < 0 || var550 >= var576.hei || var576.collisions[var537 + var550 * var576.wid] & 1 != 0 && var576.collisions[var537 + var550 * var576.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var609 = null;
                                    } else {
                                        var609 = this._level.map;
                                    }
                                    if (var537 >= 0 && var537 < var609.wid && var550 >= 0 && var550 < var609.hei) {
                                        if (var609.collisions[var537 + var550 * var609.wid] & 8 != 0) {
                                            if (var537 < 0 || var537 >= var609.wid || var550 + 1 < 0 || var550 + 1 >= var609.hei || var609.collisions[var537 + (var550 + 1) * var609.wid] & 1 != 0) {
                                                var78 = var537 >= 0 && var537 < var609.wid && var550 - 1 >= 0 && var550 - 1 < var609.hei && var609.collisions[var537 + (var550 - 1) * var609.wid] & 512 != 0;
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
                            if (false) {
                                if (this._level == null) {
                                    var609 = null;
                                } else {
                                    var609 = this._level.map;
                                }
                                if (var537 >= 0 && var537 < var609.wid && var550 >= 0 && var550 < var609.hei) {
                                    if (var609.collisions[var537 + var550 * var609.wid] & 8 != 0) {
                                        if (var537 < 0 || var537 >= var609.wid || var550 + 1 < 0 || var550 + 1 >= var609.hei || var609.collisions[var537 + (var550 + 1) * var609.wid] & 1 != 0) {
                                            var78 = var537 >= 0 && var537 < var609.wid && var550 - 1 >= 0 && var550 - 1 < var609.hei && var609.collisions[var537 + (var550 - 1) * var609.wid] & 512 != 0;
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
                                var663 = null;
                            } else {
                                var663 = this._level.map;
                            }
                            var665 = cast(null, Int);
                            var668 = var537 + var550 * var663.wid;
                            if (var668 >= var663.fastSpots.length) {
                                var80 = false;
                            } else {
                                var81 = var663.fastSpots[var668];
                                if (var81 != null) {
                                    if (var665 > 31) {
                                        var676 = var81.high;
                                    } else {
                                        var676 = var81.low;
                                    }
                                    var80 = var676 & 1 << var665 != 0;
                                } else {
                                    var80 = false;
                                }
                            }
                        } else {
                            var80 = true;
                        }
                        if (var80) {
                            if (this._level == null) {
                                var682 = null;
                            } else {
                                var682 = this._level.map;
                            }
                            if (var559 >= 0 && var559 < var682.wid && var571 >= 0 && var571 < var682.hei) {
                                if (var559 < 0 || var559 >= var682.wid || var571 < 0 || var571 >= var682.hei || var682.collisions[var559 + var571 * var682.wid] & 1 != 0 && var682.collisions[var559 + var571 * var682.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var24 = null;
                                        } else {
                                            var24 = this._level.map;
                                        }
                                        if (var559 >= 0 && var559 < var24.wid && var571 >= 0 && var571 < var24.hei) {
                                            if (var24.collisions[var559 + var571 * var24.wid] & 8 != 0) {
                                                if (var559 < 0 || var559 >= var24.wid || var571 + 1 < 0 || var571 + 1 >= var24.hei || var24.collisions[var559 + (var571 + 1) * var24.wid] & 1 != 0) {
                                                    var82 = var559 >= 0 && var559 < var24.wid && var571 - 1 >= 0 && var571 - 1 < var24.hei && var24.collisions[var559 + (var571 - 1) * var24.wid] & 512 != 0;
                                                } else {
                                                    var82 = true;
                                                }
                                            } else {
                                                var82 = false;
                                            }
                                        } else {
                                            var82 = false;
                                        }
                                    } else {
                                        var82 = false;
                                    }
                                } else {
                                    var82 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var24 = null;
                                    } else {
                                        var24 = this._level.map;
                                    }
                                    if (var559 >= 0 && var559 < var24.wid && var571 >= 0 && var571 < var24.hei) {
                                        if (var24.collisions[var559 + var571 * var24.wid] & 8 != 0) {
                                            if (var559 < 0 || var559 >= var24.wid || var571 + 1 < 0 || var571 + 1 >= var24.hei || var24.collisions[var559 + (var571 + 1) * var24.wid] & 1 != 0) {
                                                var82 = var559 >= 0 && var559 < var24.wid && var571 - 1 >= 0 && var571 - 1 < var24.hei && var24.collisions[var559 + (var571 - 1) * var24.wid] & 512 != 0;
                                            } else {
                                                var82 = true;
                                            }
                                        } else {
                                            var82 = false;
                                        }
                                    } else {
                                        var82 = false;
                                    }
                                } else {
                                    var82 = false;
                                }
                            }
                            if (!var82) {
                                if (this._level == null) {
                                    var773 = null;
                                } else {
                                    var773 = this._level.map;
                                }
                                var775 = cast(null, Int);
                                var778 = var559 + var571 * var773.wid;
                                if (var778 >= var773.fastSpots.length) {
                                    var83 = false;
                                } else {
                                    var783 = var773.fastSpots[var778];
                                    if (var783 != null) {
                                        if (var775 > 31) {
                                            var787 = var783.high;
                                        } else {
                                            var787 = var783.low;
                                        }
                                        var83 = var787 & 1 << var775 != 0;
                                    } else {
                                        var83 = false;
                                    }
                                }
                            } else {
                                var83 = true;
                            }
                            var792 = !var83;
                        } else {
                            var792 = true;
                        }
                        if (var792) {
                            var528 = false;
                        } else {
                            var795 = var571 - var550;
                            var796 = var559 - var537;
                            var798 = (var795 < 0 ? -var795 : var795);
                            var800 = (var796 < 0 ? -var796 : var796);
                            var801 = var798 > var800;
                            if (var798 > var800) {
                                var572 = var550;
                                var573 = var537;
                                var574 = var571;
                                var73 = var559;
                            }
                            if (var574 < var572) {
                                var802 = var572;
                                var572 = var574;
                                var574 = var802;
                                var803 = var573;
                                var573 = var73;
                                var73 = var803;
                            }
                            var804 = var574 - var572;
                            var805 = var73 - var573;
                            var807 = Math.floor((var73 - var573 < 0 ? -var805 : var805));
                            var811 = Math.floor(var804 / 2.0);
                            var87 = var573;
                            var88 = (var573 < var73 ? 1 : -1);
                            var812 = true;
                            if (var801) {
                                var90 = var574 + 1;
                                for (var813 in var572...var90) {
                                    if (this._level == null) {
                                        var815 = null;
                                    } else {
                                        var815 = this._level.map;
                                    }
                                    if (var87 >= 0 && var87 < var815.wid && var813 >= 0 && var813 < var815.hei) {
                                        if (var87 >= 0 && var87 < var815.wid && var813 >= 0 && var813 < var815.hei) {
                                            wid2 = var815.wid;
                                            var834 = var815.collisions[var87 + var813 * var815.wid] & 1 != 0;
                                        } else {
                                            var834 = true;
                                        }
                                        if (var834) {
                                            wid3 = var815.wid;
                                            if (var815.collisions[var87 + var813 * var815.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var848 = null;
                                                    } else {
                                                        var848 = this._level.map;
                                                    }
                                                    if (var87 >= 0 && var87 < var848.wid && var813 >= 0 && var813 < var848.hei) {
                                                        var854 = var848.collisions;
                                                        var855 = var848.wid;
                                                        var857 = var87 + var813 * var855;
                                                        var859 = var854[var857];
                                                        if (var859 & 8 != 0) {
                                                            if (var87 < 0 || var87 >= var848.wid || var813 + 1 < 0 || var813 + 1 >= var848.hei || var848.collisions[var87 + (var813 + 1) * var848.wid] & 1 != 0) {
                                                                var96 = var87 >= 0 && var87 < var848.wid && var813 - 1 >= 0 && var813 - 1 < var848.hei && var848.collisions[var87 + (var813 - 1) * var848.wid] & 512 != 0;
                                                            } else {
                                                                var96 = true;
                                                            }
                                                        } else {
                                                            var96 = false;
                                                        }
                                                    } else {
                                                        var96 = false;
                                                    }
                                                } else {
                                                    var96 = false;
                                                }
                                            } else {
                                                var96 = true;
                                            }
                                        } else {
                                            var96 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var848 = null;
                                            } else {
                                                var848 = this._level.map;
                                            }
                                            if (var87 >= 0 && var87 < var848.wid && var813 >= 0 && var813 < var848.hei) {
                                                var854 = var848.collisions;
                                                var855 = var848.wid;
                                                var857 = var87 + var813 * var855;
                                                var859 = var854[var857];
                                                if (var859 & 8 != 0) {
                                                    if (var87 < 0 || var87 >= var848.wid || var813 + 1 < 0 || var813 + 1 >= var848.hei || var848.collisions[var87 + (var813 + 1) * var848.wid] & 1 != 0) {
                                                        var96 = var87 >= 0 && var87 < var848.wid && var813 - 1 >= 0 && var813 - 1 < var848.hei && var848.collisions[var87 + (var813 - 1) * var848.wid] & 512 != 0;
                                                    } else {
                                                        var96 = true;
                                                    }
                                                } else {
                                                    var96 = false;
                                                }
                                            } else {
                                                var96 = false;
                                            }
                                        } else {
                                            var96 = false;
                                        }
                                    }
                                    if (!var96) {
                                        if (this._level == null) {
                                            var902 = null;
                                        } else {
                                            var902 = this._level.map;
                                        }
                                        var904 = cast(null, Int);
                                        wid4 = var902.wid;
                                        var907 = var87 + var813 * var902.wid;
                                        if (var907 >= var902.fastSpots.length) {
                                            var98 = false;
                                        } else {
                                            fastSpots2 = cast var902.fastSpots;
                                            var912 = var902.fastSpots[var907];
                                            if (var912 != null) {
                                                if (var904 > 31) {
                                                    var916 = var912.high;
                                                } else {
                                                    var916 = var912.low;
                                                }
                                                var98 = var916 & 1 << var904 != 0;
                                            } else {
                                                var98 = false;
                                            }
                                        }
                                    } else {
                                        var98 = true;
                                    }
                                    if (!var98) {
                                        var812 = false;
                                        break;
                                    }
                                    var922 = var811 - var807;
                                    var811 = var922;
                                    if (var922 < 0) {
                                        var87 += var88;
                                        var811 += var804;
                                    }
                                }
                            } else {
                                var928 = var574 + 1;
                                for (var929 in var572...var928) {
                                    if (this._level == null) {
                                        var931 = null;
                                    } else {
                                        var931 = this._level.map;
                                    }
                                    if (var929 >= 0 && var929 < var931.wid && var87 >= 0 && var87 < var931.hei) {
                                        if (var929 >= 0 && var929 < var931.wid && var87 >= 0 && var87 < var931.hei) {
                                            wid5 = var931.wid;
                                            var953 = var931.collisions[var929 + var87 * var931.wid] & 1 != 0;
                                        } else {
                                            var953 = true;
                                        }
                                        if (var953) {
                                            wid6 = var931.wid;
                                            if (var931.collisions[var929 + var87 * var931.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var967 = null;
                                                    } else {
                                                        var967 = this._level.map;
                                                    }
                                                    if (var929 >= 0 && var929 < var967.wid && var87 >= 0 && var87 < var967.hei) {
                                                        var973 = var967.collisions;
                                                        var974 = var967.wid;
                                                        var976 = var929 + var87 * var974;
                                                        var978 = var973[var976];
                                                        if (var978 & 8 != 0) {
                                                            if (var929 < 0 || var929 >= var967.wid || var87 + 1 < 0 || var87 + 1 >= var967.hei || var967.collisions[var929 + (var87 + 1) * var967.wid] & 1 != 0) {
                                                                var1022 = var929 >= 0 && var929 < var967.wid && var87 - 1 >= 0 && var87 - 1 < var967.hei && var967.collisions[var929 + (var87 - 1) * var967.wid] & 512 != 0;
                                                            } else {
                                                                var1022 = true;
                                                            }
                                                        } else {
                                                            var1022 = false;
                                                        }
                                                    } else {
                                                        var1022 = false;
                                                    }
                                                } else {
                                                    var1022 = false;
                                                }
                                            } else {
                                                var1022 = true;
                                            }
                                        } else {
                                            var1022 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var967 = null;
                                            } else {
                                                var967 = this._level.map;
                                            }
                                            if (var929 >= 0 && var929 < var967.wid && var87 >= 0 && var87 < var967.hei) {
                                                var973 = var967.collisions;
                                                var974 = var967.wid;
                                                var976 = var929 + var87 * var974;
                                                var978 = var973[var976];
                                                if (var978 & 8 != 0) {
                                                    if (var929 < 0 || var929 >= var967.wid || var87 + 1 < 0 || var87 + 1 >= var967.hei || var967.collisions[var929 + (var87 + 1) * var967.wid] & 1 != 0) {
                                                        var1022 = var929 >= 0 && var929 < var967.wid && var87 - 1 >= 0 && var87 - 1 < var967.hei && var967.collisions[var929 + (var87 - 1) * var967.wid] & 512 != 0;
                                                    } else {
                                                        var1022 = true;
                                                    }
                                                } else {
                                                    var1022 = false;
                                                }
                                            } else {
                                                var1022 = false;
                                            }
                                        } else {
                                            var1022 = false;
                                        }
                                    }
                                    if (!var1022) {
                                        if (this._level == null) {
                                            var1024 = null;
                                        } else {
                                            var1024 = this._level.map;
                                        }
                                        var1026 = cast(null, Int);
                                        wid7 = var1024.wid;
                                        var1029 = var929 + var87 * var1024.wid;
                                        if (var1029 >= var1024.fastSpots.length) {
                                            var1032 = false;
                                        } else {
                                            fastSpots3 = cast var1024.fastSpots;
                                            var1035 = var1024.fastSpots[var1029];
                                            if (var1035 != null) {
                                                if (var1026 > 31) {
                                                    var1039 = var1035.high;
                                                } else {
                                                    var1039 = var1035.low;
                                                }
                                                var1032 = var1039 & 1 << var1026 != 0;
                                            } else {
                                                var1032 = false;
                                            }
                                        }
                                    } else {
                                        var1032 = true;
                                    }
                                    if (!var1032) {
                                        var812 = false;
                                        break;
                                    }
                                    var1045 = var811 - var807;
                                    var811 = var1045;
                                    if (var1045 < 0) {
                                        var87 += var88;
                                        var811 += var804;
                                    }
                                }
                            }
                            var528 = var812;
                        }
                    } else {
                        var1049 = var537;
                        var1050 = var550;
                        var1051 = var559;
                        var1052 = var571;
                        if (false) {
                            var99 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var99 = this.isPositionEmpty;
                        }
                        if (var99(var537, var550) && var99(var559, var571)) {
                            var1056 = var571 - var550;
                            var1057 = var559 - var537;
                            var1059 = (var1056 < 0 ? -var1056 : var1056);
                            var1061 = (var1057 < 0 ? -var1057 : var1057);
                            var1062 = var1059 > var1061;
                            if (var1059 > var1061) {
                                var1049 = var550;
                                var1050 = var537;
                                var1051 = var571;
                                var1052 = var559;
                            }
                            if (var1051 < var1049) {
                                var1063 = var1049;
                                var1049 = var1051;
                                var1051 = var1063;
                                var1064 = var1050;
                                var1050 = var1052;
                                var1052 = var1064;
                            }
                            var1065 = var1051 - var1049;
                            var1066 = var1052 - var1050;
                            var1070 = Math.floor((var1052 - var1050 < 0 ? -var1066 : var1066));
                            var1074 = Math.floor(var1065 / 2.0);
                            var1075 = var1050;
                            var1076 = (var1050 < var1052 ? 1 : -1);
                            var1077 = true;
                            if (var1062) {
                                var1080 = var1051 + 1;
                                for (var1081 in var1049...var1080) {
                                    var1082 = var99(var1075, var1081);
                                    if (!var1082) {
                                        var1077 = false;
                                        break;
                                    }
                                    var1084 = var1074 - var1070;
                                    var1074 = var1084;
                                    if (var1084 < 0) {
                                        var1075 += var1076;
                                        var1074 += var1065;
                                    }
                                }
                            } else {
                                var1090 = var1051 + 1;
                                for (var1091 in var1049...var1090) {
                                    var1092 = var99(var1091, var1075);
                                    if (!var1092) {
                                        var1077 = false;
                                        break;
                                    }
                                    var1094 = var1074 - var1070;
                                    var1074 = var1094;
                                    if (var1094 < 0) {
                                        var1075 += var1076;
                                        var1074 += var1065;
                                    }
                                }
                            }
                            var528 = var1077;
                        } else {
                            var528 = false;
                        }
                    }
                }
            } else {
                var528 = false;
            }
            if (var528 && this.aTarget.canBeDetected()) {
                cx8 = this.cx;
                cy3 = this.cy;
                aTargetCx2 = this.aTarget.cx;
                aTargetCy = this.aTarget.cy;
                var1120 = Math.sqrt((cx8 - aTargetCx2) * (cx8 - aTargetCx2) + (cy3 - aTargetCy) * (cy3 - aTargetCy)) > 7.5;
            } else {
                var1120 = false;
            }
        } else {
            var1120 = false;
        }
        if (var1120 && this.aTarget != null) {
            if (this._level == null) {
                var1125 = null;
            } else {
                if (this._level == null) {
                    var1127 = null;
                } else {
                    var1127 = this._level.map;
                }
                var1125 = var1127.getRoomAt(this.cx, this.cy);
            }
            var aTarget7: Entity = this.aTarget;
            if (aTarget7._level == null) {
                var1133 = null;
            } else {
                if (aTarget7._level == null) {
                    var1135 = null;
                } else {
                    var1135 = aTarget7._level.map;
                }
                var1133 = var1135.getRoomAt(aTarget7.cx, aTarget7.cy);
            }
            var1139 = var1125 == var1133;
        } else {
            var1139 = false;
        }
        if (var1139) {
            this.runSkl.prepare(null);
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(73400320);
        }
        return false;
    }

    public override function postUpdate(): Void {
        var var19: Int;
        var var7: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(140509184) && this.cd.fastCheck.exists(1744830464) && this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            if (aTarget2 == null) {
                var19 = this.dir;
            } else {
                var19 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var7 = var19 != this.dir;
        } else {
            var7 = false;
        }
        if (var7 && !this.cd.fastCheck.exists(492830720)) {
            this.cancelChain();
            this.jumpIn.interrupt();
        }
        this.teleJump.updateJump();
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var98: Int;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(316669952);
        if (get2 == null || !(var30 < get2.frames) || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(316669952, var30);
                    cd2.fastCheck.set(316669952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.onGoldPile && !this.cd.fastCheck.exists(1746927616)) {
            var cd3: tool.Cooldown = this.cd;
            var var62: Float = Math.ffloor((0.3 + (0.1 + Math.random() * 0.19999999999999998)) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1746927616);
            if (get3 == null || !(var62 < get3.frames) || !false) {
                if (var62 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var62;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1746927616, var62);
                        cd3.fastCheck.set(1746927616, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var goldPile2: en.inter.PileOfGold = this.goldPile;
            var goldPile3: en.inter.PileOfGold = this.goldPile;
            var goldPile4: Entity = this.goldPile;
            var fx2: Fx = this._level.fx;
            var var85: Float = goldPile2.cx + goldPile2.xr;
            var var97: Float = (goldPile3.cy + goldPile3.yr) * 24.0 - goldPile3.hei * 0.5;
            if (goldPile4 == null) {
                var98 = this.dir;
            } else {
                var98 = ((goldPile4.cx + goldPile4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            fx2.hitLooseGold(var85 * 24.0, var97, -var98, 5, 10);
        }
        if (this.aTarget != null) {
            if (this.aTarget.affects[48].length > 0 && this.cd.fastCheck.exists(1744830464)) {
                this.cancelChain();
            }
        }
    }

    public override function setAttackTarget(target: Entity): Void {
        super.setAttackTarget(target);
        if (this.onGoldPile) {
            if (this.aTarget != null) {
                super.lookAt(this.aTarget);
            }
            this.onGoldPile = false;
        }
        if (!this.elite) {
            if (target != null && Std.is(target, en.Hero)) {
                super.get_mvWalk().speed = 2.0;
                this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
            } else {
                super.get_mvWalk().speed = 1.0;
                this.spr.get_anim().setStateAnimSpeed("walk", 1.0);
            }
        }
    }

    public override function isFacing(e: Entity): Bool {
        if (this.onGoldPile) {
            return true;
        }
        return super.isFacing(e);
    }

    public override function setNemesisTarget(e: Entity): Void {
        super.setNemesisTarget(e);
        this.onGoldPile = false;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "run") {
            this.move.stop();
        }
    }

    public function cancelChain(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1744830464);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        super.resetQueuedOldSkill();
    }

    public override function onDelayedVolteStart(): Void {
        super.onDelayedVolteStart();
        this.cancelChain();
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
        return en.mob.U28_Steal.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.U28_Steal.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.U28_Steal.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.nextIsJumpBack = false;
        this.jumpInDir = 0;
        this.comboHit = false;
        this.onGoldPile = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }

    public static function __anon_28865(arg0: __ClosureCtx_14288, teleJumpExec: Float): Void {
        (switch (arg0) { case __ClosureCtx_14288.Ctx(__param, _): __param; }).cancelChain();
        (switch (arg0) { case __ClosureCtx_14288.Ctx(__param, _): __param; }).spr.get_anim().play("teleportStart", null, null).stopOnLastFrame();
        (switch (arg0) { case __ClosureCtx_14288.Ctx(_, __param): __param; })(teleJumpExec);
    }

    public static function __anon_28868(arg0: __ClosureCtx_14290, inf: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_14290.Ctx(__param, _): __param; }).cd;
        var var31: Float = Math.ffloor((switch (arg0) { case __ClosureCtx_14290.Ctx(_, __param): __param; }).coolDown * (switch (arg0) { case __ClosureCtx_14290.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1744830464);
        if (get2 == null || !(var31 < get2.frames) || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1744830464, var31);
                    cd2.fastCheck.set(1744830464, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        (switch (arg0) { case __ClosureCtx_14290.Ctx(__param, _): __param; }).runSkl.playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_14290.Ctx(__param, _): __param; })._level.fx.dispShockWave((switch (arg0) { case __ClosureCtx_14290.Ctx(__param, _): __param; }).get_headX(), (switch (arg0) { case __ClosureCtx_14290.Ctx(__param, _): __param; }).get_headY(), 24.0, cast 1, 0.15);
    }
}
