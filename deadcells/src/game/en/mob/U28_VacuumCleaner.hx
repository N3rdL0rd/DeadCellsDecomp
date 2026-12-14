// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

enum __ClosureCtx_14316 {
    Ctx(arg0: haxe.ds.StringMap<Dynamic>, arg1: tool.skill.OldMobSkill, arg2: en.mob.U28_VacuumCleaner);
}

class U28_VacuumCleaner extends en.Mob {
    public static var __eclids: Array<Int> = [40139, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.U28_VacuumCleaner);

    public var state: en.mob.VacuumState;
    public var moneyValue: Int;
    public var upgradeMultiplier: Float;
    public var groundSpikeRange: Float;
    public var spikes: Array<{ var e: HSprite; var s: Float; var t: Float; }>;
    public var light: tool.EntityLight;
    public var tcx: Int;
    public var tcy: Int;
    public var haveSeenHero: Bool;
    public var nextIsTeleport: Bool;
    public var countForTeleport: Int;
    public var sbFx: HSpriteBatch;
    public var fxGoldGorger: SpriteLib;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.countForTeleport = 2;
        this.nextIsTeleport = false;
        this.haveSeenHero = false;
        this.groundSpikeRange = 0.0;
        this.upgradeMultiplier = 1.0;
        this.moneyValue = 0;
        this.state = en.mob.VacuumState.Small;
        super(lvl, x, y, "U28_VacuumCleaner", dmgTier, lifeTier);
        this.tcx = this.tcy = -1;
        this.hei = 48.0;
        this.radius = 16.32;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.U28_VacuumCleaner {
        var e: en.mob.U28_VacuumCleaner = new en.mob.U28_VacuumCleaner(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static function preloadGfx(): SpriteLib {
        Assets.lib.get("atlas/GoldGorgerbig.atlas");
        return Assets.lib.get("atlas/GoldGorgerMiddle.atlas");
    }

    public override function init(): Void {
        super.init();
        this.bumpResistance = 0.0;
        this.spikes = ([] : Array<{ var e: HSprite; var s: Float; var t: Float; }>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.light = super.createLight(cast(this._infos.glowInnerColor, Int), cast 0, cast 8, null);
    }

    public override function initGfx(): Void {
        var var159: Null<Float>;
        if (this.spr == null) {
            super.initGfx();
        }
        this.fxGoldGorger = Assets.tryGetAtlas(DynamicLoadAtlas.FxGoldGorger);
        if (this.fxGoldGorger != null) {
            var fxGoldGorger2: SpriteLib = this.fxGoldGorger;
            if (fxGoldGorger2.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxGoldGorger2.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var var53: Int = Type.enumIndex(this.state);
        switch (var53) {
            case 0:
                var get2: SpriteLib = Assets.lib.get("atlas/GoldGorgerSmall.atlas");
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/GoldGorgerSmall0_n.png", hxd.res.Image) : hxd.res.Image)));
            case 1:
                var get3: SpriteLib = Assets.lib.get("atlas/GoldGorgerMiddle.atlas");
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader2.loadCache("atlas/GoldGorgerMiddle0_n.png", hxd.res.Image) : hxd.res.Image)));
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                super.setGlowColor(cast(this._infos.glowInnerColor, Int), 16768303, null, this.spr);
            case 2:
                var get4: SpriteLib = Assets.lib.get("atlas/GoldGorgerbig.atlas");
                var loader3: hxd.res.Loader = hxd.Res.get_loader();
                super.initSprite(get4, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader3.loadCache("atlas/GoldGorgerbig0_n.png", hxd.res.Image) : hxd.res.Image)));
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                super.setGlowColor(cast(this._infos.glowInnerColor, Int), 16768303, null, this.spr);
        }
        this.spr.get_anim().registerStateAnim("Stun", 11, null, function(): Bool {
        if (this.cd != null) {
            return this.cd.fastCheck.exists(46137344);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("Stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("Fall", 10, null, function(): Bool {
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
    }, true, null);
        this.spr.get_anim().registerStateAnim("Land", 9, null, function(): Bool {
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
    }, true, null);
        var var152: Bool = this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize;
        var anim: AnimManager = this.spr.get_anim();
        if (var152) {
            var159 = cast 1;
        } else {
            var159 = 1.5;
        }
        anim.registerStateAnim("Walk", 1, var159, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, null, true, null);
        if (this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize) {
            this.spr.get_anim().registerTransition("Idle", "LoadAtkA", "IdleLoadAtkA", cast 1, null, null);
            this.spr.get_anim().registerTransition("AtkA", "Idle", "AtkAIdle", cast 1, null, null);
            this.spr.get_anim().registerTransition("AtkB", "Idle", "AtkBIdle", cast 1, null, null);
        }
        if (this.state == en.mob.VacuumState.OofSize) {
            this.spr.get_anim().registerTransition("AtkSpikes", "Idle", "AtkSpikesIdle", cast 1, null, null);
        }
        this.spr.get_anim().registerTransition("Land", "Idle", "Rise", 1.3, null, null);
        en.mob.U28_VacuumCleaner.preloadGfx();
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.elite) {
            return;
        }
        this.elite = true;
        var var42: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) + 1;
        super.setBrutalityTier(var42);
        super.setSurvivalTier(var42);
        super.setTacticTier(var42);
        if (disableEliteSkill) {
            var cd2: tool.Cooldown = this.cd;
            var var8: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0);
            var8 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(102760448);
            if (get2 == null || var8 >= get2.frames || !false) {
                if (var8 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var8;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(102760448, var8);
                        cd2.fastCheck.set(102760448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(102760448);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        this.state = en.mob.VacuumState.OofSize;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var propsPickUpScale: Null<Float> = this._infos.props.pickUpScale;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var dyn: Float = cast(this._infos.props.evolveThreshold[1], Float);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.upgrade(1, Math.ceil(cast(propsPickUpScale, Float) * (dyn - cast(this._infos.props.evolveThreshold[0], Float))), cast 2, true);
        super.setAffectResist(89, 0.5);
        super.setAffectResist(90, 0.5);
        super.setAffectResist(88, 0.5);
        super.setAffectResist(91, 0.5);
        super.createConfLight("Elite");
        super.createLight(16711680, 1.8, cast 10, 0.5);
        if (this.affects[60].length <= 0) {
            this.customStatuses.remove("elite");
            super.refreshIcons();
            this.customStatuses.push("elite");
            super.refreshIcons();
        }
        super.clearNemesisTarget();
        super.setAttackTarget(null);
        super.refreshIcons();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("megaPunchSmall", "FxGoldgorgerSmallAtkA/FxGoldgorgerSmallATKa");
        fxs.set("megaPunchMedium", "FxGoldGorgerMiddleAtkA/FxGoldGorgerMiddleAtkA");
        fxs.set("megaPunchBig", "FxGoldGorgerBigAtkA/FxGoldGorgerBigAtkA");
        fxs.set("comboMedium", "FxGoldGorgerMiddleAtkB/FxGoldGorgerMiddleAtkB");
        fxs.set("comboBig", "FxGoldGorgerBigAtkB/FxGoldGorgerBigAtkB");
        fxs.set("spike", "FxGoldGorgerBigAtkSpikes/FxGoldGorgerBigAtkSpikes");
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("megaPunch");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.fastCheck.exists(471859200);
        var var10: Int = Type.enumIndex(this.state);
        switch (var10) {
            case 0:
                atk.addFrontRect(inf.radius, cast(inf.props.height, Float), null, null, null);
            case 1:
                atk.addFrontRect(inf.radius * 2.1, cast(inf.props.height, Float) * 2.0, null, null, null);
            case 2:
                atk.addFrontRect(inf.radius * 3.0, cast(inf.props.height, Float) * 3.0, null, null, null);
        }
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null, false, 0.0, null);
        var state2: en.mob.VacuumState = this.state;
        if (state2 == en.mob.VacuumState.Small) {
            this.spr.get_anim().play("AtkA", null, null);
        } else {
            this.spr.get_anim().play("LoadAtkA", null, null).loop(null);
        }
        return;
    };
        atk.dynOnAttackAnim = () -> atk.playReleaseSfx(null, null, false, 0.0, null);
        atk.dynOnExecute = (__anon_28898).bind(__ClosureCtx_14316.Ctx(fxs, atk, this), _);
        atk.dynOnChargeComplete = () -> {
        var var46: Float;
        var var52: Float;
        var var55: Int;
        var pf: Platform;
        var var63: Float;
        var var19: OldSkill;
        var var23: tool.skill.OldMobSkill;
        var var29: Float = this.dir * (this.state == en.mob.VacuumState.Small ? 0.2 : 0.4);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var33: Int = (var29 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
            if (this.get_pf() == null) {
                var46 = 0.0;
            } else {
                var52 = this.cx + this.xr;
                if (var33 == -1) {
                    var55 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var55 = pf.left + pf.wid - 1 + 1;
                }
                var63 = var52 - var55;
                var46 = (var63 < 0.0 ? -var63 : var63);
            }
            if (var43 < var46) {
                this.bump(var29, 0.0, true);
            }
        }
        var state2: en.mob.VacuumState = this.state;
        if (state2 != en.mob.VacuumState.Medium) {
            var state3: en.mob.VacuumState = this.state;
            if (state3 == en.mob.VacuumState.OofSize) {
                var19 = this.getOldSkill("megaPunchCombo");
                if (!Std.is(var19, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "megaPunchCombo";
                }
                var23 = Std.downcast(var19, tool.skill.OldMobSkill);
                this.queueAttack(var23, false, null);
                this.resetNextIsTeleport();
            }
        } else {
            var19 = this.getOldSkill("megaPunchCombo");
            if (!Std.is(var19, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "megaPunchCombo";
            }
            var23 = Std.downcast(var19, tool.skill.OldMobSkill);
            this.queueAttack(var23, false, null);
            this.resetNextIsTeleport();
        }
        var state4: en.mob.VacuumState = this.state;
        if (state4 == en.mob.VacuumState.OofSize) {
            var var90: Float = atk.framesToSec(atk.coolDownF) / 2.0;
            var secToFrames2: Float = atk.secToFrames(var90);
            atk.coolDownF = secToFrames2;
            atk.onSetCooldown(secToFrames2);
        }
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        var var7: Int;
        var var25: Float;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var aTarget2: Entity = this.aTarget;
            if (aTarget3 == null) {
                var7 = this.dir;
            } else {
                var25 = this.cx + this.xr;
                var7 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var25 * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast(inf.props.bump, Float);
            aTarget2.bump(var7 * propsBump, 0.0, null);
        }
        tool.atk.AttackUtils.createFromMobAndHit(this, cast(inf.power, Float) * (this.upgradeMultiplier * 0.7), null, this_);
        return;
    };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("megaPunchCombo");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var var81: Int = Type.enumIndex(this.state);
        switch (var81) {
            case 0:
            case 1:
                atk1.addFrontRect(inf1.radius * 2.4, cast(inf1.props.height, Float) * 2.4, null, null, null);
            case 2:
                atk1.addFrontRect(inf1.radius * 3.5, cast(inf1.props.height, Float) * 3.0, null, null, null);
        }
        atk1.dynOnChargeStart = () -> {
        atk1.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("AtkB", null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> atk1.playReleaseSfx(null, null, false, 0.0, null);
        atk1.dynOnChargeComplete = () -> this.resetNextIsTeleport();
        atk1.dynOnExecute = (this_) -> {
        var var3: Int = Type.enumIndex(this.state);
        switch (var3) {
            case 0:
            case 1:
                this._level.viewport.shakeS(0.6, 0.9, 0.35);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("comboMedium"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk1.getCastSpeed());
            case 2:
                this._level.viewport.shakeS(1.6, 1.9, 0.35);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("comboBig"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk1.getCastSpeed());
        }
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var var14: Int;
        var var31: Float;
        tool.atk.AttackUtils.createFromMobAndHit(this, cast(inf1.power, Float) * (this.upgradeMultiplier * 0.7), null, inf);
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var aTarget2: Entity = this.aTarget;
            if (aTarget3 == null) {
                var14 = this.dir;
            } else {
                var31 = this.cx + this.xr;
                var14 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var31 * 24.0 ? -1 : 1);
            }
            var propsBump: Float = cast(inf1.props.bump, Float);
            var var48: Float = var14 * propsBump * (this.upgradeMultiplier * 0.7);
            aTarget2.bump(var48, 0.0, null);
        }
        return;
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addSurroundingCircle(inf2.radius);
        atk2.canUse = () -> !this.moveBlocked();
        atk2.dynOnChargeStart = () -> atk2.playChargeSfx(null, null, false, 0.0, null);
        atk2.dynOnCharging = (r) -> this._level.fx.chargeCaster(this, r, 16745984);
        atk2.dynOnChargeComplete = () -> {
        var var57: Int;
        this.resetNextIsTeleport();
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
        var tcx2: Int = this.tcx;
        if (this.cx < tcx2) {
            var57 = 1;
        } else {
            var tcx3: Int = this.tcx;
            if (tcx3 < this.cx) {
                var57 = -1;
            } else {
                var57 = this.dir;
            }
        }
        var var64: Int = (var57 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var64) {
            this.onDirChange(var64);
        }
        this.dir = var64;
        this.setPosCase(this.tcx, this.tcy, null, null);
        this.interruptRunningEliteSkills();
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        return;
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("groundSpikes");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        var atkPos: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var targetPf: Array<Platform> = ([] : Array<Platform>);
        atk3.addSurroundingCircle(inf3.radius * this.upgradeMultiplier);
        atk3.addFrontRect(cast(inf3.props.range, Int), cast(inf3.props.height, Float), cast 3, null, null);
        this.groundSpikeRange = inf3.radius * this.upgradeMultiplier;
        atk3.dynNeedFacing = () -> false;
        atk3.canUseOn = function(e: Entity): Bool {
        var var10: LevelMap;
        var var36: LevelMap;
        var arg0Cx: Int;
        var var40: Int;
        var arg0Yr: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var64: LevelMap;
        var var66: Int;
        var var67: Int;
        var var97: Bool;
        if (!this.cd.fastCheck.exists(471859200) && this.state == en.mob.VacuumState.OofSize && this.countForTeleport > 0) {
            if (this._level != null) {
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                if (var10 != null) {
                    if (this._level == null) {
                        var36 = null;
                    } else {
                        var36 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    var40 = this.cy + 1;
                    if (arg0Cx < 0 || arg0Cx >= var36.wid || var40 < 0 || var40 >= var36.hei || var36.collisions[arg0Cx + var40 * var36.wid] & 1 != 0) {
                        arg0Yr = this.yr;
                        if (this._level == null) {
                            var13 = null;
                        } else {
                            var13 = this._level.map;
                        }
                        groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (arg0Yr >= groundYr && this.dy == 0.0) {
                            var23 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var64 = null;
                                } else {
                                    var64 = this._level.map;
                                }
                                var66 = this.cx;
                                var67 = this.cy;
                                var23 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var64 = null;
                            } else {
                                var64 = this._level.map;
                            }
                            var66 = this.cx;
                            var67 = this.cy;
                            var23 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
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
        if (var23 && this.get_pf() != null && e.distToGroundCase() < 3.0 && e.get_pf() != null) {
            var arg0Cx2: Float = this.cx;
            var arg0Cy: Float = this.cy;
            var eCx: Float = e.cx;
            var eCy: Float = e.cy;
            var97 = Math.sqrt((arg0Cx2 - eCx) * (arg0Cx2 - eCx) + (arg0Cy - eCy) * (arg0Cy - eCy)) > 3.0;
        } else {
            return false;
        }
        return var97;
    };
        atk3.dynOnChargeStart = () -> {
        var pf: Platform;
        var lMap2: LevelMap;
        var var57: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var72: Int;
        var var75: Int;
        var var90: Bool;
        var var94: Int;
        var left2: Int;
        var pfEndMinDist2: Int;
        var var104: Platform;
        var var105: LevelMap;
        var var112: Int;
        var var113: Int;
        var var29: LevelMap;
        var var137: Int;
        var var140: Int;
        var var155: Bool;
        var var159: Int;
        var var31: Platform;
        var var35: Bool;
        var var36: Float;
        var var37: Float;
        var var38: Float;
        var var39: Float;
        var var188: Bool;
        var var195: Int;
        var aTarget2: Entity;
        var var205: Int;
        var var211: Float;
        var var221: Int;
        var var45: Array<Dynamic>;
        var cPoint: tool.CPoint;
        var pf2: Platform;
        var var236: Array<Dynamic>;
        var aTargetCx: Int;
        var var248: Int;
        var var260: Array<Dynamic>;
        var var265: Array<Dynamic>;
        atk3.playChargeSfx(null, null, false, 0.0, null);
        this.spr.get_anim().play("AtkSpikes", null, null);
        if (this.aTarget != null) {
            if (this.aTarget.get_pf() != null) {
                if (this.get_pf() != null) {
                    pf = this.get_pf();
                    lMap2 = pf.lMap;
                    var57 = pf.left - 1;
                    walkY2 = pf.walkY;
                    if (!(var57 < 0 || var57 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var57 + walkY2 * lMap2.wid] & 1 != 0)) {
                        lMap3 = pf.lMap;
                        var72 = pf.left - 1;
                        var75 = pf.walkY + 1;
                        var90 = !(var72 < 0 || var72 >= lMap3.wid || var75 < 0 || var75 >= lMap3.hei || lMap3.collisions[var72 + var75 * lMap3.wid] & 1 != 0);
                    } else {
                        var90 = false;
                    }
                    if (var90) {
                        var94 = this.cx - 4;
                        left2 = this.get_pf().left;
                        pfEndMinDist2 = this.pfEndMinDist;
                        if (left2 + pfEndMinDist2 >= var94) {
                            if (!this.setDirDelayed(-1)) {
                                var104 = this.get_pf();
                                var105 = var104.lMap;
                                var112 = var104.left + var104.wid - 1 + 1;
                                var113 = var104.walkY;
                                if (!(var112 < 0 || var112 >= var105.wid || var113 < 0 || var113 >= var105.hei || var105.collisions[var112 + var113 * var105.wid] & 1 != 0)) {
                                    var29 = var104.lMap;
                                    var137 = var104.left + var104.wid - 1 + 1;
                                    var140 = var104.walkY + 1;
                                    var155 = !(var137 < 0 || var137 >= var29.wid || var140 < 0 || var140 >= var29.hei || var29.collisions[var137 + var140 * var29.wid] & 1 != 0);
                                } else {
                                    var155 = false;
                                }
                                if (var155) {
                                    var159 = this.cx + 4;
                                    var31 = this.get_pf();
                                    var35 = var159 >= var31.left + var31.wid - 1 - this.pfEndMinDist;
                                } else {
                                    var35 = false;
                                }
                                if (var35 && this.setDirDelayed(1)) {
                                    var36 = this.cx;
                                    var37 = this.cy;
                                    var38 = this.aTarget.cx;
                                    var39 = this.aTarget.cy;
                                    var188 = Math.sqrt((var36 - var38) * (var36 - var38) + (var37 - var39) * (var37 - var39)) > 4.5;
                                } else {
                                    var188 = false;
                                }
                            } else {
                                var188 = true;
                            }
                        } else {
                            var104 = this.get_pf();
                            var105 = var104.lMap;
                            var112 = var104.left + var104.wid - 1 + 1;
                            var113 = var104.walkY;
                            if (!(var112 < 0 || var112 >= var105.wid || var113 < 0 || var113 >= var105.hei || var105.collisions[var112 + var113 * var105.wid] & 1 != 0)) {
                                var29 = var104.lMap;
                                var137 = var104.left + var104.wid - 1 + 1;
                                var140 = var104.walkY + 1;
                                var155 = !(var137 < 0 || var137 >= var29.wid || var140 < 0 || var140 >= var29.hei || var29.collisions[var137 + var140 * var29.wid] & 1 != 0);
                            } else {
                                var155 = false;
                            }
                            if (var155) {
                                var159 = this.cx + 4;
                                var31 = this.get_pf();
                                var35 = var159 >= var31.left + var31.wid - 1 - this.pfEndMinDist;
                            } else {
                                var35 = false;
                            }
                            if (var35 && this.setDirDelayed(1)) {
                                var36 = this.cx;
                                var37 = this.cy;
                                var38 = this.aTarget.cx;
                                var39 = this.aTarget.cy;
                                var188 = Math.sqrt((var36 - var38) * (var36 - var38) + (var37 - var39) * (var37 - var39)) > 4.5;
                            } else {
                                var188 = false;
                            }
                        }
                    } else {
                        var104 = this.get_pf();
                        var105 = var104.lMap;
                        var112 = var104.left + var104.wid - 1 + 1;
                        var113 = var104.walkY;
                        if (!(var112 < 0 || var112 >= var105.wid || var113 < 0 || var113 >= var105.hei || var105.collisions[var112 + var113 * var105.wid] & 1 != 0)) {
                            var29 = var104.lMap;
                            var137 = var104.left + var104.wid - 1 + 1;
                            var140 = var104.walkY + 1;
                            var155 = !(var137 < 0 || var137 >= var29.wid || var140 < 0 || var140 >= var29.hei || var29.collisions[var137 + var140 * var29.wid] & 1 != 0);
                        } else {
                            var155 = false;
                        }
                        if (var155) {
                            var159 = this.cx + 4;
                            var31 = this.get_pf();
                            var35 = var159 >= var31.left + var31.wid - 1 - this.pfEndMinDist;
                        } else {
                            var35 = false;
                        }
                        if (var35 && this.setDirDelayed(1)) {
                            var36 = this.cx;
                            var37 = this.cy;
                            var38 = this.aTarget.cx;
                            var39 = this.aTarget.cy;
                            var188 = Math.sqrt((var36 - var38) * (var36 - var38) + (var37 - var39) * (var37 - var39)) > 4.5;
                        } else {
                            var188 = false;
                        }
                    }
                    if (var188) {
                        var195 = (-this.dir >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != var195) {
                            this.onDirChange(var195);
                        }
                        this.dir = var195;
                    } else {
                        aTarget2 = this.aTarget;
                        if (aTarget2 == null) {
                            var205 = this.dir;
                        } else {
                            var211 = this.cx + this.xr;
                            var205 = ((aTarget2.cx + aTarget2.xr) * 24.0 < var211 * 24.0 ? -1 : 1);
                        }
                        var221 = (var205 >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != var221) {
                            this.onDirChange(var221);
                        }
                        this.dir = var221;
                    }
                    var45 = atkPos;
                    cPoint = new tool.CPoint(0, 0);
                    var45[0] = cPoint;
                    pf2 = this.aTarget.get_pf();
                    var236 = targetPf;
                    var236[0] = pf2;
                    aTargetCx = this.aTarget.cx;
                    var248 = this.aTarget.get_pf().walkY + 1;
                    atkPos[0].cx = aTargetCx;
                    atkPos[0].cy = var248;
                } else {
                    var260 = targetPf;
                    var260[0] = null;
                    var265 = atkPos;
                    var265[0] = null;
                }
            } else {
                var260 = targetPf;
                var260[0] = null;
                var265 = atkPos;
                var265[0] = null;
            }
        } else {
            var260 = targetPf;
            var260[0] = null;
            var265 = atkPos;
            var265[0] = null;
        }
        return;
    };
        atk3.dynOnCharging = (this_) -> {
        var var34: Bool;
        var var90: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var _radius: Int;
        var var131: Int;
        var var45: LevelMap;
        var cy2: Int;
        var var48: LevelMap;
        var var166: Int;
        var var182: Bool;
        var sprFrame: Int = this.spr.frame;
        if (sprFrame == 11) {
            var sprGroupName: String = this.spr.groupName;
            if (sprGroupName == "AtkSpikes") {
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("spike"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk3.getCastSpeed());
            }
        }
        var var28: tool.CPoint = atkPos[0];
        if (var28 != null) {
            var cd2: tool.Cooldown = this.cd;
            var var86: Float = 0.04 * this.cd.baseFps;
            if (cd2.fastCheck.exists(473956352)) {
                var34 = true;
            } else {
                var90 = Math.ffloor(var86 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(473956352);
                if (get2 == null || var90 >= get2.frames || !false) {
                    if (var90 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var90;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(473956352, var90);
                            cd2.fastCheck.set(473956352, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var34 = false;
            }
            if (!var34) {
                _radius = Std.int(cast(inf3.props.width, Float) * (this.upgradeMultiplier * 2.5) / 2.0);
                var131 = atkPos[0].cx + _radius + 1;
                for (tcx in atkPos[0].cx - _radius...var131) {
                    if (this._level == null) {
                        var45 = null;
                    } else {
                        var45 = this._level.map;
                    }
                    cy2 = atkPos[0].cy;
                    if (tcx < 0 || tcx >= var45.wid || cy2 < 0 || cy2 >= var45.hei || var45.collisions[tcx + cy2 * var45.wid] & 1 != 0) {
                        if (this._level == null) {
                            var48 = null;
                        } else {
                            var48 = this._level.map;
                        }
                        var166 = atkPos[0].cy - 1;
                        var182 = !(tcx < 0 || tcx >= var48.wid || var166 < 0 || var166 >= var48.hei || var48.collisions[tcx + var166 * var48.wid] & 1 != 0);
                    } else {
                        var182 = false;
                    }
                    if (var182) {
                        this._level.fx.mushroomAnnounce(tcx * 24, atkPos[0].cy * 24, this_ * 1.5);
                    }
                }
            }
        }
        return;
    };
        atk3.dynOnChargeComplete = () -> {
        var var9: Float;
        var relativeTo2: Entity;
        var var143: Float;
        var relativeTo3: Entity;
        var var41: Bool;
        var var174: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var43: Bool;
        var var234: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var115: Bool;
        var relativeTo8: Entity;
        var var318: Float;
        var relativeTo9: Entity;
        var var343: Bool;
        var var345: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var398: Bool;
        var var400: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var457: Float;
        var relativeTo14: Entity;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var510: Float;
        var var520: Float;
        var var547: Float;
        var relativeTo17: Entity;
        var relativeTo18: Entity;
        var var597: Bool;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var654: Bool;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var a: tool.atk.AttackData;
        var var724: Int;
        var var729: Float;
        var o: tool.Team.TeamIterator;
        var o1: Entity;
        var var52: LevelMap;
        var var749: LevelMap;
        var o1Cx: Int;
        var var754: Int;
        var o1Yr: Float;
        var var54: LevelMap;
        var var800: Bool;
        var var782: LevelMap;
        var var784: Int;
        var var785: Int;
        var pf: Platform;
        var var62: Platform;
        var propsStunTime: Float;
        this.updateNextIsTeleport();
        this._level.viewport.bumpAng(Math.PI / 2.0, 0.6);
        this._level.viewport.shakeS(0.5, 1.5, 0.35);
        var var13: tool.CPoint = atkPos[0];
        if (var13 == null) {
            return;
        }
        pr.Game.ME.curLevel.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_vaccum_ground_release.wav", hxd.res.Sound) : hxd.res.Sound), atkPos[0].cx * 24, atkPos[0].cy * 24, null, null, null);
        var var91: en.mob.U28_VacuumCleaner = this;
        var cx2: Int = atkPos[0].cx;
        var cy2: Int = atkPos[0].cy;
        var var5: Float = cast(inf3.props.width, Float);
        var5 *= this.upgradeMultiplier * 2.5;
        var91.addSpikes(cx2, cy2, var5);
        var aTarget2: Entity = this.aTarget;
        var area: tool.Area = atk3.getArea(1);
        if (aTarget2 != atk3.owner && aTarget2.life > 0 && area != null) {
            if (aTarget2.life > 0 && !aTarget2.destroyed) {
                if (aTarget2.useRectHitbox) {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var9 = area.x;
                        } else {
                            relativeTo2 = area.relativeTo;
                            var9 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (var9 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area.relativeTo == null) {
                                var143 = area.x;
                            } else {
                                relativeTo3 = area.relativeTo;
                                var143 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var41 = var143 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var41 = false;
                        }
                        if (var41) {
                            if (area.relativeTo == null) {
                                var174 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = area.relativeTo;
                                    var174 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    relativeTo5 = area.relativeTo;
                                    var174 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                }
                            }
                            var43 = var174 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var43 = false;
                        }
                        if (var43) {
                            if (area.relativeTo == null) {
                                var234 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = area.relativeTo;
                                    var234 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    relativeTo7 = area.relativeTo;
                                    var234 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                }
                            }
                            var115 = var234 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var115 = false;
                        }
                    } else {
                        if (area.relativeTo == null) {
                            var9 = area.x;
                        } else {
                            relativeTo8 = area.relativeTo;
                            var9 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (var9 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - area.widPx * 0.5) {
                            if (area.relativeTo == null) {
                                var318 = area.x;
                            } else {
                                relativeTo9 = area.relativeTo;
                                var318 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var343 = var318 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + area.widPx * 0.5;
                        } else {
                            var343 = false;
                        }
                        if (var343) {
                            if (area.relativeTo == null) {
                                var345 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = area.relativeTo;
                                    var345 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    relativeTo11 = area.relativeTo;
                                    var345 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                }
                            }
                            var398 = var345 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            var398 = false;
                        }
                        if (var398) {
                            if (area.relativeTo == null) {
                                var400 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = area.relativeTo;
                                    var400 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    relativeTo13 = area.relativeTo;
                                    var400 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                }
                            }
                            var115 = var400 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            var115 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var9 = area.x;
                            var457 = var9;
                        } else {
                            relativeTo14 = area.relativeTo;
                            var9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                            var457 = var9;
                        }
                        if (area.relativeTo == null) {
                            var9 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                relativeTo15 = area.relativeTo;
                                var9 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                relativeTo16 = area.relativeTo;
                                var9 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                            }
                        }
                        var510 = (aTarget2.cx + aTarget2.xr) * 24.0;
                        var520 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                        var115 = (var457 - var510) * (var457 - var510) + (var9 - var520) * (var9 - var520) <= (area.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius);
                    } else {
                        if (area.relativeTo == null) {
                            var547 = area.x;
                        } else {
                            relativeTo17 = area.relativeTo;
                            var547 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var9 = (aTarget2.cx + aTarget2.xr) * 24.0;
                        if (var9 >= var547 - area.widPx * 0.5 - aTarget2.radius * 0.75) {
                            if (area.relativeTo == null) {
                                var9 = area.x;
                            } else {
                                relativeTo18 = area.relativeTo;
                                var9 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var597 = (aTarget2.cx + aTarget2.xr) * 24.0 < var9 + area.widPx * 0.5 + aTarget2.radius * 0.75;
                        } else {
                            var597 = false;
                        }
                        if (var597) {
                            if (area.relativeTo == null) {
                                var9 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = area.relativeTo;
                                    var9 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    relativeTo20 = area.relativeTo;
                                    var9 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            var654 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 >= var9 - area.heiPx * 0.5 - aTarget2.radius * 0.75;
                        } else {
                            var654 = false;
                        }
                        if (var654) {
                            if (area.relativeTo == null) {
                                var9 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = area.relativeTo;
                                    var9 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    relativeTo22 = area.relativeTo;
                                    var9 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                }
                            }
                            var115 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < var9 + area.heiPx * 0.5 + aTarget2.radius * 0.75;
                        } else {
                            var115 = false;
                        }
                    }
                }
            } else {
                var115 = false;
            }
        } else {
            var115 = false;
        }
        if (var115) {
            a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            tool.atk.AttackUtils.hit(a, this.aTarget);
            var aTarget3: Entity = this.aTarget;
            var aTarget4: Entity = this.aTarget;
            if (aTarget3 == null) {
                var724 = this.dir;
            } else {
                var729 = this.cx + this.xr;
                var724 = ((aTarget3.cx + aTarget3.xr) * 24.0 < var729 * 24.0 ? -1 : 1);
            }
            var9 = cast(inf3.props.bump, Float);
            aTarget4.bump(var724 * var9, 0.0, null);
        }
        if (this._team == null) {
            o = null;
        } else {
            var var741: tool.Team = this._team;
            o = var741.opponentsIterator.reset(var741);
        }
        while (o.hasNext()) {
            o1 = o.next();
            if (o1._level != null) {
                if (o1._level == null) {
                    var52 = null;
                } else {
                    var52 = o1._level.map;
                }
                if (var52 != null) {
                    if (o1._level == null) {
                        var749 = null;
                    } else {
                        var749 = o1._level.map;
                    }
                    o1Cx = o1.cx;
                    var754 = o1.cy + 1;
                    if (o1Cx < 0 || o1Cx >= var749.wid || var754 < 0 || var754 >= var749.hei || var749.collisions[o1Cx + var754 * var749.wid] & 1 != 0) {
                        o1Yr = o1.yr;
                        if (o1._level == null) {
                            var54 = null;
                        } else {
                            var54 = o1._level.map;
                        }
                        var9 = o1.xr;
                        var9 = var54.getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr);
                        if (o1Yr >= var9 && o1.dy == 0.0) {
                            var800 = true;
                        } else {
                            if (!o1.ignoreSlopes && Math.abs(o1.dy) < 0.1) {
                                if (o1._level == null) {
                                    var782 = null;
                                } else {
                                    var782 = o1._level.map;
                                }
                                var784 = o1.cx;
                                var785 = o1.cy;
                                var800 = var784 >= 0 && var784 < var782.wid && var785 >= 0 && var785 < var782.hei && var782.collisions[var784 + var785 * var782.wid] & 512 != 0;
                            } else {
                                var800 = false;
                            }
                        }
                    } else {
                        if (!o1.ignoreSlopes && Math.abs(o1.dy) < 0.1) {
                            if (o1._level == null) {
                                var782 = null;
                            } else {
                                var782 = o1._level.map;
                            }
                            var784 = o1.cx;
                            var785 = o1.cy;
                            var800 = var784 >= 0 && var784 < var782.wid && var785 >= 0 && var785 < var782.hei && var782.collisions[var784 + var785 * var782.wid] & 512 != 0;
                        } else {
                            var800 = false;
                        }
                    }
                } else {
                    var800 = false;
                }
            } else {
                var800 = false;
            }
            if (var800) {
                var o1Cx2: Int = o1.cx;
                var var805: tool.CPoint = atkPos[0];
                if (Math.abs(o1Cx2 - var805.cx) < (cast(inf3.props.width, Float) * (this.upgradeMultiplier * 2.5) + 1.0) / 2.0) {
                    pf = o1.get_pf();
                    var62 = targetPf[0];
                    if (pf == var62) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                        a.addTag(7);
                        a.addTag(14);
                        tool.atk.AttackUtils.hit(a, o1);
                        if (a.isSuccess()) {
                            propsStunTime = cast(inf3.props.stunTime, Float);
                            o1.setAffectS(8, propsStunTime, true);
                        }
                    }
                }
            }
        }
        return;
    };
    }

    public function updateNextIsTeleport(): Void {
        var countForTeleport2: Int = this.countForTeleport;
        var var6: Int = (this.countForTeleport > 0 ? 1 : 0);
        this.countForTeleport = countForTeleport2 - var6;
        this.nextIsTeleport = this.countForTeleport == 0;
    }

    public function resetNextIsTeleport(newCount: Int = 2): Void {
        this.countForTeleport = newCount;
        this.nextIsTeleport = false;
    }

    public function teleportTo(x: Int, y: Int): Bool {
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        if (s.isReady() && !super.aiLocked() && !super.isUnconscious()) {
            this.tcx = x;
            this.tcy = y;
            if (this.delayedVolte != null) {
                super.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
        } else {
            this.resetNextIsTeleport();
            return false;
        }
        this.move.stop();
        s.prepare(null);
        return true;
    }

    public function addSpikes(tcx: Int, tcy: Int, width: Float = 1.0): Void {
        var spawnPosX: Float;
        var spawnPosY: Int;
        var var20: LevelMap;
        var var58: Int;
        var var22: Bool;
        var fxGoldGorger2: SpriteLib;
        var var37: ((Int) -> Int);
        var var24: Int;
        var var38: Null<Int>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var ePivot2: SpritePivot;
        var s: Float;
        var n: Int = Std.int((5 + Std.random(2)) * width);
        var radius: Float = 24.0 * width;
        var spawnRangeRadius: Float = radius / 2.0;
        var spawnRange: Float = radius / n;
        for (i in 0...n) {
            spawnPosX = tcx * 24 + (-spawnRangeRadius + spawnRange * i);
            spawnPosY = tcy * 24;
            if (this._level == null) {
                var20 = null;
            } else {
                var20 = this._level.map;
            }
            var58 = Std.int(spawnPosX / 24.0);
            if (var58 >= 0 && var58 < var20.wid && tcy >= 0 && tcy < var20.hei) {
                var22 = var20.collisions[var58 + tcy * var20.wid] & 1 != 0;
            } else {
                var22 = true;
            }
            if (var22 && this.fxGoldGorger != null) {
                fxGoldGorger2 = this.fxGoldGorger;
                if (0 < 0 || !fxGoldGorger2.groups.exists("goldGorgerOrgue") || (fxGoldGorger2.groups.get("goldGorgerOrgue") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "goldGorgerOrgue";
                }
                var37 = (null == null ? Std.random : null);
                var24 = (fxGoldGorger2.groups.get("goldGorgerOrgue") : LibGroup).frames.length;
                var24 = var37(var24);
                var38 = var24;
                if (var38 == null) {
                    var38 = 0;
                }
                e = new HSprite(fxGoldGorger2, "goldGorgerOrgue", var38, null);
                if (null != null) {
                    null.addChild(e);
                }
                ePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                ePivot2 = e.pivot;
                ePivot2.centerFactorX = 0.5;
                ePivot2.centerFactorY = 0.95;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
                e.posChanged = true;
                e.x = spawnPosX;
                e.posChanged = true;
                e.y = spawnPosY;
                s = 0.9 + Math.random() * 0.4999999999999999;
                e.posChanged = true;
                e.scaleX = s;
                e.posChanged = true;
                e.scaleY = s;
                this.spikes.push(cast { e: e, s: s, t: cast 0 });
            }
        }
    }

    public function pickUp(value: Int = 1): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.moneyValue += value;
        this.haveSeenHero = true;
        this.updateVisual(value);
        if (!this._level.cd.fastCheck.exists(138412032)) {
            var cd2: tool.Cooldown = this.cd;
            var var34: Float = Math.ffloor(0.05 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(476053504);
            if (get2 == null || var34 >= get2.frames || !false) {
                if (var34 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var34;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(476053504, var34);
                        cd2.fastCheck.set(476053504, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_vaccum_absorb.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function upgrade(tier: Int, lifeToAdd: Int = 1, newUpgradeMul: Float = 1.0, instantEvolve: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(15, 1.0);
        if (!instantEvolve) {
            var cd2: tool.Cooldown = this.cd;
            var var41: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(471859200);
            if (get2 == null || var41 >= get2.frames || !false) {
                if (var41 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var41;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(471859200, var41);
                        cd2.fastCheck.set(471859200, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        super.lockAiS(1.6);
        super.setAffectS(16, 1.6, 0.0, null);
        super.setAffectS(28, 1.2, 0.0, null);
        if (super.hasSkillCharging()) {
            super.interruptSkills();
        }
        super.resetQueuedOldSkill();
        if (tier == 0 || tier == 1) {
            this.spr.get_anim().play("Transform", null, null).loop(null);
        }
        this.initSkills();
        this.life += Math.ceil(Const.scaleMobLifeToTier(lifeToAdd + (this.elite ? 420 : 0), this.trueLifeTier));
        super.initLife(this.life, this.maxLife + Math.ceil(Const.scaleMobLifeToTier(lifeToAdd + (this.elite ? 420 : 0), this.trueLifeTier)));
        this.upgradeMultiplier = newUpgradeMul;
        if (this.aTarget != null && !this.elite) {
            super.setNemesisTarget(this.aTarget);
        }
        this.setAffectResistPerState();
        if (instantEvolve) {
            this.endEvolve();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "evolving") {
            this.endEvolve();
        }
    }

    public function endEvolve(): Void {
        var sprE: HSprite;
        if (this.spriteClones != null) {
            for (spr in this.spriteClones) {
                sprE = spr.e;
                if (sprE != null && sprE.parent != null) {
                    sprE.parent.removeChild(sprE);
                }
            }
        }
        this.spriteClones = null;
        this.iceClones = null;
        this.necromancyClones = null;
        this.initGfx();
        this._level.fx.eliteWakeUp((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null);
        this._level.viewport.shakeS(0.3 * this.upgradeMultiplier, 0.3 * this.upgradeMultiplier, 1.0);
        var var60: Null<Float> = 0.2;
        var var63: Null<Float> = 0.4 * this.upgradeMultiplier;
        if (var63 == null) {
            var63 = 0.1;
        }
        if (var60 == null) {
            var60 = 0.35;
        }
        this._level.fx.customMask(7379394, cast(var60, Float), 0.04, cast(var63, Float), cast(var63, Float) * 1.5, null);
        this.setAffectResistPerState();
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_vaccum_evolve.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var var88: Int = Type.enumIndex(this.state);
        switch (var88) {
            case 0:
            case 1:
                this.hei = 84.0;
                this.radius = 36.0;
                var light2: tool.EntityLight = this.light;
                light2.invalidateDebug = true;
                light2.l.shader.intensity__ = 0.4 * light2.globalAlpha;
                light2.intensity = 0.4;
                var light3: tool.EntityLight = this.light;
                light3.invalidateDebug = true;
                light3.l.setColor(16768303);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                super.setAffectS(120, 99999.0, this._infos.props.armor, null);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                this.bumpResistance = cast(this._infos.props.bumpResistance, Float);
                this._level.fx.impact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 35, 16757319, 1.7);
            case 2:
                this.hei = 91.19999999999999;
                this.radius = 39.599999999999994;
                var light4: tool.EntityLight = this.light;
                light4.invalidateDebug = true;
                light4.l.shader.intensity__ = 2.0 * light4.globalAlpha;
                light4.intensity = 2.0;
                var light5: tool.EntityLight = this.light;
                light5.invalidateDebug = true;
                light5.l.setColor(16711680);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                this.bumpResistance = cast(this._infos.props.bumpResistance, Float) * 2.0;
                this._level.fx.impact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 55, 16757319, 2.0);
        }
    }

    public function setAffectResistPerState(): Void {
        var var2: Int = Type.enumIndex(this.state);
        switch (var2) {
            case 0:
                super.setAffectResist(8, 0.0);
                super.setAffectResist(23, 0.0);
                super.setAffectResist(46, 0.0);
                super.setAffectResist(15, 0.0);
            case 1:
                super.setAffectResist(8, 0.3);
                super.setAffectResist(23, 0.3);
                super.setAffectResist(46, 0.3);
                super.setAffectResist(15, 0.3);
            case 2:
                super.setAffectResist(15, 0.6);
                super.setAffectResist(23, 0.6);
                super.setAffectResist(46, 0.6);
                super.setAffectResist(133, 0.3);
                super.setAffectResist(8, 0.6);
        }
    }

    public function updateVisual(goldPickValue: Int = 1): Void {
        var propsPickUpScale: Null<Float>;
        var propsPickUpScale2: Null<Float>;
        var dyn3: Float;
        var var4: Int = Type.enumIndex(this.state);
        switch (var4) {
            case 0:
                var moneyValue2: Int = this.moneyValue;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var var13: Float = moneyValue2;
                var dyn: Float = cast(this._infos.props.evolveThreshold[0], Float);
                if (dyn < var13) {
                    this.state = en.mob.VacuumState.Medium;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    propsPickUpScale = this._infos.props.pickUpScale;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.upgrade(0, Math.ceil(cast(propsPickUpScale, Float) * cast(this._infos.props.evolveThreshold[0], Float) + 120.0), 1.5);
                }
            case 1:
                var moneyValue3: Int = this.moneyValue;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var var64: Float = moneyValue3;
                var dyn2: Float = cast(this._infos.props.evolveThreshold[1], Float);
                if (dyn2 < var64) {
                    this.state = en.mob.VacuumState.OofSize;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    propsPickUpScale2 = this._infos.props.pickUpScale;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    dyn3 = cast(this._infos.props.evolveThreshold[1], Float);
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    this.upgrade(1, Math.ceil(cast(propsPickUpScale2, Float) * (dyn3 - cast(this._infos.props.evolveThreshold[0], Float))), cast 2);
                }
            case 2:
                if (this.life < this.maxLife) {
                    this.life += Math.ceil(Const.scaleMobLifeToTier(goldPickValue, this.trueLifeTier));
                }
        }
    }

    public override function onDie(): Void {
        if (this.moneyValue > 0) {
            var var15: Float = 10.0 + this.moneyValue / 25.0;
            var var19: Int = Std.int((var15 < 10.0 ? 10.0 : (var15 > 500.0 ? 500.0 : var15)));
            var var23: Float = 0.8 + 0.03 * (this.moneyValue / 50.0);
            this.dropStackedGold(this.moneyValue, var19, (var23 < 0.8 ? 0.8 : (var23 > 1.5 ? 1.5 : var23)));
        }
        super.onDie();
    }

    public function drop(amount: Int, speed: Float): Void {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this._level, this.cx, this.cy);
        droppedGold.dy = Math.random() * speed * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * speed * (Std.random(2) * 2 - 1);
    }

    public function dropStackedGold(goldAmount: Int, dropNumber: Int, speed: Float = 0.6): Void {
        var totalDropped: Int = 0;
        var i: Int = 0;
        var var8: Int = dropNumber - 1;
        while (i < var8) {
            i++;
            var droppedAmount: Int = Math.floor(goldAmount / dropNumber);
            totalDropped += droppedAmount;
            this.drop(droppedAmount, speed);
        }
        if (goldAmount - totalDropped > 0) {
            this.drop(goldAmount - totalDropped, speed);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        if ((this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize) && this.haveSeenHero) {
            return true;
        }
        if (Std.is(e, en.Hero) && super.inDetectArea(e)) {
            this.haveSeenHero = true;
        }
        return super.inDetectArea(e);
    }

    public override function behaviourAi(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cx3: Float;
        var var21: Float;
        var aTargetCx2: Float;
        var aTargetCy2: Float;
        var var26: Bool;
        var var35: Bool;
        var cx4: Float;
        var aTargetCx3: Float;
        var aTargetCy3: Float;
        var oldSkill: OldSkill;
        var var168: Bool;
        var oldSkill2: OldSkill;
        var var178: Bool;
        var cx5: Float;
        var aTargetCx4: Float;
        var aTargetCy4: Float;
        var var43: Bool;
        var aTarget2: Entity;
        var var44: LevelMap;
        var var202: LevelMap;
        var cx6: Int;
        var var205: Int;
        var yr2: Float;
        var var48: LevelMap;
        var var54: Bool;
        var var232: LevelMap;
        var var234: Int;
        var var235: Int;
        var infRadius: Float;
        var pts: Array<h2d.col.IPoint>;
        var var263: LevelMap;
        var x2: Int;
        var y2: Int;
        var var285: LevelMap;
        var x3: Int;
        var var290: Int;
        var var63: Bool;
        var var307: LevelMap;
        var var314: Int;
        var var65: Bool;
        var var66: SpotFlags;
        var var321: Int;
        var var326: Bool;
        var var329: LevelMap;
        var var56: LevelMap;
        var var355: Bool;
        var var356: Bool;
        var h: tool.DecisionHelper;
        var hElementsCount: Int;
        var var369: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item2: h2d.col.IPoint;
        var aTarget3: Entity;
        var var383: Float;
        var var390: Float;
        var var394: Float;
        var var397: Float;
        var var406: Float;
        var hElementsCount2: Int;
        var item3: h2d.col.IPoint;
        var var432: Float;
        var var435: tool.DecisionHelper.DecisionElement;
        var hElementsCount3: Int;
        var var458: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var item4: h2d.col.IPoint;
        var pf: Platform;
        var x4: Int;
        var hElementsCount4: Int;
        var var493: tool.DecisionHelper.DecisionElement;
        var score4: Float;
        var item5: h2d.col.IPoint;
        var pf2: Platform;
        var x5: Int;
        var y3: Int;
        var var518: Bool;
        var best: h2d.col.IPoint;
        var pf3: Platform;
        var bestX: Int;
        var cx7: Float;
        var cy3: Float;
        var aTargetCx5: Float;
        var aTargetCy5: Float;
        var var557: Bool;
        super.behaviourAi();
        if (super.get_pf() == null || this.cd.fastCheck.exists(471859200)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var85: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(316669952);
        if (get2 == null || var85 >= get2.frames || !false) {
            if (var85 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var85;
                } else {
                    cdInst = new tool.Cooldown.CdInst(316669952, var85);
                    cd2.fastCheck.set(316669952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
            var cx2: Float = this.cx;
            var cy2: Float = this.cy;
            var aTargetCx: Float = this.aTarget.cx;
            var aTargetCy: Float = this.aTarget.cy;
            var var112: Float = Math.sqrt((cx2 - aTargetCx) * (cx2 - aTargetCx) + (cy2 - aTargetCy) * (cy2 - aTargetCy));
            if (inf.radius < var112) {
                super.clearNemesisTarget();
                super.setAttackTarget(null);
                return;
            }
            if (this.state != en.mob.VacuumState.Medium && this.state != en.mob.VacuumState.OofSize || !this.nextIsTeleport) {
                if (this.state == en.mob.VacuumState.OofSize) {
                    cx3 = this.cx;
                    var21 = this.cy;
                    aTargetCx2 = this.aTarget.cx;
                    aTargetCy2 = this.aTarget.cy;
                    var26 = Math.sqrt((cx3 - aTargetCx2) * (cx3 - aTargetCx2) + (var21 - aTargetCy2) * (var21 - aTargetCy2)) > this.groundSpikeRange * 1.1;
                } else {
                    var26 = false;
                }
            } else {
                var26 = true;
            }
            if (!var26) {
                if (this.state != en.mob.VacuumState.Medium && (this.state != en.mob.VacuumState.Small || !this._level.game.user.br_hasAggressiveMobs())) {
                    var35 = false;
                } else {
                    if (this.aTarget.get_pf() == super.get_pf()) {
                        cx4 = this.cx;
                        var21 = this.cy;
                        aTargetCx3 = this.aTarget.cx;
                        aTargetCy3 = this.aTarget.cy;
                        var35 = Math.sqrt((cx4 - aTargetCx3) * (cx4 - aTargetCx3) + (var21 - aTargetCy3) * (var21 - aTargetCy3)) > this.groundSpikeRange / 2.0;
                    } else {
                        var35 = true;
                    }
                }
            } else {
                var35 = true;
            }
            if (var35 && super.canTeleportNow()) {
                oldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var168 = Std.downcast(oldSkill, tool.skill.OldMobSkill).isReady();
            } else {
                var168 = false;
            }
            if (var168) {
                oldSkill2 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var178 = Std.downcast(oldSkill2, tool.skill.OldMobSkill).canUse();
            } else {
                var178 = false;
            }
            if (var178) {
                cx5 = this.cx;
                var21 = this.cy;
                aTargetCx4 = this.aTarget.cx;
                aTargetCy4 = this.aTarget.cy;
                var43 = Math.sqrt((cx5 - aTargetCx4) * (cx5 - aTargetCx4) + (var21 - aTargetCy4) * (var21 - aTargetCy4)) < inf.radius;
            } else {
                var43 = false;
            }
            if (var43) {
                aTarget2 = this.aTarget;
                if (aTarget2._level != null) {
                    if (aTarget2._level == null) {
                        var44 = null;
                    } else {
                        var44 = aTarget2._level.map;
                    }
                    if (var44 != null) {
                        if (aTarget2._level == null) {
                            var202 = null;
                        } else {
                            var202 = aTarget2._level.map;
                        }
                        cx6 = aTarget2.cx;
                        var205 = aTarget2.cy + 1;
                        if (cx6 < 0 || cx6 >= var202.wid || var205 < 0 || var205 >= var202.hei || var202.collisions[cx6 + var205 * var202.wid] & 1 != 0) {
                            yr2 = aTarget2.yr;
                            if (aTarget2._level == null) {
                                var48 = null;
                            } else {
                                var48 = aTarget2._level.map;
                            }
                            var21 = var48.getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr);
                            if (yr2 >= var21 && aTarget2.dy == 0.0) {
                                var54 = true;
                            } else {
                                if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                    if (aTarget2._level == null) {
                                        var232 = null;
                                    } else {
                                        var232 = aTarget2._level.map;
                                    }
                                    var234 = aTarget2.cx;
                                    var235 = aTarget2.cy;
                                    var54 = var234 >= 0 && var234 < var232.wid && var235 >= 0 && var235 < var232.hei && var232.collisions[var234 + var235 * var232.wid] & 512 != 0;
                                } else {
                                    var54 = false;
                                }
                            }
                        } else {
                            if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                if (aTarget2._level == null) {
                                    var232 = null;
                                } else {
                                    var232 = aTarget2._level.map;
                                }
                                var234 = aTarget2.cx;
                                var235 = aTarget2.cy;
                                var54 = var234 >= 0 && var234 < var232.wid && var235 >= 0 && var235 < var232.hei && var232.collisions[var234 + var235 * var232.wid] & 512 != 0;
                            } else {
                                var54 = false;
                            }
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
            if (var54 && this.aTarget.get_pf() != null) {
                infRadius = inf.radius;
                pts = ([] : Array<h2d.col.IPoint>);
                for (var62 in Bresenham.getDisc(this.cx, this.cy, Std.int(infRadius))) {
                    if (this._level == null) {
                        var263 = null;
                    } else {
                        var263 = this._level.map;
                    }
                    x2 = var62.x;
                    y2 = var62.y;
                    if (!(x2 < 0 || x2 >= var263.wid || y2 < 0 || y2 >= var263.hei || var263.collisions[x2 + y2 * var263.wid] & 1 != 0)) {
                        if (this._level == null) {
                            var285 = null;
                        } else {
                            var285 = this._level.map;
                        }
                        x3 = var62.x;
                        var290 = var62.y + 1;
                        var63 = x3 < 0 || x3 >= var285.wid || var290 < 0 || var290 >= var285.hei || var285.collisions[x3 + var290 * var285.wid] & 1 != 0;
                    } else {
                        var63 = false;
                    }
                    if (var63) {
                        if (this._level == null) {
                            var307 = null;
                        } else {
                            var307 = this._level.map;
                        }
                        var314 = var62.x + var62.y * var307.wid;
                        if (var314 >= var307.fastSpots.length) {
                            var65 = false;
                        } else {
                            var66 = var307.fastSpots[var314];
                            if (var66 != null) {
                                if (31 < 17) {
                                    var321 = var66.high;
                                } else {
                                    var321 = var66.low;
                                }
                                var65 = var321 & 1 << 17 != 0;
                            } else {
                                var65 = false;
                            }
                        }
                        var326 = !var65;
                    } else {
                        var326 = false;
                    }
                    if (var326) {
                        if (this._level == null) {
                            var329 = null;
                        } else {
                            var329 = this._level.map;
                        }
                        if (var329.platformGrid[var62.x + var62.y * var329.wid] != null) {
                            if (this._level == null) {
                                var56 = null;
                            } else {
                                var56 = this._level.map;
                            }
                            var355 = var56.platformGrid[var62.x + var62.y * var56.wid].wid < 3;
                        } else {
                            var355 = false;
                        }
                        var356 = !var355;
                    } else {
                        var356 = false;
                    }
                    if (var356) {
                        pts.push(var62);
                    }
                }
                h = new tool.DecisionHelper((cast pts : Array<Dynamic>));
                hElementsCount = h.elementsCount;
                for (var361 in 0...hElementsCount) {
                    if (!h.all[var361].out) {
                        var369 = h.all[var361];
                        score2 = var369.score;
                        item2 = h.all[var361].item;
                        aTarget3 = this.aTarget;
                        var383 = aTarget3.cx + aTarget3.xr;
                        var390 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                        var394 = item2.x + 0.5;
                        var397 = item2.y + 0.5;
                        var406 = 1.0 - Math.sqrt((var383 - var394) * (var383 - var394) + (var390 - var397) * (var390 - var397)) / 10.0;
                        var369.score = score2 + 10.0 * (var406 < 0.0 ? 0.0 : var406);
                    }
                }
                hElementsCount2 = h.elementsCount;
                for (var414 in 0...hElementsCount2) {
                    if (!h.all[var414].out) {
                        item3 = h.all[var414].item;
                        var432 = item3.x - this.aTarget.cx;
                        var435 = h.all[var414];
                        var435.score += ((var432 < 0.0 ? -var432 : var432) == 1.0 && item3.y == this.aTarget.cy ? 8.0 : 0.0);
                    }
                }
                hElementsCount3 = h.elementsCount;
                for (var449 in 0...hElementsCount3) {
                    if (!h.all[var449].out) {
                        var458 = h.all[var449];
                        score3 = var458.score;
                        item4 = h.all[var449].item;
                        pf = super.get_pf();
                        x4 = item4.x;
                        var458.score = score3 + (x4 >= pf.left && pf.left + pf.wid - 1 >= x4 && item4.y >= pf.walkY && pf.collY >= item4.y ? 0.0 : 5.0);
                    }
                }
                hElementsCount4 = h.elementsCount;
                for (var484 in 0...hElementsCount4) {
                    if (!h.all[var484].out) {
                        var493 = h.all[var484];
                        score4 = var493.score;
                        item5 = h.all[var484].item;
                        if (this.aTarget.get_pf() != null) {
                            pf2 = this.aTarget.get_pf();
                            x5 = item5.x;
                            y3 = item5.y;
                            var518 = x5 >= pf2.left && pf2.left + pf2.wid - 1 >= x5 && y3 >= pf2.walkY && pf2.collY >= y3;
                        } else {
                            var518 = false;
                        }
                        var493.score = score4 + (var518 ? 20.0 : 0.0);
                    }
                }
                best = h.getBest();
                if (best != null) {
                    pf3 = super.get_pf();
                    bestX = best.x;
                    if (bestX >= pf3.left && pf3.left + pf3.wid - 1 >= bestX && best.y >= pf3.walkY && pf3.collY >= best.y && super.sightCheckCase(best.x, best.y, false, null)) {
                        cx7 = this.cx;
                        cy3 = this.cy;
                        aTargetCx5 = this.aTarget.cx;
                        aTargetCy5 = this.aTarget.cy;
                        var557 = Math.sqrt((cx7 - aTargetCx5) * (cx7 - aTargetCx5) + (cy3 - aTargetCy5) * (cy3 - aTargetCy5)) < this.groundSpikeRange * 1.1;
                    } else {
                        var557 = false;
                    }
                    if (var557) {
                        this.resetNextIsTeleport(1);
                        this.walkToTarget();
                    } else {
                        this.teleportTo(best.x, best.y);
                    }
                }
            } else {
                this.walkToTarget();
            }
        }
    }

    public function walkToTarget(): Void {
        var var6: Int;
        var var48: Float;
        var var9: Float;
        var aTarget4: Entity;
        var var53: Float;
        var var13: Float;
        var var72: Float;
        var aTarget2: Entity;
        var move2: tool.AutoMove;
        var aTargetCx: Int;
        var var79: Int;
        var pf2: Platform;
        var pf3: Platform;
        var lMap2: LevelMap;
        var var98: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var115: Int;
        var var118: Int;
        var var133: Bool;
        var var136: Int;
        var left2: Int;
        var var142: LevelMap;
        var var145: LevelMap;
        var cx2: Int;
        var var150: Int;
        var yr2: Float;
        var var31: LevelMap;
        var var36: Bool;
        var var179: LevelMap;
        var var181: Int;
        var var182: Int;
        var pf4: Platform;
        var lMap4: LevelMap;
        var var208: Int;
        var walkY3: Int;
        var lMap5: LevelMap;
        var var234: Int;
        var var237: Int;
        var var254: Bool;
        var var257: Int;
        var pf: Platform;
        var var42: Bool;
        var var267: LevelMap;
        var var270: LevelMap;
        var cx3: Int;
        var var275: Int;
        var yr3: Float;
        var var38: LevelMap;
        var var43: Bool;
        var var308: LevelMap;
        var var310: Int;
        var var311: Int;
        if (super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var dir2: Int = this.dir;
            if (aTarget3 == null) {
                var6 = this.dir;
            } else {
                var48 = this.cx + this.xr;
                var9 = (aTarget3.cx + aTarget3.xr) * 24.0;
                var6 = (var9 < var48 * 24.0 ? -1 : 1);
            }
            if (dir2 != var6) {
                super.lookAtDelayed(this.aTarget);
            } else {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    var53 = 99999.0;
                } else {
                    if (aTarget4 == null) {
                        var9 = 99999.0;
                    } else {
                        var13 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var72 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        var9 = var13 * var13 + var72 * var72;
                    }
                    var53 = Math.sqrt(var9);
                }
                if (var53 > 2.0) {
                    aTarget2 = this.aTarget;
                    move2 = this.move;
                    aTargetCx = this.aTarget.cx;
                    if (aTarget2 == null) {
                        var79 = this.dir;
                    } else {
                        var79 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    pf2 = super.get_pf();
                    move2.goto(aTargetCx - var79 * 2, pf2.walkY);
                } else {
                    this.move.stop();
                }
            }
        } else {
            if (this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize) {
                pf3 = super.get_pf();
                lMap2 = pf3.lMap;
                var98 = pf3.left - 1;
                walkY2 = pf3.walkY;
                if (!(var98 < 0 || var98 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var98 + walkY2 * lMap2.wid] & 1 != 0)) {
                    lMap3 = pf3.lMap;
                    var115 = pf3.left - 1;
                    var118 = pf3.walkY + 1;
                    var133 = !(var115 < 0 || var115 >= lMap3.wid || var118 < 0 || var118 >= lMap3.hei || lMap3.collisions[var115 + var118 * lMap3.wid] & 1 != 0);
                } else {
                    var133 = false;
                }
                if (var133) {
                    var136 = this.cx - 6;
                    left2 = super.get_pf().left;
                    if (left2 + this.pfEndMinDist >= var136) {
                        if (this._level != null) {
                            if (this._level == null) {
                                var142 = null;
                            } else {
                                var142 = this._level.map;
                            }
                            if (var142 != null) {
                                if (this._level == null) {
                                    var145 = null;
                                } else {
                                    var145 = this._level.map;
                                }
                                cx2 = this.cx;
                                var150 = this.cy + 1;
                                if (cx2 < 0 || cx2 >= var145.wid || var150 < 0 || var150 >= var145.hei || var145.collisions[cx2 + var150 * var145.wid] & 1 != 0) {
                                    yr2 = this.yr;
                                    if (this._level == null) {
                                        var31 = null;
                                    } else {
                                        var31 = this._level.map;
                                    }
                                    var9 = var31.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                    if (yr2 >= var9 && this.dy == 0.0) {
                                        var36 = true;
                                    } else {
                                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                            if (this._level == null) {
                                                var179 = null;
                                            } else {
                                                var179 = this._level.map;
                                            }
                                            var181 = this.cx;
                                            var182 = this.cy;
                                            var36 = var181 >= 0 && var181 < var179.wid && var182 >= 0 && var182 < var179.hei && var179.collisions[var181 + var182 * var179.wid] & 512 != 0;
                                        } else {
                                            var36 = false;
                                        }
                                    }
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var179 = null;
                                        } else {
                                            var179 = this._level.map;
                                        }
                                        var181 = this.cx;
                                        var182 = this.cy;
                                        var36 = var181 >= 0 && var181 < var179.wid && var182 >= 0 && var182 < var179.hei && var179.collisions[var181 + var182 * var179.wid] & 512 != 0;
                                    } else {
                                        var36 = false;
                                    }
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = false;
                    }
                } else {
                    var36 = false;
                }
                if (var36 && super.setDirDelayed(-1)) {
                    this.move.stop();
                } else {
                    pf4 = super.get_pf();
                    lMap4 = pf4.lMap;
                    var208 = pf4.left + pf4.wid - 1 + 1;
                    walkY3 = pf4.walkY;
                    if (!(var208 < 0 || var208 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var208 + walkY3 * lMap4.wid] & 1 != 0)) {
                        lMap5 = pf4.lMap;
                        var234 = pf4.left + pf4.wid - 1 + 1;
                        var237 = pf4.walkY + 1;
                        var254 = !(var234 < 0 || var234 >= lMap5.wid || var237 < 0 || var237 >= lMap5.hei || lMap5.collisions[var234 + var237 * lMap5.wid] & 1 != 0);
                    } else {
                        var254 = false;
                    }
                    if (var254) {
                        var257 = this.cx + 6;
                        pf = super.get_pf();
                        var42 = var257 >= pf.left + pf.wid - 1 - this.pfEndMinDist;
                    } else {
                        var42 = false;
                    }
                    if (var42) {
                        if (this._level != null) {
                            if (this._level == null) {
                                var267 = null;
                            } else {
                                var267 = this._level.map;
                            }
                            if (var267 != null) {
                                if (this._level == null) {
                                    var270 = null;
                                } else {
                                    var270 = this._level.map;
                                }
                                cx3 = this.cx;
                                var275 = this.cy + 1;
                                if (cx3 < 0 || cx3 >= var270.wid || var275 < 0 || var275 >= var270.hei || var270.collisions[cx3 + var275 * var270.wid] & 1 != 0) {
                                    yr3 = this.yr;
                                    if (this._level == null) {
                                        var38 = null;
                                    } else {
                                        var38 = this._level.map;
                                    }
                                    var13 = var38.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                    if (yr3 >= var13 && this.dy == 0.0) {
                                        var43 = true;
                                    } else {
                                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                            if (this._level == null) {
                                                var308 = null;
                                            } else {
                                                var308 = this._level.map;
                                            }
                                            var310 = this.cx;
                                            var311 = this.cy;
                                            var43 = var310 >= 0 && var310 < var308.wid && var311 >= 0 && var311 < var308.hei && var308.collisions[var310 + var311 * var308.wid] & 512 != 0;
                                        } else {
                                            var43 = false;
                                        }
                                    }
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var308 = null;
                                        } else {
                                            var308 = this._level.map;
                                        }
                                        var310 = this.cx;
                                        var311 = this.cy;
                                        var43 = var310 >= 0 && var310 < var308.wid && var311 >= 0 && var311 < var308.hei && var308.collisions[var310 + var311 * var308.wid] & 512 != 0;
                                    } else {
                                        var43 = false;
                                    }
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = false;
                    }
                    if (var43 && super.setDirDelayed(1)) {
                        this.move.stop();
                    } else {
                        super.behaviour_platformPatrol();
                    }
                }
            }
        }
    }

    public override function dispose(): Void {
        var eE: HSprite;
        super.dispose();
        for (e in this.spikes) {
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.spikes = null;
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        return super.createBodyPart();
    }

    public override function postUpdate(): Void {
        var eE: HSprite;
        var scaleX2: Float;
        var var39: Float;
        var eE2: HSprite;
        var scaleY2: Float;
        var var49: Float;
        var eE3: HSprite;
        var scaleX3: Float;
        var var63: Float;
        var eE4: HSprite;
        var scaleY3: Float;
        var var75: Float;
        var eE5: HSprite;
        var scaleX4: Float;
        var var87: Float;
        var eE6: HSprite;
        var scaleY4: Float;
        var var97: Float;
        var eE7: HSprite;
        super.postUpdate();
        if (this.state == en.mob.VacuumState.Small) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = this.dir * -1;
        }
        for (e in this.spikes) {
            e.e.set_visible(e.t >= 0.0);
            e.t += 0.01 * super.get_tmod();
            if (e.t < 0.4) {
                eE = e.e;
                eE.posChanged = true;
                scaleX2 = eE.scaleX;
                var39 = (e.s - e.e.scaleX) * 0.15;
                eE.scaleX = scaleX2 + var39;
                eE2 = e.e;
                eE2.posChanged = true;
                scaleY2 = eE2.scaleY;
                var49 = (e.s - e.e.scaleY) * 0.15;
                eE2.scaleY = scaleY2 + var49;
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    eE3 = e.e;
                    eE3.posChanged = true;
                    scaleX3 = eE3.scaleX;
                    var63 = e.s * 1.5 - e.e.scaleX;
                    eE3.scaleX = scaleX3 + var63 * 0.1;
                    eE4 = e.e;
                    eE4.posChanged = true;
                    scaleY3 = eE4.scaleY;
                    var75 = e.s * 1.5 - e.e.scaleY;
                    eE4.scaleY = scaleY3 + var75 * 0.1;
                } else {
                    eE5 = e.e;
                    eE5.posChanged = true;
                    scaleX4 = eE5.scaleX;
                    var87 = (0.0 - e.e.scaleX) * 0.25;
                    eE5.scaleX = scaleX4 + var87;
                    eE6 = e.e;
                    eE6.posChanged = true;
                    scaleY4 = eE6.scaleY;
                    var97 = (0.0 - e.e.scaleY) * 0.25;
                    eE6.scaleY = scaleY4 + var97;
                    if (e.e.scaleY <= 0.05) {
                        eE7 = e.e;
                        if (eE7 != null && eE7.parent != null) {
                            eE7.parent.removeChild(eE7);
                        }
                        this.spikes.remove(e);
                    }
                }
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.U28_VacuumCleaner.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.U28_VacuumCleaner.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        hxbit.enumSer.Macros.En_mob_VacuumState.doSerialize(__ctx, this.state);
        var moneyValue2: Int = this.moneyValue;
        if (moneyValue2 >= 0 && moneyValue2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = moneyValue2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), moneyValue2);
            @:privateAccess out4.pos += 4;
        }
        var upgradeMultiplier2: Float = this.upgradeMultiplier;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), upgradeMultiplier2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, upgradeMultiplier2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var groundSpikeRange2: Float = this.groundSpikeRange;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), groundSpikeRange2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, groundSpikeRange2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var tcx2: Int = this.tcx;
        if (tcx2 >= 0 && tcx2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = tcx2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out8.b);
            var pos5: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos5 + 1;
            b5[pos5] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), tcx2);
            @:privateAccess out9.pos += 4;
        }
        var tcy2: Int = this.tcy;
        if (tcy2 >= 0 && tcy2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = tcy2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), tcy2);
            @:privateAccess out12.pos += 4;
        }
        var var152: Int = (this.haveSeenHero ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out13.b);
        var pos8: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos8 + 1;
        b8[pos8] = var152;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("state");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.mob.VacuumState"));
        schema.fieldsNames.push("moneyValue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("upgradeMultiplier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("groundSpikeRange");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tcx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tcy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("haveSeenHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.U28_VacuumCleaner.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.state = en.mob.VacuumState.Small;
        this.moneyValue = 0;
        this.upgradeMultiplier = 1.0;
        this.groundSpikeRange = 0.0;
        this.haveSeenHero = false;
        this.nextIsTeleport = false;
        this.countForTeleport = 2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var __e: en.mob.VacuumState = hxbit.enumSer.Macros.En_mob_VacuumState.doUnserialize(__ctx);
        this.state = __e;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var6: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var14: Int = input2.get(inPos2);
        if (var14 == 128) {
            var14 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.moneyValue = var14;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.upgradeMultiplier = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.groundSpikeRange = float2;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var33: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var35: Int = input3.get(inPos3);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var35;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var44: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var46: Int = input4.get(inPos4);
        if (var46 == 128) {
            var46 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var46;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.haveSeenHero = input5.get(inPos5) != 0;
    }

    public static function __anon_28898(fxs: __ClosureCtx_14316, atk: Float): Void {
        var var3: Int = Type.enumIndex((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).state);
        switch (var3) {
            case 0:
                (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; })._level.fx.playDynamicAtlasAnim((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).sbFx, DynamicLoadAtlas.FxGoldGorger, (switch (fxs) { case __ClosureCtx_14316.Ctx(__param, _, _): __param; }).get("megaPunchSmall"), ((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).cx + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).xr) * 24.0 + -(switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).dir, ((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).cy + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).yr) * 24.0, -(switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).dir, false, 90, 1.0, (switch (fxs) { case __ClosureCtx_14316.Ctx(_, __param, _): __param; }).getCastSpeed());
            case 1:
                (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; })._level.fx.playDynamicAtlasAnim((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).sbFx, DynamicLoadAtlas.FxGoldGorger, (switch (fxs) { case __ClosureCtx_14316.Ctx(__param, _, _): __param; }).get("megaPunchMedium"), ((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).cx + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).xr) * 24.0 + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).dir, ((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).cy + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).yr) * 24.0, (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).dir, false, 90, 1.0, (switch (fxs) { case __ClosureCtx_14316.Ctx(_, __param, _): __param; }).getCastSpeed());
            case 2:
                (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; })._level.fx.playDynamicAtlasAnim((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).sbFx, DynamicLoadAtlas.FxGoldGorger, (switch (fxs) { case __ClosureCtx_14316.Ctx(__param, _, _): __param; }).get("megaPunchBig"), ((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).cx + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).xr) * 24.0 + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).dir, ((switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).cy + (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).yr) * 24.0, (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).dir, false, 90, 1.0, (switch (fxs) { case __ClosureCtx_14316.Ctx(_, __param, _): __param; }).getCastSpeed());
        }
        var state2: en.mob.VacuumState = (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).state;
        if (state2 != en.mob.VacuumState.Small) {
            (switch (fxs) { case __ClosureCtx_14316.Ctx(_, _, __param): __param; }).spr.get_anim().play("AtkA", null, null).loop(null).stopOnLastFrame();
        }
    }
}
