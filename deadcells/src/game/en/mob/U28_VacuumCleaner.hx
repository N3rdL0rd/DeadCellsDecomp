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
                super.initSprite((Assets.lib.get("atlas/GoldGorgerSmall.atlas")), null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast (hxd.Res.get_loader()).loadCache("atlas/GoldGorgerSmall0_n.png", hxd.res.Image) : hxd.res.Image)));
            case 1:
                super.initSprite((Assets.lib.get("atlas/GoldGorgerMiddle.atlas")), null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast (hxd.Res.get_loader()).loadCache("atlas/GoldGorgerMiddle0_n.png", hxd.res.Image) : hxd.res.Image)));
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                super.setGlowColor(cast(this._infos.glowInnerColor, Int), 16768303, null, this.spr);
            case 2:
                super.initSprite((Assets.lib.get("atlas/GoldGorgerbig.atlas")), null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast (hxd.Res.get_loader()).loadCache("atlas/GoldGorgerbig0_n.png", hxd.res.Image) : hxd.res.Image)));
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
    });
        this.spr.get_anim().registerStateAnim("Stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
                if ((var26.hasColl(arg0Cx, var28)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        var var152: Bool = this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize;
        var anim: AnimManager = this.spr.get_anim();
        anim.registerStateAnim("Walk", 1, ((var152 ? cast 1 : 1.5) : Null<Float>), this.isWalking);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, null);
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
        if (this.elite) {
            return;
        }
        this.elite = true;
        var tier: Int = Std.int(((this : en.Mob).brutalityTier + (this : en.Mob).survivalTier + (this : en.Mob).tacticTier) / 3.0) + 1;
        super.setBrutalityTier(tier);
        super.setSurvivalTier(tier);
        super.setTacticTier(tier);
        if (disableEliteSkill) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(102760448, 99999.0 * this.cd.baseFps, false);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(102760448);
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
            atk.playChargeSfx(null, null);
            var state2: en.mob.VacuumState = this.state;
            if (state2 == en.mob.VacuumState.Small) {
                this.spr.get_anim().play("AtkA", null, null);
            } else {
                this.spr.get_anim().play("LoadAtkA", null, null).loop(null);
            }
            return;
        };
        atk.dynOnAttackAnim = function(): Void { atk.playReleaseSfx(null, null); };
        atk.dynOnExecute = function(__lam0: Float): Void {
            var var3: Int = Type.enumIndex(this.state);
            switch (var3) {
                case 0:
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("megaPunchSmall"), (this.cx + this.xr) * 24.0 + -this.dir, (this.cy + this.yr) * 24.0, -this.dir, 90, 1.0, atk.getCastSpeed());
                case 1:
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("megaPunchMedium"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk.getCastSpeed());
                case 2:
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("megaPunchBig"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk.getCastSpeed());
            }
            var state2: en.mob.VacuumState = this.state;
            if (state2 != en.mob.VacuumState.Small) {
                this.spr.get_anim().play("AtkA", null, null).loop(null).stopOnLastFrame();
            }
        };
        atk.dynOnChargeComplete = () -> {
            var var52: Float;
            var pf: Platform;
            var var23: tool.skill.OldMobSkill;
            var var29: Float = this.dir * (this.state == en.mob.VacuumState.Small ? 0.2 : 0.4);
            var life2: Int = this.life;
            if (life2 > 0 && !this.destroyed) {
                var var33: Int = (var29 > 0.0 ? 1 : -1);
                var var43: Float = 0.5 + (this.dx + this.bdx + (var29 < 0.0 ? -var29 : var29)) * 5.0;
                var var46: Float;
                if (this.get_pf() == null) {
                    var46 = 0.0;
                } else {
                    var52 = this.cx + this.xr;
                    var var55: Int;
                    if (var33 == -1) {
                        var55 = this.get_pf().left;
                    } else {
                        pf = this.get_pf();
                        var55 = pf.left + pf.wid - 1 + 1;
                    }
                    var var63: Float = var52 - var55;
                    var rpAbs:Float = (var63 < 0.0 ? -var63 : var63);
                    var46 = rpAbs;
                }
                if (var43 < var46) {
                    this.bump(var29, 0.0, true);
                }
            }
            var state2: en.mob.VacuumState = this.state;
            var var19: OldSkill;
            if(state2==en.mob.VacuumState.Medium || this.state==en.mob.VacuumState.OofSize) {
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
            if (this.aTarget != null) {
                var aTarget3: Entity = this.aTarget;
                this.aTarget.bump((aTarget3==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget3.cx+aTarget3.xr)*24.0 ? -1:1))*cast(inf.props.bump,Float),0.0,null);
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
            atk1.playChargeSfx(null, null);
            this.spr.get_anim().play("AtkB", null, null);
            return;
        };
        atk1.dynOnAttackAnim = function(): Void { atk1.playReleaseSfx(null, null); };
        atk1.dynOnChargeComplete = function(): Void { this.resetNextIsTeleport(); };
        atk1.dynOnExecute = (this_) -> {
            var var3: Int = Type.enumIndex(this.state);
            switch (var3) {
                case 0:
                case 1:
                    this._level.viewport.shakeS(0.6, 0.9, 0.35);
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("comboMedium"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk1.getCastSpeed());
                case 2:
                    this._level.viewport.shakeS(1.6, 1.9, 0.35);
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("comboBig"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk1.getCastSpeed());
            }
            return;
        };
        atk1.dynOnTouchEntity = (inf) -> {
            var var31: Float;
            tool.atk.AttackUtils.createFromMobAndHit(this, cast(inf1.power, Float) * (this.upgradeMultiplier * 0.7), null, inf);
            if (this.aTarget != null) {
                var aTarget3: Entity = this.aTarget;
                this.aTarget.bump((aTarget3==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget3.cx+aTarget3.xr)*24.0 ? -1:1))*cast(inf1.props.bump,Float)*(this.upgradeMultiplier*0.7),0.0,null);
            }
            return;
        };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addSurroundingCircle(inf2.radius);
        atk2.canUse = () -> !this.moveBlocked();
        atk2.dynOnChargeStart = function(): Void { atk2.playChargeSfx(null, null); };
        atk2.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16745984); };
        atk2.dynOnChargeComplete = () -> {
            var var57: Int;
            this.resetNextIsTeleport();
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
            var var57 = this.tcx > this.cx ? 1 : this.tcx < this.cx ? -1 : this.dir;
            var var64: Int = (var57 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var64) {
                this.onDirChange(var64);
            }
            this.dir = var64;
            this.setPosCase(this.tcx, this.tcy, null, null);
            this.interruptRunningEliteSkills();
            atk2.playReleaseSfx(null, null);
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
            var arg0Cx: Int;
            var var40: Int;
            var arg0Yr: Float;
            var groundYr: Float;
            var var23: Bool;
            var var64: LevelMap;
            var var66: Int;
            var var67: Int;
            if (!this.cd.fastCheck.exists(471859200) && this.state == en.mob.VacuumState.OofSize && this.countForTeleport > 0) {
                var23 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var23 = false;
            }
            var var97: Bool;
            if (var23 && this.get_pf() != null && e.distToGroundCase() < 3.0 && e.get_pf() != null) {
                var arg0Cx2: Float = this.cx;
                var arg0Cy: Float = this.cy;
                var eCx: Float = e.cx;
                var eCy: Float = e.cy;
                return Math.sqrt((arg0Cx2 - eCx) * (arg0Cx2 - eCx) + (arg0Cy - eCy) * (arg0Cy - eCy)) > 3.0;
            } else {
                return false;
            }
        };
        atk3.dynOnChargeStart = () -> {
            atk3.playChargeSfx(null, null);
            this.spr.get_anim().play("AtkSpikes", null, null);
            if(this.aTarget!=null && this.aTarget.get_pf()!=null && this.get_pf()!=null){ var pf=this.get_pf();
                var lMap2: LevelMap = pf.lMap;
                var var57 = pf.left - 1;
                var walkY2: Int = pf.walkY;
                var var90:Bool;
                if (!(lMap2.hasColl(var57, walkY2))) {
                    var lMap3: LevelMap = pf.lMap;
                    var var72: Int = pf.left - 1;
                    var var75: Int = pf.walkY + 1;
                    var90 = !(lMap3.hasColl(var72, var75));
                } else {
                    var90 = false;
                }
                var var188:Bool;
                if (!(var90 && this.cx-4<=this.get_pf().left+this.pfEndMinDist && this.setDirDelayed(-1))) {
                    var right=this.get_pf();
                    var sideOpen=!right.lMap.hasColl(right.left+right.wid-1+1,right.walkY) && !right.lMap.hasColl(right.left+right.wid-1+1,right.walkY+1);
                    var near:Bool;
                    if(sideOpen){var x=this.cx+4; var p=this.get_pf();near=x>=p.left+p.wid-1-this.pfEndMinDist;} else near=false;
                    if(near && this.setDirDelayed(1)) {
                        var var36:Float=this.cx;var var37:Float=this.cy;var var38:Float=this.aTarget.cx;var var39:Float=this.aTarget.cy;
                        var188 = Math.sqrt((var36 - var38) * (var36 - var38) + (var37 - var39) * (var37 - var39)) > 4.5;} else var188=false;
                }else var188=true;
                if(var188){var d=-this.dir;var var195=(d>=0?1:-1);if(this.onDirChange!=null&&this.dir!=var195){this.onDirChange(var195);}this.dir=var195;}else{
                    var aTarget2 = this.aTarget;
                    var var205:Int=aTarget2==null?this.dir:((this.cx+this.xr)*24.0>(aTarget2.cx+aTarget2.xr)*24.0?-1:1);
                    var var221:Int=(var205>=0?1:-1);
                    if (this.onDirChange != null && this.dir != var221) {
                        this.onDirChange(var221);
                    }
                    this.dir = var221;
                }
                atkPos[0]=new tool.CPoint(0,0);
                var pf2: Platform = this.aTarget.get_pf();
                targetPf[0] = pf2;
                var aTargetCx: Int = this.aTarget.cx;
                var var248: Int = this.aTarget.get_pf().walkY + 1;
                atkPos[0].cx = aTargetCx;
                atkPos[0].cy = var248;
            }else{targetPf[0]=null;atkPos[0]=null;}
            return;
        };
        atk3.dynOnCharging = (this_) -> {
            var var90: Float;
            var var45: LevelMap;
            var cy2: Int;
            var var48: LevelMap;
            var sprFrame: Int = this.spr.frame;
            if (sprFrame == 11) {
                var sprGroupName: String = this.spr.groupName;
                if (sprGroupName == "AtkSpikes") {
                    this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxGoldGorger, fxs.get("spike"), (this.cx + this.xr) * 24.0 + this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk3.getCastSpeed());
                }
            }
            var var28: tool.CPoint = atkPos[0];
            if (var28 != null) {
                if (!this.cd._hasSetF(473956352, 0.04 * this.cd.baseFps, false)) {
                    var _radius: Int = Std.int(cast(inf3.props.width, Float) * (this.upgradeMultiplier * 2.5) / 2.0);
                    for (tcx in atkPos[0].cx - _radius...(atkPos[0].cx + _radius + 1)) {
                        var45 = (this._level == null ? null : this._level.map);
                        var cy2 = atkPos[0].cy;
                        var var182: Bool;
                        if (var45.hasColl(tcx, cy2)) {
                            var48 = (this._level == null ? null : this._level.map);
                            var var166: Int = atkPos[0].cy - 1;
                            var182 = !(var48.hasColl(tcx, var166));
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
            var var43: Bool;
            var a: tool.atk.AttackData;
            var var52: LevelMap;
            var var749: LevelMap;
            var o1Cx: Int;
            var var754: Int;
            var o1Yr: Float;
            var var54: LevelMap;
            var var782: LevelMap;
            var var784: Int;
            var var785: Int;
            var pf: Platform;
            this.updateNextIsTeleport();
            this._level.viewport.bumpAng(Math.PI / 2.0, 0.6);
            this._level.viewport.shakeS(0.5, 1.5, 0.35);
            var var13: LevelMap;
            var var13: tool.CPoint = atkPos[0];
            if (var13 == null) {
                return;
            }
            pr.Game.ME.curLevel.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_vaccum_ground_release.wav", hxd.res.Sound); }) : hxd.res.Sound), atkPos[0].cx * 24, atkPos[0].cy * 24, null, null, null);
            this.addSpikes(atkPos[0].cx,atkPos[0].cy,cast(inf3.props.width,Float)*(this.upgradeMultiplier*2.5));
            var aTarget2: Entity = this.aTarget;
            var area: tool.Area = atk3.getArea(1);
            var var115: Bool;
            if (aTarget2 != atk3.owner && aTarget2.life > 0 && area != null) {
                if(aTarget2.life<=0 || aTarget2.destroyed)var115=false;else {
                    if (aTarget2.useRectHitbox) {
                        if (area.isCircle) {
                            var rpHit0Var17: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var17 = area.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = area.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var64 = area.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = area.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var95 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = area.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = area.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var153 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = area.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = area.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area.y;
                                    }
                                }
                                var115 = rpHit0Var153 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var115 = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var215 = area.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = area.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - area.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var241 = area.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = area.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + area.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var268 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = area.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = area.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var323 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = area.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = area.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area.y;
                                    }
                                }
                                var115 = rpHit0Var323 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                var115 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var rpHit0Var16: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var16 = area.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = area.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var396 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = area.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = area.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area.y;
                                }
                            }
                            var rpHit0Var438: Float;
                            rpHit0Var438 = (aTarget2.cx + aTarget2.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                            var115 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var476 = area.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = area.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((aTarget2.cx + aTarget2.xr) * 24.0 >= rpHit0Var476 - area.widPx * 0.5 - aTarget2.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var506 = area.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = area.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var534 = (aTarget2.cx + aTarget2.xr) * 24.0 < rpHit0Var506 + area.widPx * 0.5 + aTarget2.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var537 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = area.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = area.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var592 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 >= rpHit0Var537 - area.heiPx * 0.5 - aTarget2.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var595 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = area.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = area.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area.y;
                                    }
                                }
                                var115 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < rpHit0Var595 + area.heiPx * 0.5 + aTarget2.radius * 0.75;
                            } else {
                                var115 = false;
                            }
                        }
                    }
                }
            } else {
                var115 = false;
            }
            if (var115) {
                a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                tool.atk.AttackUtils.hit(a, this.aTarget);
                var aTarget3: Entity = this.aTarget;
                this.aTarget.bump((aTarget3==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget3.cx+aTarget3.xr)*24.0 ? -1:1))*cast(inf3.props.bump,Float),0.0,null);
            }
            var o: tool.Team.TeamIterator;
            if (this._team == null) {
                o = null;
            } else {
                var var741: tool.Team = this._team;
                o = var741.opponentsIterator.reset(var741);
            }
            while (o.hasNext()) {
                var o1: Entity = o.next();
                var var800: Bool = o1._level != null && (o1._level == null ? null : o1._level.map) != null && ((o1._level == null ? null : o1._level.map).hasColl(o1.cx, o1.cy + 1) && o1.yr >= (o1._level == null ? null : o1._level.map).getGroundYr(o1.cx, o1.cy, o1.xr, o1.yr) && o1.dy == 0.0 || !o1.ignoreSlopes && Math.abs(o1.dy) < 0.1 && ({ var slopeMap: LevelMap = (o1._level == null ? null : o1._level.map); var slopeX: Int = o1.cx; var slopeY: Int = o1.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (var800) {
                    var o1Cx2: Int = o1.cx;
                    var var805: tool.CPoint = atkPos[0];
                    if (Math.abs(o1Cx2 - var805.cx) < (cast(inf3.props.width, Float) * (this.upgradeMultiplier * 2.5) + 1.0) / 2.0) {
                        var pf = o1.get_pf();
                        var var62: Platform = targetPf[0];
                        if (pf == var62) {
                            a = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
                            a.addTag(7);
                            a.addTag(14);
                            tool.atk.AttackUtils.hit(a, o1);
                            if (a.isSuccess()) {
                                o1.setAffectS(8,cast(inf3.props.stunTime,Float),true);
                            }
                        }
                    }
                }
            }
            return;
        };
    }

    public function updateNextIsTeleport(): Void {
        this.countForTeleport -= (this.countForTeleport > 0 ? 1 : 0);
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
        var n: Int = Std.int((5 + Std.random(2)) * width);
        var radius: Float = 24.0 * width;
        var spawnRangeRadius: Float = radius / 2.0;
        var spawnRange: Float = radius / n;
        for (i in 0...n) {
            var spawnPosX: Float;
            spawnPosX = tcx * 24 + (-spawnRangeRadius + spawnRange * i);
            var spawnPosY: Int;
            spawnPosY = tcy * 24;
            var var20: LevelMap = (this._level == null ? null : this._level.map);
            var var58: Int;
            var58 = Std.int(spawnPosX / 24.0);
            var var22: Bool = (var58 >= 0 && var58 < var20.wid && tcy >= 0 && tcy < var20.hei ? var20.collisions[var58 + tcy * var20.wid] & 1 != 0 : true);
            if (var22 && this.fxGoldGorger != null) {
                var fxGoldGorger2: SpriteLib;
                fxGoldGorger2 = this.fxGoldGorger;
                var __dcRandom: ((Int) -> Int) = null;
                var __dcNp: Null<h2d.Object<Dynamic>> = null;
                var frame: Int = 0;
                if (frame < 0 || !fxGoldGorger2.groups.exists("goldGorgerOrgue") || (fxGoldGorger2.groups.get("goldGorgerOrgue") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "goldGorgerOrgue";
                }
                var var38: Null<Int>;
                var38 = (__dcRandom == null ? Std.random : __dcRandom)((fxGoldGorger2.groups.get("goldGorgerOrgue") : LibGroup).frames.length);
                var __dcNs: Null<Bool> = null;
                if (var38 == null) {
                    var38 = 0;
                }
                var e: HSprite;
                e = new HSprite(fxGoldGorger2, "goldGorgerOrgue", var38);
                if (__dcNp != null) {
                    __dcNp.addChild(e);
                }
                var ePivot: SpritePivot;
                ePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (__dcNs != null) {
                    e.smooth = __dcNs;
                }
                var ePivot2: SpritePivot;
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
                var s: Float;
                s = 0.9 + Math.random() * 0.4999999999999999;
                e.posChanged = true;
                e.scaleX = s;
                e.posChanged = true;
                e.scaleY = s;
                this.spikes.push({ e: e, s: s, t: cast 0 });
            }
        }
    }


    public function pickUp(value: Int = 1): Void {
        this.moneyValue += value;
        this.haveSeenHero = true;
        this.updateVisual(value);
        if (!this._level.cd.fastCheck.exists(138412032)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(476053504, 0.05 * this.cd.baseFps, false);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_vaccum_absorb.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function upgrade(tier: Int, lifeToAdd: Int = 1, newUpgradeMul: Float = 1.0, instantEvolve: Bool = false): Void {
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(15, 1.0);
        if (!instantEvolve) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(471859200, this.cd.baseFps, false);
        }
        super.lockAiS(1.6);
        super.setAffectS(16, 1.6);
        super.setAffectS(28, 1.2);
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
        if (this.spriteClones != null) {
            for (spr in this.spriteClones) {
                var sprE: HSprite;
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
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/enm/enm_vaccum_evolve.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        super.behaviourAi();
        if (super.get_pf() == null || this.cd.fastCheck.exists(471859200)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(316669952, 10.0 * this.cd.baseFps, false);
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
                var var26: Bool;
            if (this.state != en.mob.VacuumState.Medium && this.state != en.mob.VacuumState.OofSize || !this.nextIsTeleport) {
                if (this.state == en.mob.VacuumState.OofSize) {
                    var cx3: Float;
                    cx3 = this.cx;
                    var var21: Float = this.cy;
                    var aTargetCx2: Float;
                    aTargetCx2 = this.aTarget.cx;
                    var aTargetCy2: Float;
                    aTargetCy2 = this.aTarget.cy;
                    var26 = Math.sqrt((cx3 - aTargetCx2) * (cx3 - aTargetCx2) + (var21 - aTargetCy2) * (var21 - aTargetCy2)) > this.groundSpikeRange * 1.1;
                } else {
                    var26 = false;
                }
            } else {
                var26 = true;
            }
            var var35: Bool;
            if (!var26) {
                if (this.state == en.mob.VacuumState.Medium || (this.state == en.mob.VacuumState.Small && this._level.game.user.br_hasAggressiveMobs())) {
                    if (this.aTarget.get_pf() == super.get_pf()) {
                        var cx4: Float;
                        cx4 = this.cx;
                        var var21: Float = this.cy;
                        var aTargetCx3: Float;
                        aTargetCx3 = this.aTarget.cx;
                        var aTargetCy3: Float;
                        aTargetCy3 = this.aTarget.cy;
                        var35 = Math.sqrt((cx4 - aTargetCx3) * (cx4 - aTargetCx3) + (var21 - aTargetCy3) * (var21 - aTargetCy3)) > this.groundSpikeRange / 2.0;
                    } else {
                        var35 = true;
                    }
                } else {
                    var35 = false;
                }
            } else {
                var35 = true;
            }
            var var168: Bool;
            if (var35 && super.canTeleportNow()) {
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var168 = Std.downcast(oldSkill, tool.skill.OldMobSkill).isReady();
            } else {
                var168 = false;
            }
            var var178: Bool;
            if (var168) {
                var oldSkill2: OldSkill;
                oldSkill2 = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                var178 = Std.downcast(oldSkill2, tool.skill.OldMobSkill).canUse();
            } else {
                var178 = false;
            }
            var var43: Bool;
            if (var178) {
                var cx5: Float;
                cx5 = this.cx;
                var var21: Float = this.cy;
                var aTargetCx4: Float;
                aTargetCx4 = this.aTarget.cx;
                var aTargetCy4: Float;
                aTargetCy4 = this.aTarget.cy;
                var43 = Math.sqrt((cx5 - aTargetCx4) * (cx5 - aTargetCx4) + (var21 - aTargetCy4) * (var21 - aTargetCy4)) < inf.radius;
            } else {
                var43 = false;
            }
            var var54: Bool;
            if (var43) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var54 = aTarget2._level != null && (aTarget2._level == null ? null : aTarget2._level.map) != null && ((aTarget2._level == null ? null : aTarget2._level.map).hasColl(aTarget2.cx, aTarget2.cy + 1) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0 || !aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map); var slopeX: Int = aTarget2.cx; var slopeY: Int = aTarget2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var54 = false;
            }
            if (var54 && this.aTarget.get_pf() != null) {
                var infRadius: Float;
                infRadius = inf.radius;
                var pts: Array<h2d.col.IPoint>;
                pts = ([] : Array<h2d.col.IPoint>);
                for (var62 in Bresenham.getDisc(this.cx, this.cy, Std.int(infRadius))) {
                    var var263: LevelMap;
                    var263 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                    var x2: Int;
                    x2 = var62.x;
                    var y2: Int;
                    y2 = var62.y;
                    var var63: Bool;
                    if (!(var263.hasColl(x2, y2))) {
                        var var285: LevelMap;
                        var285 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                        var x3: Int;
                        x3 = var62.x;
                        var var290: Int;
                        var290 = var62.y + 1;
                        var63 = var285.hasColl(x3, var290);
                    } else {
                        var63 = false;
                    }
                    var var326: Bool;
                    if (var63) {
                        var var307: LevelMap;
                        var307 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                        var spotK: Int = 17;
                        var var314: Int;
                        var314 = var62.x + var62.y * var307.wid;
                        var var65: Bool;
                        if (var314 >= var307.fastSpots.length) {
                            var65 = false;
                        } else {
                            var var66: SpotFlags;
                            var66 = var307.fastSpots[var314];
                            if (var66 != null && (spotK > 31 ? var66.high : var66.low) & 1 << spotK != 0) { var65 = true; } else { var65 = false; }
                        }
                        var326 = !var65;
                    } else {
                        var326 = false;
                    }
                    var var356: Bool;
                    if (var326) {
                        var var329: LevelMap;
                        var329 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
                        var var355: Bool;
                        if (var329.platformGrid[var62.x + var62.y * var329.wid] != null) {
                            var var56: LevelMap;
                            var56 = ((this : U28_VacuumCleaner)._level == null ? null : (this : U28_VacuumCleaner)._level.map);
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
                var h: tool.DecisionHelper<h2d.col.IPoint>;
                h = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
                h.score(function(element1) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var var383: Float;
                    var383 = aTarget3.cx + aTarget3.xr;
                    var var390: Float;
                    var390 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                    var var394: Float;
                    var394 = element1.x + 0.5;
                    var var397: Float;
                    var397 = element1.y + 0.5;
                    var var406: Float;
                    var406 = 1.0 - Math.sqrt((var383 - var394) * (var383 - var394) + (var390 - var397) * (var390 - var397)) / 10.0;
                    return 10.0 * (var406 < 0.0 ? 0.0 : var406);
                });
                h.score(function(element2) {
                    var var432: Float;
                    var432 = element2.x - this.aTarget.cx;
                    return (var432 < 0.0 ? -var432 : var432) == 1.0 && element2.y == this.aTarget.cy ? 8.0 : 0.0;
                });
                h.score(function(element3) {
                    var pf: Platform;
                    pf = this.get_pf();
                    var x4: Int;
                    x4 = element3.x;
                    var elemY = element3.y;
                    return x4 >= pf.left && pf.left + pf.wid - 1 >= x4 && elemY >= pf.walkY && pf.collY >= elemY ? 0.0 : 5.0;
                });
                h.score(function(element4) {
                    var var518: Bool;
                    if (this.aTarget.get_pf() != null) {
                        var pf2: Platform;
                        pf2 = this.aTarget.get_pf();
                        var x5: Int;
                        x5 = element4.x;
                        var y3: Int;
                        y3 = element4.y;
                        var518 = x5 >= pf2.left && pf2.left + pf2.wid - 1 >= x5 && y3 >= pf2.walkY && pf2.collY >= y3;
                    } else {
                        var518 = false;
                    }
                    return var518 ? 20.0 : 0.0;
                });
                var best: h2d.col.IPoint;
                best = h.getBest();
                if (best != null) {
                    var pf3: Platform;
                    pf3 = super.get_pf();
                    var bestX: Int;
                    bestX = best.x;
                    var bestY = best.y;
                    var var557: Bool;
                    if (bestX >= pf3.left && pf3.left + pf3.wid - 1 >= bestX && bestY >= pf3.walkY && pf3.collY >= bestY && super.sightCheckCase(best.x, best.y, (null : Null<Int>))) {
                        var cx7: Float;
                        cx7 = this.cx;
                        var cy3: Float;
                        cy3 = this.cy;
                        var aTargetCx5: Float;
                        aTargetCx5 = this.aTarget.cx;
                        var aTargetCy5: Float;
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
        if (super.get_pf() == this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var dir2: Int = this.dir;
            var var6: Int = aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1);
            if (dir2 != var6) {
                super.lookAtDelayed(this.aTarget);
            } else {
                var aTarget4: Entity = this.aTarget;
                var var53: Float;
                if (aTarget4 == null) {
                    var53 = 99999.0;
                } else {
                    var var9: Float;
                    if (aTarget4 == null) {
                        var9 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var var13: Float = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var var72: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget4.cy + aTarget4.yr - ctlHalf * aTarget4.hei);
                        var9 = var13 * var13 + var72 * var72;
                    }
                    var53 = Math.sqrt(var9);
                }
                if (var53 > 2.0) {
                    var aTarget2: Entity = this.aTarget;
                    var move2: tool.AutoMove = this.move;
                    move2.goto(this.aTarget.cx - (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * 2, super.get_pf().walkY);
                } else {
                    this.move.stop();
                }
            }
        } else {
            if (this.state == en.mob.VacuumState.Medium || this.state == en.mob.VacuumState.OofSize) {
                var pf3: Platform = super.get_pf();
                var lMap2: LevelMap = pf3.lMap;
                var var98: Int = pf3.left - 1;
                var walkY2: Int = pf3.walkY;
                var var133: Bool;
                if (!(lMap2.hasColl(var98, walkY2))) {
                    var lMap3: LevelMap = pf3.lMap;
                    var var115: Int = pf3.left - 1;
                    var var118: Int = pf3.walkY + 1;
                    var133 = !(lMap3.hasColl(var115, var118));
                } else {
                    var133 = false;
                }
                var var36: Bool;
                if (var133) {
                    var var136: Int = this.cx - 6;
                    var left2: Int = super.get_pf().left;
                    var36 = left2 + this.pfEndMinDist >= var136 && this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                } else {
                    var36 = false;
                }
                if (var36 && super.setDirDelayed(-1)) {
                    this.move.stop();
                } else {
                    var pf4: Platform = super.get_pf();
                    var lMap4: LevelMap = pf4.lMap;
                    var var208: Int = pf4.left + pf4.wid - 1 + 1;
                    var walkY3: Int = pf4.walkY;
                    var var254: Bool;
                    if (!(lMap4.hasColl(var208, walkY3))) {
                        var lMap5: LevelMap = pf4.lMap;
                        var var234: Int = pf4.left + pf4.wid - 1 + 1;
                        var var237: Int = pf4.walkY + 1;
                        var254 = !(lMap5.hasColl(var234, var237));
                    } else {
                        var254 = false;
                    }
                    var var42: Bool;
                    if (var254) {
                        var var257: Int = this.cx + 6;
                        var pf: Platform = super.get_pf();
                        var42 = var257 >= pf.left + pf.wid - 1 - this.pfEndMinDist;
                    } else {
                        var42 = false;
                    }
                    var var43: Bool;
                    if (var42) {
                        var43 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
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
        super.dispose();
        for (e in this.spikes) {
            var eE: HSprite;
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
                var eE: HSprite;
                eE = e.e;
                eE.posChanged = true;
                var scaleX2: Float;
                scaleX2 = eE.scaleX;
                var var39: Float;
                var39 = (e.s - e.e.scaleX) * 0.15;
                eE.scaleX = scaleX2 + var39;
                var eE2: HSprite;
                eE2 = e.e;
                eE2.posChanged = true;
                var scaleY2: Float;
                scaleY2 = eE2.scaleY;
                var var49: Float;
                var49 = (e.s - e.e.scaleY) * 0.15;
                eE2.scaleY = scaleY2 + var49;
            } else {
                if (e.t >= 0.7 && e.t < 1.0) {
                    var eE3: HSprite;
                    eE3 = e.e;
                    eE3.posChanged = true;
                    var scaleX3: Float;
                    scaleX3 = eE3.scaleX;
                    var var63: Float;
                    var63 = e.s * 1.5 - e.e.scaleX;
                    eE3.scaleX = scaleX3 + var63 * 0.1;
                    var eE4: HSprite;
                    eE4 = e.e;
                    eE4.posChanged = true;
                    var scaleY3: Float;
                    scaleY3 = eE4.scaleY;
                    var var75: Float;
                    var75 = e.s * 1.5 - e.e.scaleY;
                    eE4.scaleY = scaleY3 + var75 * 0.1;
                } else {
                    var eE5: HSprite;
                    eE5 = e.e;
                    eE5.posChanged = true;
                    var scaleX4: Float;
                    scaleX4 = eE5.scaleX;
                    var var87: Float;
                    var87 = (0.0 - e.e.scaleX) * 0.25;
                    eE5.scaleX = scaleX4 + var87;
                    var eE6: HSprite;
                    eE6 = e.e;
                    eE6.posChanged = true;
                    var scaleY4: Float;
                    scaleY4 = eE6.scaleY;
                    var var97: Float;
                    var97 = (0.0 - e.e.scaleY) * 0.25;
                    eE6.scaleY = scaleY4 + var97;
                    if (e.e.scaleY <= 0.05) {
                        var eE7: HSprite;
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
        var var14: Int = __ctx.input.get(__ctx.inPos++);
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
        var var35: Int = __ctx.input.get(__ctx.inPos++);
        if (var35 == 128) {
            var35 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcx = var35;
        var var46: Int = __ctx.input.get(__ctx.inPos++);
        if (var46 == 128) {
            var46 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tcy = var46;
        this.haveSeenHero = __ctx.input.get(__ctx.inPos++) != 0;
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
