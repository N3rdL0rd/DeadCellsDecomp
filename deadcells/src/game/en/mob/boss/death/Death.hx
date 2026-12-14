// This file has been completely decompiled.
package en.mob.boss.death;

import achievements.EAchievement;
import en.mob.boss.death.DeathChain;
import level.LevelTypes.Marker;
import ui.HUD;
import libs.Rand;
import libs.RandList;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.Cooldown.Weapon;
import en.Active;
import tool.Cooldown.__ClosureCtx_15270;
import tool.Cooldown.__ClosureCtx_15276;
import tool.Cooldown.__ClosureCtx_15279;
import tool.Cooldown.__ClosureCtx_15290;
import tool.Cooldown.__ClosureCtx_15292;
import tool.Cooldown.__ClosureCtx_15294;
import tool.Cooldown.__ClosureCtx_15302;
class Death extends en.mob.Boss implements en.interfaces.BossRushEntity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.death.Death);
    public static var __eclids: Array<Int> = [7758, 44161, 32068, 38538];

    public var rseed: Rand;
    public var phases: Array<Int>;
    public var sicklesEnabled: Bool;
    public var currentAction: en.mob.boss.death.DeathAction;
    public var nextAction: en.mob.boss.death.DeathAction;
    public var forcedAction: en.mob.boss.death.DeathAction;
    public var moveMode: en.mob.boss.death.DeathMoveMode;
    public var moveSpeed: Float;
    public var availableDests: Array<tool.CPoint>;
    public var arenaRight: tool.CPoint;
    public var arenaLeft: tool.CPoint;
    public var groundY: Float;
    public var moveDest: tool.FPoint;
    public var oldDir: Int;
    public var scythe: en.mob.boss.death.DeathScythe;
    public var ultiChains: Array<DeathChain>;
    public var soulLevel: Int;
    public var soulOrbs: Array<en.mob.boss.death.SoulOrb>;
    public var isChokingHero: Bool;
    public var bossRushModifiers: { var cdMul: Float; var enabled: Bool; var lockMul: Float; var soulsToSteal: Int; };
    public var speedMul: Float;
    public var shotSouls: Int;
    public var scytheCombo: tool.skill.OldMobSkill;
    public var bigScytheAtkDown: tool.skill.OldMobSkill;
    public var bigScytheAtkUp: tool.skill.OldMobSkill;
    public var scytheThrow: tool.skill.OldMobSkill;
    public var soulShot: tool.skill.OldMobSkill;
    public var soulBlast: tool.skill.OldMobSkill;
    public var soulUltimate: tool.skill.OldMobSkill;
    public var sbFx: HSpriteBatch;
    public var sbFxAdd: HSpriteBatch;
    public var sbFxBack: HSpriteBatch;
    public var scytheComboFx: HParticle;
    public var ultiDarkness: h2d.Graphics;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.shotSouls = 0;
        this.isChokingHero = false;
        this.soulOrbs = ([] : Array<en.mob.boss.death.SoulOrb>);
        this.soulLevel = 0;
        this.ultiChains = ([] : Array<DeathChain>);
        this.scythe = null;
        this.moveSpeed = 1.5;
        this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
        this.forcedAction = en.mob.boss.death.DeathAction.None;
        this.nextAction = en.mob.boss.death.DeathAction.None;
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.sicklesEnabled = false;
        this.phases = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        super(lvl, x, y, "Death", dmgTier, lifeTier);
        super.setPosCase(this.cx + 20, this.cy, null, null);
        this.hei = 132.0;
        this.radius = 36.0;
        this.hasGravity = false;
        this.collisionMode = CollisionMode.IgnoreOneWay;
        this.isAlwaysUpdated = true;
        this.frict = 0.7;
        this.useRectHitbox = true;
        this.resetAffectResist();
        super.setAffectResist(89, 0.8);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
        super.setAffectResist(9, 0.7);
        super.setAffectResist(114, 0.8);
        super.setAffectResist(119, 0.4);
        super.setAffectResist(92, 0.5);
        this.setAffectS(47, 99999.0, 0.0, null);
        this.bossLevel = 0;
        this.bossRushModifiers = { enabled: false, soulsToSteal: 2, cdMul: 0.25, lockMul: 0.125 };
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.death.Death {
        var e: en.mob.boss.death.Death = new en.mob.boss.death.Death(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_coreTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Spine2");
        }
        return null;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 112.0;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 50;
    }

    public function coreX(): Float {
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_coreTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function coreY(): Float {
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_coreTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public override function init(): Void {
        var mCustomId: String;
        super.init();
        this.rseed = new Rand(this._level.map.seed);
        var nbBossCells: Int = pr.Game.ME.user.br_numActivated();
        switch (nbBossCells) {
            case 1, 2, 3:
                this.phases = [1, 2, 3, 5];
                this.levelUpSteps.push(cast { curLB: 0, lifeStep: 0.8, cond: null });
                this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.6, cond: null });
                this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.3, cond: null });
            case 4, 5:
                this.phases = [2, 4, 5];
                this.levelUpSteps.push(cast { curLB: 0, lifeStep: 0.6, cond: null });
                this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.3, cond: null });
            default:
                this.phases = [0, 1, 2, 3];
                this.levelUpSteps.push(cast { curLB: 0, lifeStep: 0.8, cond: null });
                this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.6, cond: null });
                this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.3, cond: null });
        }
        this.onBossLevelUp();
        this.availableDests = ([] : Array<tool.CPoint>);
        for (m in this.bossRoom.getMarkersOfType("CustomSpot")) {
            mCustomId = m.customId;
            switch (mCustomId) {
                case "arenaLeft":
                    this.arenaLeft = new tool.CPoint(m.cx + this.bossRoom.x, m.cy + this.bossRoom.y);
                case "arenaRight":
                    this.arenaRight = new tool.CPoint(m.cx + this.bossRoom.x, m.cy + this.bossRoom.y);
                case "deathDestination":
                    this.availableDests.push(new tool.CPoint(m.cx + this.bossRoom.x, m.cy + this.bossRoom.y));
                default:
                    continue;
            }
        }
        this.groundY = (this._level.map.getGroundY(this.arenaRight.cx, this.arenaRight.cy) + 1) * 24;
        this.oldDir = this.dir;
        this.defeatAchievement = EAchievement.FIGHT_BEAT_DEATH;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_DEATH_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Adele.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Adele0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("Adele", "default", null);
        super.set_easeSpritePos(true);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> true, true, null);
        this.spr.get_anim().registerStateAnim("walkBack", 1, null, () -> this.isMovingAtWalkSpeed() && this.dx * this.dir < 0.0, true, null);
        this.spr.get_anim().registerStateAnim("walk", 2, null, () -> this.isMovingAtWalkSpeed() && this.dx * this.dir >= 0.0, true, null);
        this.spr.get_anim().registerStateAnim("lanceFauxDash_load", 5, null, function(): Bool {
        var sprLib: SpriteLib;
        var var9: Float;
        if (this.cd.fastCheck.exists(184549376)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(184549376);
            sprLib = this.spr.lib;
            if (get2 == null) {
                var9 = 0.0;
            } else {
                var9 = get2.frames;
            }
        } else {
            return false;
        }
        return var9 < (sprLib.groups.get("lanceFauxDash_load") : LibGroup).anim.length - 20;
    }, true, null);
        this.spr.get_anim().registerStateAnim("lanceFauxDash_charge", 6, null, () -> this.cd.fastCheck.exists(186646528), true, null);
        this.spr.get_anim().registerStateAnim("stun", 7, null, () -> this.affects[8].length > 0, true, null);
        this.spr.get_anim().registerTransition("walk", "idle", "walk_toIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walk", "walk_toIdle", null, true, null);
        this.spr.get_anim().registerTransition("walkBack", "idle", "walkBack_toIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walkBack", "walkBack_toIdle", null, true, null);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/Adele_tracks.json", hxd.res.Resource));
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
        }
        if (this.sbFxAdd != null) {
            var sbFxAdd2: HSpriteBatch = this.sbFxAdd;
            if (sbFxAdd2 != null && sbFxAdd2.parent != null) {
                sbFxAdd2.parent.removeChild(sbFxAdd2);
            }
        }
        if (this.sbFxBack != null) {
            var sbFxBack2: HSpriteBatch = this.sbFxBack;
            if (sbFxBack2 != null && sbFxBack2.parent != null) {
                sbFxBack2.parent.removeChild(sbFxBack2);
            }
        }
        var fxDeath: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath);
        if (fxDeath != null) {
            if (fxDeath.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxDeath.pages[0], null);
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
            if (fxDeath.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFxAdd = new HSpriteBatch(fxDeath.pages[0], null);
            this.sbFxAdd.hasRotationScale = true;
            this.sbFxAdd.blendMode = h2d.BlendMode.Add;
            this._level.scroller.addChildAt(this.sbFxAdd, Const.DP_FOREGROUND_FX);
            if (fxDeath.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFxBack = new HSpriteBatch(fxDeath.pages[0], null);
            this.sbFxBack.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFxBack, Const.DP_ROOM_BACK_FX);
        }
        Assets.lib.get("atlas/AdeleSytheProjectile.atlas");
        Assets.lib.get("atlas/AdeleSythe.atlas");
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("scytheCombo");
        this.scytheCombo = super.createOldMobSkill(inf);
        this.scytheCombo.setTimers(inf.charge, this.adaptCDDuration(inf.coolDown), null);
        this.scytheCombo.addFrontRect(inf.radius, 10.0, null, null, null);
        this.scytheCombo.dynOnChargeStart = (__anon_30103).bind(__ClosureCtx_15270.Ctx(inf, this));
        this.scytheCombo.dynOnCharging = (this_) -> {
        var gameHero: en.Hero;
        var gameHero2: en.Hero;
        if (this.moveDest == null && this_ > 0.95) {
            var dir2: Int = this.dir;
            if (dir2 == -1) {
                gameHero = this._level.game.hero;
                this.moveDest = new tool.FPoint((this.arenaLeft.cx + 0.5) * 24.0, (gameHero.cy + gameHero.yr) * 24.0 - this.hei / 2.0 - 5.0);
            } else {
                gameHero2 = this._level.game.hero;
                this.moveDest = new tool.FPoint((this.arenaRight.cx + 0.5) * 24.0, (gameHero2.cy + gameHero2.yr) * 24.0 - this.hei / 2.0 - 5.0);
            }
            this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
            this.moveSpeed = cast(inf.props.move, Float);
        }
        return;
    };
        this.scytheCombo.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var fxId2: String = inf.fxId;
        var var49: Float = this.cx + this.xr;
        var var56: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var var64: Float = cast(inf.execAnimSpd, Float) * this.scytheCombo.getCastSpeed();
        this.scytheComboFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxDeath, fxId2, var49 * 24.0, var56 * 24.0, dir2, true, 99999, 1.0, var64);
        var loop2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        var cd2: tool.Cooldown = this.cd;
        var var86: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(752877568);
        if (get2 == null || var86 >= get2.frames || !false) {
            if (var86 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var86;
                } else {
                    cdInst = new tool.Cooldown.CdInst(752877568, var86);
                    cd2.fastCheck.set(752877568, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.lockAiS(99999.0);
        this.resistAllAffects();
        return;
    };
        this.scytheCombo.dynOnExecute = (__anon_30107).bind(__ClosureCtx_15270.Ctx(inf, this), _);
        this.scytheCombo.dynOnTouchEntity = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        tool.atk.AttackUtils.hit(a, this_);
        var cd2: tool.Cooldown = this.cd;
        var var26: Int = 754974720 | (this_.__uid & 2097151);
        var var30: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var26);
        if (get2 == null || var30 >= get2.frames || !false) {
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
                    cdInst = new tool.Cooldown.CdInst(var26, var30);
                    cd2.fastCheck.set(var26, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (Std.is(this_, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
            var stealSoulCount: Int = this.getStealSoulCount();
            this.stealSoul(stealSoulCount);
        }
        return;
    };
        this.scytheCombo.dynOnInterrupt = function(ratio: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.unlockAi();
        this.lockAiAdaptedS(0.5);
        var arg0Cd: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(748683264);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var28);
                    arg0Cd.fastCheck.set(748683264, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        var arg0ScytheCombo: tool.skill.OldMobSkill = this.scytheCombo;
        var secToFrames2: Float = arg0ScytheCombo.secToFrames(this.adaptCDDuration(this.scytheCombo.infos.coolDown));
        arg0ScytheCombo.coolDownF = secToFrames2;
        arg0ScytheCombo.onSetCooldown(secToFrames2);
        this.spr.get_anim().stopWithStateAnims();
        if (this.scytheComboFx != null) {
            this.scytheComboFx.kill();
            this.scytheComboFx = null;
        }
        this.resetMove();
        var arg0Cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(752877568);
        if (get3 != null) {
            arg0Cd2.cdList.remove(get3);
            get3.frames = 0.0;
            arg0Cd2.fastCheck.remove(get3.k);
        }
        this.resetAffectResist();
    };
        var preshotFxOffsetX: Int = 80;
        var preshotFxOffsetY: Int = -100;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bigScytheAtkDown");
        this.bigScytheAtkDown = super.createOldMobSkill(inf1);
        this.bigScytheAtkDown.setTimers(inf1.charge, this.adaptCDDuration(inf1.coolDown), null);
        this.bigScytheAtkDown.addFrontRect(inf1.radius, cast(inf1.props.height, Float), null, null, null);
        this.bigScytheAtkDown.dynOnChargeStart = (__anon_30110).bind(__ClosureCtx_15276.Ctx(this, preshotFxOffsetX, preshotFxOffsetY, inf1));
        this.bigScytheAtkDown.dynOnCharging = function(r: Float) {
        var var5: String;
        var var26: Int;
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var5 = anim.stack[0].group;
        } else {
            var5 = null;
        }
        if (var5 == "invocation_start" && this.spr.get_anim().getPlayRatio() >= 0.95) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var26 = this.dir;
            } else {
                var26 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var39: Int = (var26 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var39) {
                this.onDirChange(var39);
            }
            this.dir = var39;
        }
    };
        this.bigScytheAtkDown.dynOnAttackAnim = (__anon_30114).bind(__ClosureCtx_15279.Ctx(this, inf1));
        this.bigScytheAtkDown.dynOnExecute = (__anon_30116).bind(__ClosureCtx_15276.Ctx(this, preshotFxOffsetX, preshotFxOffsetY, inf1), _);
        this.bigScytheAtkDown.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        if (Std.is(inf, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
            var stealSoulCount: Int = this.getStealSoulCount();
            this.stealSoul(stealSoulCount);
        }
        return;
    };
        this.bigScytheAtkDown.dynOnInterrupt = function(ratio: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.lockAiAdaptedS(0.5 + Math.random() * 0.5);
        var arg0Cd: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(748683264);
        if (get2 == null || var25 >= get2.frames || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var25);
                    arg0Cd.fastCheck.set(748683264, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    };
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("bigScytheAtkUp");
        this.bigScytheAtkUp = super.createOldMobSkill(inf2);
        this.bigScytheAtkUp.setTimers(inf2.charge, this.adaptCDDuration(inf2.coolDown), null);
        this.bigScytheAtkUp.addFrontRect(inf2.radius, cast(inf2.props.height, Float), null, null, null);
        this.bigScytheAtkUp.dynOnChargeStart = () -> {
        this.bigScytheAtkUp.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        play2.play("fauchageUp_charge", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        this.scythePreshotFx_loop(inf2.charge, preshotFxOffsetX, preshotFxOffsetY, this.bigScytheAtkUp);
        return;
    };
        this.bigScytheAtkUp.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        var cd2: tool.Cooldown = this.cd;
        var var57: Float = Math.ffloor((this.spr.get_anim().getDurationF() - 1.0) * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(761266176);
        if (get2 == null || var57 >= get2.frames || !false) {
            if (var57 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var57;
                } else {
                    cdInst = new tool.Cooldown.CdInst(761266176, var57);
                    cd2.fastCheck.set(761266176, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var xFx: Float = (this.cx + this.xr) * 24.0 + this.dir * cast(inf2.props.x, Float);
        var yFx: Float = (this.cy + this.yr) * 24.0 + cast(inf2.props.y, Float);
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, inf2.fxId, xFx, yFx, this.dir, false, 0, 1.0, cast(inf2.execAnimSpd, Float) * this.bigScytheAtkUp.getCastSpeed());
        var cd4: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var123: Float = Math.ffloor((this.spr.get_anim().getDurationS(60.0) + 0.15) * cd3.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd4.fastCheck.get(748683264);
        if (get3 == null || var123 >= get3.frames || !false) {
            if (var123 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd4.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd4.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var123;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(748683264, var123);
                    cd4.fastCheck.set(748683264, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
        return;
    };
        this.bigScytheAtkUp.dynOnExecute = (__anon_30121).bind(__ClosureCtx_15276.Ctx(this, preshotFxOffsetX, preshotFxOffsetY, inf2), _);
        this.bigScytheAtkUp.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        if (Std.is(inf, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
            var stealSoulCount: Int = this.getStealSoulCount();
            this.stealSoul(stealSoulCount);
        }
        return;
    };
        this.bigScytheAtkUp.dynOnInterrupt = function(ratio: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.lockAiAdaptedS(0.5 + Math.random() * 0.5);
        var arg0Cd: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(748683264);
        if (get2 == null || var25 >= get2.frames || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var25);
                    arg0Cd.fastCheck.set(748683264, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    };
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("scytheThrow");
        this.scytheThrow = super.createOldMobSkill(inf3);
        this.scytheThrow.setTimers(inf3.charge, this.adaptCDDuration(inf3.coolDown), null);
        this.scytheThrow.dynOnChargeStart = (__anon_30124).bind(__ClosureCtx_15279.Ctx(this, inf3));
        this.scytheThrow.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        play2.play("lanceFaux_endNoSythe", 1, true);
        this.resistAllAffects();
        return;
    };
        this.scytheThrow.dynOnExecute = (__anon_30127).bind(__ClosureCtx_15279.Ctx(this, inf3), _);
        this.scytheThrow.dynOnInterrupt = function(ratio: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.resetAffectResist();
        this.lockAiAdaptedS(0.5);
        var arg0Cd: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(748683264);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var21);
                    arg0Cd.fastCheck.set(748683264, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    };
        var inf4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("soulShot");
        this.soulShot = super.createOldMobSkill(inf4);
        this.soulShot.setTimers(inf4.charge, this.adaptCDDuration(inf4.coolDown), null);
        this.soulShot.dynOnChargeStart = () -> {
        this.soulShot.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf4.chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        play2.play("teteChercheuse_charge", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
        }
        return;
    };
        this.soulShot.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
        }
        return;
    };
        this.soulShot.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        this.soulShot.playReleaseSfx(null, null, false, 0.0, null);
        var arg0Cd: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(763363328);
        if (get2 == null || var25 >= get2.frames || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(763363328, var25);
                    arg0Cd.fastCheck.set(763363328, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        this.lockAiAdaptedS(0.75 + Math.random() * 0.75);
    };
        this.soulShot.dynOnInterrupt = function(ratio: Float) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.currentAction == en.mob.boss.death.DeathAction.ScytheThrow) {
            var arg0Cd: tool.Cooldown = this.cd;
            var var21: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(184549376);
            if (get2 == null || var21 >= get2.frames || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(184549376, var21);
                        arg0Cd.fastCheck.set(184549376, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            this.lockAiS(0.6);
        } else {
            this.lockAiAdaptedS(0.6);
        }
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.resetAffectResist();
        var arg0Cd2: tool.Cooldown = this.cd;
        var var46: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(748683264);
        if (get3 == null || var46 >= get3.frames || !false) {
            if (var46 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    arg0Cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    arg0Cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var46;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(748683264, var46);
                    arg0Cd2.fastCheck.set(748683264, cdInst2);
                    arg0Cd2.cdList.push(cdInst2);
                }
            }
        }
    };
        var inf5: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("soulBlast");
        this.soulBlast = super.createOldMobSkill(inf5);
        this.soulBlast.setTimers(inf5.charge, this.adaptCDDuration(inf5.coolDown), null);
        this.soulBlast.addSurroundingCircle(inf5.radius);
        this.soulBlast.dynOnChargeStart = (__anon_30134).bind(__ClosureCtx_15279.Ctx(this, inf5));
        this.soulBlast.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf5.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf5.execAnimSpd, Float);
        }
        return;
    };
        this.soulBlast.dynOnExecute = (inf) -> {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.soulBlast.playReleaseSfx(null, null, false, 0.0, null);
        var currentAction2: en.mob.boss.death.DeathAction = this.currentAction;
        if (currentAction2 == en.mob.boss.death.DeathAction.ScytheThrow) {
            var cd2: tool.Cooldown = this.cd;
            var var51: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(184549376);
            if (get2 == null || var51 >= get2.frames || !false) {
                if (var51 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var51;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(184549376, var51);
                        cd2.fastCheck.set(184549376, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.lockAiS(0.6);
        } else {
            var var70: Float = 0.75 + Math.random() * 0.75;
            this.lockAiAdaptedS(var70);
        }
        this.currentAction = en.mob.boss.death.DeathAction.None;
        var cd3: tool.Cooldown = this.cd;
        var var85: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(748683264);
        if (get3 == null || var85 >= get3.frames || !false) {
            if (var85 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var85;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(748683264, var85);
                    cd3.fastCheck.set(748683264, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, inf5.radius * 24.0 * 1.3, 2.5, 1.5, null);
        var fx2: Fx = this._level.fx;
        var var143: Float = this.cx + this.xr;
        var var158: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var162: Float = inf5.radius * 24.0;
        if (this._infos == null) {
            var get4: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get4;
        }
        var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
        if (this._infos == null) {
            var get5: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get5;
        }
        fx2.deflagration(var143 * 24.0, var158, var162, cast(glowInnerColor2, Int), cast(this._infos.glowOuterColor, Int));
        this._level.fx.deathSoulsScatter(this.sbFxBack, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, inf5.radius * 24.0);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        return;
    };
        this.soulBlast.dynOnTouchEntity = (inf) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf5.power, null);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, inf);
        return;
    };
        this.soulBlast.dynOnInterrupt = function(ratio: Float) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.currentAction == en.mob.boss.death.DeathAction.ScytheThrow) {
            var arg0Cd: tool.Cooldown = this.cd;
            var var21: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(184549376);
            if (get2 == null || var21 >= get2.frames || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(184549376, var21);
                        arg0Cd.fastCheck.set(184549376, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            this.lockAiS(0.6);
        } else {
            this.lockAiAdaptedS(0.6);
        }
        this.currentAction = en.mob.boss.death.DeathAction.None;
        var arg0Cd2: tool.Cooldown = this.cd;
        var var46: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(748683264);
        if (get3 == null || var46 >= get3.frames || !false) {
            if (var46 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    arg0Cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    arg0Cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var46;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(748683264, var46);
                    arg0Cd2.fastCheck.set(748683264, cdInst2);
                    arg0Cd2.cdList.push(cdInst2);
                }
            }
        }
    };
        var inf6: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("soulUltimate");
        this.soulUltimate = super.createOldMobSkill(inf6);
        this.soulUltimate.setTimers(inf6.charge, this.adaptCDDuration(inf6.coolDown), null);
        this.soulUltimate.ignoreInterrupt = true;
        this.soulUltimate.dynOnChargeStart = () -> {
        var var23: Float;
        var var69: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var hitFrame2: Int;
        var var16: Int;
        var var46: (Void -> Float);
        var var48: ((Float) -> Void);
        this.soulUltimate.playChargeSfx(null, null, false, 0.0, null);
        var loop2: AnimManager = this.spr.get_anim().play(inf6.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(inf6.chargeAnimSpd, Float);
        }
        for (orb in this.soulOrbs) {
            orb.speed = 0.2;
            var23 = inf6.charge;
            var69 = inf6;
            hitFrame2 = var69.hitFrame;
            var23 -= var69.hitFrame / 60.0;
            var23 -= 0.7;
            orb.startSpiral(var23);
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var16 = this.dir;
        } else {
            var23 = this.cx;
            var23 += this.xr;
            var23 *= 24.0;
            var16 = ((gameHero.cx + gameHero.xr) * 24.0 < var23 ? -1 : 1);
        }
        var16 = (var16 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var16) {
            this.onDirChange(var16);
        }
        this.dir = var16;
        this.ultiDarkness = new h2d.Graphics(null);
        this.ultiDarkness.blendMode = h2d.BlendMode.Alpha;
        this.ultiDarkness.beginFill(0, 1.0);
        var viewport2: Viewport = this._level.viewport;
        var viewport3: Viewport = this._level.viewport;
        this.ultiDarkness.drawRect(viewport2.realX - viewport2.wid * 0.5 - 50.0, viewport3.realY - viewport3.hei * 0.5 - 50.0, this._level.viewport.wid + 100, this._level.viewport.hei + 100);
        this.ultiDarkness.endFill();
        this._level.scroller.addChildAt(this.ultiDarkness, Const.DP_ROOM_MAIN);
        this._level.scroller.under(this.ultiDarkness);
        var viewport4: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport4.tw;
        var var45: (Void -> Dynamic) = () -> viewport4.zoom;
        if (var45 == null) {
            var46 = null;
        } else {
            var46 = (__anon_6276).bind(var45);
        }
        var var47: ((Dynamic) -> Void) = (var1) -> viewport4.set_zoom(cast(var1, Float));
        if (var47 == null) {
            var48 = null;
        } else {
            var48 = (__anon_6278).bind(var47, _);
        }
        tw2.create_(var46, var48, null, 1.2, null, 3000.0).update(viewport4.updateSizes);
        HUD.ME.hide(null);
        return;
    };
        this.soulUltimate.dynOnCharging = function(r: Float) {
        var var2: Float = r * 3.0;
        this.ultiDarkness.alpha = (var2 < 0.05 ? 0.05 : (var2 > 1.0 ? 1.0 : var2));
        var var15: Float = 1.0 - r * 3.0;
        this._level.lDisp.tgSmoke.alpha = (var15 < 0.0 ? 0.0 : (var15 > 1.0 ? 1.0 : var15));
    };
        this.soulUltimate.dynOnAttackAnim = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var fxUlti: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, inf6.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, cast(inf6.execAnimSpd, Float) * this.soulUltimate.getCastSpeed());
        var play2: AnimManager = this.spr.get_anim().play(inf6.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf6.execAnimSpd, Float);
        }
        fxUlti.set_lifeF(this.spr.get_anim().getDurationF());
        var cd2: tool.Cooldown = this.cd;
        var var84: Float = Math.ffloor(this.spr.get_anim().getDurationF() * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(748683264);
        if (get2 == null || var84 >= get2.frames || !false) {
            if (var84 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var84;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var84);
                    cd2.fastCheck.set(748683264, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.resetSoulLevel();
        return;
    };
        this.soulUltimate.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.CdInst;
        var var45: (Void -> Float);
        var var47: ((Float) -> Void);
        var var195: (Void -> Float);
        var var197: ((Float) -> Void);
        var cdInst2: tool.Cooldown.CdInst;
        this.soulUltimate.playReleaseSfx(null, null, false, 0.0, null);
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.lockAiS(2.5);
        var arg0Cd: tool.Cooldown = this.cd;
        var var79: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(748683264);
        if (get2 == null || var79 >= get2.frames || !false) {
            if (var79 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var79;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var79);
                    arg0Cd.fastCheck.set(748683264, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
        var arg0Cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(717225984);
        if (get3 != null) {
            arg0Cd2.cdList.remove(get3);
            get3.frames = 0.0;
            arg0Cd2.fastCheck.remove(get3.k);
        }
        this.endHeroChoke();
        var arg0UltiDarkness: h2d.Graphics = this.ultiDarkness;
        if (arg0UltiDarkness != null && arg0UltiDarkness.parent != null) {
            arg0UltiDarkness.parent.removeChild(arg0UltiDarkness);
        }
        this.ultiDarkness = null;
        this._level.lDisp.tgSmoke.alpha = 1.0;
        var var106: pr.Level = this._level;
        var var110: Float = this.cx + this.xr;
        var var121: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        FlashLight.create(var106, var110 * 24.0, var121, cast(this._infos.glowOuterColor, Int), 240.0, 5.0, 0.5, null);
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0, 1.0, 0.5);
        this._level.fx.customMask(16711680, 0.5, 0.0, 0.1, 0.15, null);
        this._level.viewport.shakeS(2.0, 2.0, 0.3);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var44: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var44 == null) {
            var45 = null;
        } else {
            var45 = () -> cast(var44(), Float);
        }
        var var46: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var47 = var46;
        tw2.create_(var45, var47, null, 1.0, null, 300.0).update(viewport2.updateSizes);
        Boot.ME.slowMoTweenie(0.0, 0.1, 0.5, 0.1, TType.TEaseOut, TType.TEaseIn);
        this._level.scroller.lightningPos = this._level.viewport.getNormalizeScreenPos((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var tw3: Tweenie = this._level.tw;
        var var194: (Void -> Dynamic) = () -> this._level.scroller.lightningAmount;
        if (var194 == null) {
            var195 = null;
        } else {
            var195 = () -> cast(var194(), Float);
        }
        var var196: ((Dynamic) -> Void) = (_setV) -> this._level.scroller.lightningAmount = cast(_setV, Float);
        var197 = var196;
        var _tween: Tween = Tweenie.inlineL357(tw3, var195, var197, cast 1, 0.0, 600.0);
        HUD.ME.show(null);
        for (pet in (cast pr.Level.inlineL41(this._level.entitiesByClass, 48197) : Array<en.Pet>)) {
            pet.depop();
            this._level.game.hero.startCooldownForItem(pet.item, null);
        }
        for (pet1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35936) : Array<en.pet.PetMob>)) {
            pet1.depop();
            this._level.game.hero.startCooldownForItem(pet1.item, null);
        }
        for (active in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30318) : Array<en.Active>)) {
            if (active != null && !active.destroyed) {
                if (Std.is(active, en.active.EtheralDoorSocle)) {
                    (cast active : en.active.EtheralDoorSocle).door.kill();
                }
                active.kill();
                this._level.game.hero.startCooldownForItem(active.item, null);
            }
        }
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        var var263: Float = Math.ffloor(0.5 * this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = heroCd.fastCheck.get(765460480);
        if (get4 == null || var263 >= get4.frames || !false) {
            if (var263 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    heroCd.cdList.remove(get4);
                    get4.frames = 0.0;
                    heroCd.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var263;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(765460480, var263);
                    heroCd.fastCheck.set(765460480, cdInst2);
                    heroCd.cdList.push(cdInst2);
                }
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(null, this._level.game.hero.maxLife * 0.9, null);
        if (this._level.game.hero.life < cast(atk.baseDmg, Float) * this._level.game.hero.getDamageReduction(atk) * this._level.game.hero.inventory.getDamageReduction()) {
            this._level.game.hero.kill();
        } else {
            tool.atk.AttackUtils.hit(atk, this._level.game.hero);
            this._level.game.hero.setLifeAndRally(this._level.game.hero.life, 0);
        }
    };
    }

    public function applyBossRushModifier(bossRushProps: { @:optional var buff: Null<Float>; @:optional var cd: Null<Float>; @:optional var charge: Null<Float>; @:optional var delay: Null<Float>; @:optional var extraAtk: Null<Bool>; @:optional var extraMob0: Null<Bool>; @:optional var extraMob1: Null<Bool>; @:optional var heal: Null<Float>; @:optional var invincibility: Null<Bool>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var mul: Null<Float>; @:optional var speed: Null<Float>; @:optional var teleportExit: Null<Bool>; }): Void {
        this.bossRushModifiers.enabled = true;
        super.setColorMap("Adele", "bossRushHard", null);
        this.multGlobalCD = 0.5;
    }

    public function adaptCDDuration(duration: Float): Float {
        if (this.bossRushModifiers.enabled) {
            return duration * this.bossRushModifiers.cdMul;
        }
        return duration;
    }

    public function adaptLockDuration(duration: Float): Float {
        if (this.bossRushModifiers.enabled) {
            return duration * this.bossRushModifiers.lockMul;
        }
        return duration;
    }

    public override function lockAiS(sec: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(54525952);
        if (get2 == null || var18 >= get2.frames) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(54525952, var18);
                    cd2.fastCheck.set(54525952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function lockAiAdaptedS(sec: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(this.adaptLockDuration(sec) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(54525952);
        if (get2 == null || var19 >= get2.frames) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    cdInst = new tool.Cooldown.CdInst(54525952, var19);
                    cd2.fastCheck.set(54525952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function scythePreshotFx_loop(duration: Float, preshotFxOffsetX: Int, preshotFxOffsetY: Int, mobAttack: tool.skill.OldMobSkill): Void {
        var fx2: Fx = this._level.fx;
        var sbFx2: HSpriteBatch = this.sbFx;
        var var57: Float = this.cx + this.xr;
        var var62: Float = this.cy + this.yr;
        var dir2: Int = this.dir;
        var secToFrames2: Float = this._level.fx.secToFrames(duration);
        var preshotFx0: HParticle = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_loop", var57 * 24.0, var62 * 24.0, dir2, true, Std.int(secToFrames2), 1.0, 0.8 + Math.random() * 0.3999999999999999);
        preshotFx0.fadeOutSpeed = 99.0;
        preshotFx0.x = (this.cx + this.xr) * 24.0 + this.dir * preshotFxOffsetX;
        preshotFx0.y = this.groundY + preshotFxOffsetY;
        preshotFx0.onUpdate = (__anon_30150).bind(__ClosureCtx_15290.Ctx(preshotFxOffsetX, preshotFxOffsetY, mobAttack, this), _);
        var fx3: Fx = this._level.fx;
        var sbFx3: HSpriteBatch = this.sbFx;
        var var86: Float = this.cx + this.xr;
        var var92: Float = this.cy + this.yr;
        var dir3: Int = this.dir;
        var secToFrames3: Float = this._level.fx.secToFrames(duration);
        var preshotFx1: HParticle = fx3.playDynamicAtlasAnim(sbFx3, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_loop", var86 * 24.0, var92 * 24.0, dir3, true, Std.int(secToFrames3), 1.0, 0.8 + Math.random() * 0.3999999999999999);
        preshotFx1.fadeOutSpeed = 99.0;
        preshotFx1.x = preshotFx0.x + this.dir * preshotFxOffsetX * 1.5;
        preshotFx1.y = this.groundY + preshotFxOffsetY;
        preshotFx1.onUpdate = (__anon_30151).bind(__ClosureCtx_15292.Ctx(preshotFxOffsetX, preshotFxOffsetY, mobAttack, preshotFx0, this), _);
        var fx4: Fx = this._level.fx;
        var sbFx4: HSpriteBatch = this.sbFx;
        var var122: Float = this.cx + this.xr;
        var var128: Float = this.cy + this.yr;
        var dir4: Int = this.dir;
        var secToFrames4: Float = this._level.fx.secToFrames(duration);
        var preshotFx2: HParticle = fx4.playDynamicAtlasAnim(sbFx4, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_loop", var122 * 24.0, var128 * 24.0, dir4, true, Std.int(secToFrames4), 1.0, 0.8 + Math.random() * 0.3999999999999999);
        preshotFx2.fadeOutSpeed = 99.0;
        preshotFx2.x = preshotFx1.x + this.dir * preshotFxOffsetX * 1.5;
        preshotFx2.y = this.groundY + preshotFxOffsetY;
        preshotFx2.onUpdate = (__anon_30152).bind(__ClosureCtx_15294.Ctx(preshotFxOffsetX, preshotFxOffsetY, mobAttack, this, preshotFx1), _);
    }

    public function scythePreshotFx_exec(preshotFxOffsetX: Int, preshotFxOffsetY: Int, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        var preshotFx0: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, 1.0);
        preshotFx0.x = (this.cx + this.xr) * 24.0 + this.dir * preshotFxOffsetX;
        preshotFx0.onUpdate = (this_) -> this_.y = this.groundY + preshotFxOffsetY;
        var preshotFx1: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, 0.6);
        preshotFx1.x = preshotFx0.x + this.dir * preshotFxOffsetX * 1.5;
        preshotFx1.onUpdate = (this_) -> this_.y = this.groundY + preshotFxOffsetY;
        var preshotFx2: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 0, 1.0, 0.3);
        preshotFx2.x = preshotFx1.x + this.dir * preshotFxOffsetX * 1.5;
        preshotFx2.onUpdate = (this_) -> this_.y = this.groundY + preshotFxOffsetY;
        var gradientHei: Int = 960;
        var preshotFx_gradient: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_gradient", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        preshotFx_gradient.x = (this.cx + this.xr) * 24.0 + this.dir * inf.radius * 24.0 * 0.5;
        preshotFx_gradient.y = this.groundY - gradientHei * 0.5;
        preshotFx_gradient.scaleX = this.dir * inf.radius * 24.0 / preshotFx_gradient.t.width;
        preshotFx_gradient.scaleY = gradientHei / preshotFx_gradient.t.height;
        var preshotFx_gradientBorderR: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_gradientBorder", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        var tHeight: Int = preshotFx_gradient.t.height;
        preshotFx_gradientBorderR.scaleX = preshotFx_gradientBorderR.scaleY = gradientHei / tHeight;
        var var218: Float = preshotFx_gradient.t.width * preshotFx_gradient.scaleX * 0.5;
        var var225: Float = preshotFx_gradientBorderR.t.width * preshotFx_gradientBorderR.scaleX * 0.6;
        preshotFx_gradientBorderR.x = preshotFx_gradient.x + (var218 < 0.0 ? -var218 : var218) + (var225 < 0.0 ? -var225 : var225);
        preshotFx_gradientBorderR.y = this.groundY - gradientHei * 0.5;
        var preshotFx_gradientBorderL: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "FXAtkfauchagePreshot_gradientBorder", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
        preshotFx_gradientBorderL.scaleY = gradientHei / preshotFx_gradient.t.height;
        preshotFx_gradientBorderL.scaleX = -preshotFx_gradientBorderL.scaleY;
        var var276: Float = preshotFx_gradient.t.width * preshotFx_gradient.scaleX * 0.5;
        var var283: Float = preshotFx_gradientBorderL.t.width * preshotFx_gradientBorderL.scaleX * 0.6;
        preshotFx_gradientBorderL.x = preshotFx_gradient.x - (var276 < 0.0 ? -var276 : var276) - (var283 < 0.0 ? -var283 : var283);
        preshotFx_gradientBorderL.y = this.groundY - gradientHei * 0.5;
    }

    public override function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) > 0.0;
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
        super.get_mvFly().onTargetReached = function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd3: tool.Cooldown;
        var var113: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var arg0Cd4: tool.Cooldown;
        var var163: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        if (this.moveDest != null) {
            this.setPosPixel(this.moveDest.x, this.moveDest.y + (this.cy + this.yr) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
        }
        this.resetMove();
        if (this.phases[this.bossLevel] == 0) {
            var arg0Cd: tool.Cooldown = this.cd;
            var var69: Float = Math.ffloor((1.0 + Math.random() * 2.0) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(748683264);
            if (get2 == null || var69 >= get2.frames || !false) {
                if (var69 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var69;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(748683264, var69);
                        arg0Cd.fastCheck.set(748683264, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            return;
        }
        if (this.cd.fastCheck.exists(752877568)) {
            var arg0Cd2: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = arg0Cd2.fastCheck.get(752877568);
            if (get3 != null) {
                arg0Cd2.cdList.remove(get3);
                get3.frames = 0.0;
                arg0Cd2.fastCheck.remove(get3.k);
            }
            this.unlockAi();
            if (this.scytheComboFx != null) {
                this.scytheComboFx.kill();
                this.scytheComboFx = null;
            }
            if (this.scytheThrow.isReady() && Math.random() < 0.5) {
                this.lockAiS(0.1);
                arg0Cd3 = this.cd;
                var113 = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = arg0Cd3.fastCheck.get(748683264);
                if (get4 == null || var113 >= get4.frames || !false) {
                    if (var113 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            arg0Cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            arg0Cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var113;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(748683264, var113);
                            arg0Cd3.fastCheck.set(748683264, cdInst2);
                            arg0Cd3.cdList.push(cdInst2);
                        }
                    }
                }
            } else {
                this.currentAction = en.mob.boss.death.DeathAction.None;
                this.spr.get_anim().play("hacheMenu_deleteSythe", null, null);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxAtkhacheMenu_deleteSythe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                this.resetMove();
                this.lockAiAdaptedS(0.8 + Math.random() * 0.5);
                this.resetAffectResist();
                arg0Cd4 = this.cd;
                var163 = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
                get5 = arg0Cd4.fastCheck.get(748683264);
                if (get5 == null || var163 >= get5.frames || !false) {
                    if (var163 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            arg0Cd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            arg0Cd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var163;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(748683264, var163);
                            arg0Cd4.fastCheck.set(748683264, cdInst3);
                            arg0Cd4.cdList.push(cdInst3);
                        }
                    }
                }
            }
            return;
        }
        this.lockAiAdaptedS(0.4);
        var arg0Cd5: tool.Cooldown = this.cd;
        var var193: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get6: tool.Cooldown.CdInst = arg0Cd5.fastCheck.get(748683264);
        if (get6 == null || var193 >= get6.frames || !false) {
            if (var193 <= 0.0 && get6 != null) {
                if (get6 != null) {
                    arg0Cd5.cdList.remove(get6);
                    get6.frames = 0.0;
                    arg0Cd5.fastCheck.remove(get6.k);
                }
            } else {
                if (get6 != null) {
                    get6.frames = var193;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(748683264, var193);
                    arg0Cd5.fastCheck.set(748683264, cdInst4);
                    arg0Cd5.cdList.push(cdInst4);
                }
            }
        }
    };
    }

    public override function setReady(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.setReady();
        var cd2: tool.Cooldown = this.cd;
        var var16: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(717225984);
        if (get2 == null || var16 >= get2.frames || !false) {
            if (var16 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var16;
                } else {
                    cdInst = new tool.Cooldown.CdInst(717225984, var16);
                    cd2.fastCheck.set(717225984, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.initMove();
    }

    public override function fixedUpdate(): Void {
        var bossSpot: Marker;
        var moveDestX: Int;
        var moveDestY: Int;
        var var88: Int;
        var var117: Float;
        var var30: Bool;
        var var130: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var146: Bool;
        var var152: Int;
        var var184: Bool;
        var var189: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var shootAng: Float;
        var a: tool.atk.AttackData;
        var b: en.bu.HomingSoul;
        var bSpr: HSprite;
        var cd5: tool.Cooldown;
        var var303: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var cd7: tool.Cooldown;
        var var343: Float;
        var var347: Bool;
        var var352: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var372: tool.Team;
        var e1: Entity;
        var cd8: tool.Cooldown;
        var var382: Int;
        var cdBaseFps: Float;
        var var60: Bool;
        var var390: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var var407: Bool;
        var anim: AnimManager;
        var var433: Bool;
        super.fixedUpdate();
        if (!super.combatStarted()) {
            return;
        }
        if (this.cd.fastCheck.exists(1595932672)) {
            if (this.cd.fastCheck.exists(1598029824) && !this.move.hasTarget()) {
                bossSpot = this.bossRoom.getMarker("BossSpot", null, false);
                moveDestX = this.bossRoom.x + bossSpot.cx;
                moveDestY = this.bossRoom.y + bossSpot.cy - 3;
                this.move.gotoPixel(moveDestX * 24, moveDestY * 24, true);
                this.move.speed = 0.17;
            }
            return;
        }
        if (this.phases[this.bossLevel] == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var88 = this.dir;
            } else {
                var88 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var101: Int = (var88 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var101) {
                this.onDirChange(var101);
            }
            this.dir = var101;
        }
        if (this.sicklesEnabled) {
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            if (this.phases[this.bossLevel] == 0) {
                var117 = 5.0 + Math.random() * 3.0;
            } else {
                var117 = 10.0 + Math.random() * 4.0;
            }
            var var123: Float = var117 * cd2.baseFps;
            if (cd3.fastCheck.exists(717225984)) {
                var30 = true;
            } else {
                var130 = Math.ffloor(var123 * 1000.0) / 1000.0;
                get2 = cd3.fastCheck.get(717225984);
                if (get2 == null || var130 >= get2.frames || !false) {
                    if (var130 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var130;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(717225984, var130);
                            cd3.fastCheck.set(717225984, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                var30 = false;
            }
            var146 = !var30;
        } else {
            var146 = false;
        }
        if (var146) {
            this.spawnSickles();
        }
        if (this.cd.fastCheck.exists(184549376)) {
            var scythe2: en.mob.boss.death.DeathScythe = this.scythe;
            if (scythe2 == null) {
                var152 = this.dir;
            } else {
                var152 = ((scythe2.cx + scythe2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var166: Int = (var152 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var166) {
                this.onDirChange(var166);
            }
            this.dir = var166;
            return;
        }
        if (this.cd.fastCheck.exists(763363328)) {
            var cd4: tool.Cooldown = this.cd;
            var var180: Float = 0.19 / this.speedMul * this.cd.baseFps;
            if (cd4.fastCheck.exists(1600126976)) {
                var184 = true;
            } else {
                var189 = Math.ffloor(var180 * 1000.0) / 1000.0;
                get3 = cd4.fastCheck.get(1600126976);
                if (get3 == null || var189 >= get3.frames || !false) {
                    if (var189 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd4.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd4.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var189;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1600126976, var189);
                            cd4.fastCheck.set(1600126976, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                var184 = false;
            }
            if (!var184) {
                if (this.dir > 0) {
                    shootAng = Math.PI / 8.0 - this.shotSouls * Math.PI / 12.0;
                } else {
                    shootAng = Math.PI - Math.PI / 8.0 + this.shotSouls * Math.PI / 12.0;
                }
                a = tool.atk.AttackUtils.createFromMob(this, this.soulShot.infos.power, null);
                a.addTag(14);
                b = new en.bu.HomingSoul(this, a, this._level.game.hero, shootAng, cast(this.soulShot.infos.props.speed, Float), cast(this.soulShot.infos.props.duration, Float));
                b.init();
                this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                b.tail = en.BulletTail.Line(30719, 1.0, cast 3);
                bSpr = b.spr;
                bSpr.posChanged = true;
                bSpr.scaleX = 1.0;
                bSpr.posChanged = true;
                bSpr.scaleY = 1.0;
                this.shotSouls++;
            }
            return;
        }
        if (this.cd.fastCheck.exists(752877568)) {
            if (this.affects[8].length > 0) {
                this.currentAction = en.mob.boss.death.DeathAction.None;
                this.spr.get_anim().stopWithStateAnims();
                if (this.scytheComboFx != null) {
                    this.scytheComboFx.kill();
                    this.scytheComboFx = null;
                }
                this.resetMove();
                this.lockAiAdaptedS(0.5);
                cd5 = this.cd;
                var303 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd5.fastCheck.get(748683264);
                if (get4 == null || var303 >= get4.frames || !false) {
                    if (var303 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd5.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd5.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var303;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(748683264, var303);
                            cd5.fastCheck.set(748683264, cdInst3);
                            cd5.cdList.push(cdInst3);
                        }
                    }
                }
                cd6 = this.cd;
                get5 = cd6.fastCheck.get(752877568);
                if (get5 != null) {
                    cd6.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd6.fastCheck.remove(get5.k);
                }
                this.resetAffectResist();
                return;
            }
            inf = this.scytheCombo.infos;
            cd7 = this.cd;
            var343 = cast(inf.props.tick, Float) / this.speedMul * this.cd.baseFps;
            if (cd7.fastCheck.exists(754974720)) {
                var347 = true;
            } else {
                var352 = Math.ffloor(var343 * 1000.0) / 1000.0;
                get6 = cd7.fastCheck.get(754974720);
                if (get6 == null || var352 >= get6.frames || !false) {
                    if (var352 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd7.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd7.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var352;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(754974720, var352);
                            cd7.fastCheck.set(754974720, cdInst4);
                            cd7.cdList.push(cdInst4);
                        }
                    }
                }
                var347 = false;
            }
            if (!var347) {
                if (this._team == null) {
                    e = null;
                } else {
                    var372 = this._team;
                    e = var372.opponentsIterator.reset(var372);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    if (this.scytheCombo.getTouchingAreaFor(e1) != null) {
                        cd8 = this.cd;
                        var382 = 754974720 | (e1.__uid & 2097151);
                        cdBaseFps = this.cd.baseFps;
                        if (cd8.fastCheck.exists(var382)) {
                            var60 = true;
                        } else {
                            var390 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                            get7 = cd8.fastCheck.get(var382);
                            if (get7 == null || var390 >= get7.frames || !false) {
                                if (var390 <= 0.0 && get7 != null) {
                                    if (get7 != null) {
                                        cd8.cdList.remove(get7);
                                        get7.frames = 0.0;
                                        cd8.fastCheck.remove(get7.k);
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var390;
                                    } else {
                                        cdInst5 = new tool.Cooldown.CdInst(var382, var390);
                                        cd8.fastCheck.set(var382, cdInst5);
                                        cd8.cdList.push(cdInst5);
                                    }
                                }
                            }
                            var60 = false;
                        }
                        var407 = !var60;
                    } else {
                        var407 = false;
                    }
                    if (var407) {
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        tool.atk.AttackUtils.hit(a, e1);
                        if (Std.is(e1, en.Hero) && (a.hitResult == HitResult.Normal || a.hitResult == HitResult.Critical)) {
                            this.stealSoul(this.getStealSoulCount());
                        }
                    }
                }
            }
        }
        if (this.isChokingHero) {
            anim = this._level.game.hero.spr.get_anim();
            var433 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "Choke");
        } else {
            var433 = false;
        }
        if (var433) {
            this._level.game.hero.spr.get_anim().play("Choke", null, null).loop(null);
        }
        this.movementUpdate();
    }

    public override function postUpdate(): Void {
        var var3: Float;
        var var27: Float;
        var var10: AnimManager;
        var var52: Bool;
        super.postUpdate();
        if (this.scytheComboFx != null) {
            var scytheComboFx2: HParticle = this.scytheComboFx;
            if (this.spr != null) {
                var3 = this.spr.x;
            } else {
                var3 = (this.cx + this.xr) * 24.0;
            }
            scytheComboFx2.x = var3;
            if (this.spr != null) {
                var27 = this.spr.y;
            } else {
                var27 = (this.cy + this.yr) * 24.0;
            }
            scytheComboFx2.y = var27;
        }
        if (this.dir != this.oldDir) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "walk") {
                    var10 = this.spr.get_anim();
                    var52 = !var10.destroyed && var10.stack.length > 0 && var10.stack[0].group == "walkBack";
                } else {
                    var52 = true;
                }
            } else {
                var10 = this.spr.get_anim();
                var52 = !var10.destroyed && var10.stack.length > 0 && var10.stack[0].group == "walkBack";
            }
        } else {
            var52 = false;
        }
        if (var52) {
            this.spr.get_anim().play("walk_flipSide", null, null);
        }
        this.oldDir = this.dir;
    }

    public override function destroy(): Void {
        super.destroy();
        for (orb in this.soulOrbs) {
            orb.destroy();
        }
        this.soulOrbs = ([] : Array<en.mob.boss.death.SoulOrb>);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
        }
        if (this.sbFxAdd != null) {
            var sbFxAdd2: HSpriteBatch = this.sbFxAdd;
            if (sbFxAdd2 != null && sbFxAdd2.parent != null) {
                sbFxAdd2.parent.removeChild(sbFxAdd2);
            }
        }
        if (this.sbFxBack != null) {
            var sbFxBack2: HSpriteBatch = this.sbFxBack;
            if (sbFxBack2 != null && sbFxBack2.parent != null) {
                sbFxBack2.parent.removeChild(sbFxBack2);
            }
        }
    }

    public override function behaviourAi(): Void {
        this.actionUpdate();
    }

    public override function onScream(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onScream();
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        this._level.fx.scream(super.get_headX() + 20 * this.dir, super.get_headY() + 35.0, this.dir, 1.2, 8);
        this.spr.get_anim().play("scream", null, null);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/purpleDLC_Death_interphaseScream.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var cd2: tool.Cooldown = this.cd;
        var var55: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1602224128);
        if (get2 == null || var55 >= get2.frames || !false) {
            if (var55 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var55;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1602224128, var55);
                    cd2.fastCheck.set(1602224128, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.setAffectS(28, 2.0, 0.0, null);
        this.destroySickles();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var151: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "bsadDeleteScytheFx":
                this.spr.get_anim().play("fauchageDown_deleteSythe", null, null);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxAtkfauchageDown_deleteSythe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
            case "bsauDeleteScytheFx":
                this.spr.get_anim().play("fauchageUp_deleteSythe", null, null);
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fxAtkfauchageUp_deleteSythe", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
            case "goToScythe":
                var scythe2: en.mob.boss.death.DeathScythe = this.scythe;
                var scythe3: en.mob.boss.death.DeathScythe = this.scythe;
                this.moveDest = new tool.FPoint((scythe2.cx + scythe2.xr) * 24.0, (scythe3.cy + scythe3.yr) * 24.0 - scythe3.hei * 0.5);
                this.moveSpeed = 7.0;
                this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
                var cd2: tool.Cooldown = this.cd;
                var var126: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(186646528);
                if (get2 == null || var126 >= get2.frames || !false) {
                    if (var126 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var126;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(186646528, var126);
                            cd2.fastCheck.set(186646528, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            case "shootingSouls":
                if (this.currentAction != en.mob.boss.death.DeathAction.ScytheThrow && this.currentAction != en.mob.boss.death.DeathAction.ScytheCombo) {
                    this.lockAiAdaptedS(0.6);
                } else {
                    cd3 = this.cd;
                    var151 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(184549376);
                    if (get3 == null || var151 >= get3.frames || !false) {
                        if (var151 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var151;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(184549376, var151);
                                cd3.fastCheck.set(184549376, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.lockAiS(0.6);
                }
                this.currentAction = en.mob.boss.death.DeathAction.None;
                var cd4: tool.Cooldown = this.cd;
                var var183: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(748683264);
                if (get4 == null || var183 >= get4.frames || !false) {
                    if (var183 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var183;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(748683264, var183);
                            cd4.fastCheck.set(748683264, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                this.shotSouls = 0;
                this.resetAffectResist();
        }
    }

    public override function bossLevelUp(): Void {
        this.bossLevel++;
        this.lockAiS(1.1);
        if (this.life > 0 && !this.destroyed) {
            this.onScream();
        }
        this.onBossLevelUp();
    }

    public override function canLevelUp(): Bool {
        return !super.hasSkillCharging() && this.life > 0 && !this._level.game.hasCinematic() && this.currentAction == en.mob.boss.death.DeathAction.None;
    }

    public override function onBossLevelUp(): Void {
        super.onBossLevelUp();
        this.resetMove();
        this.resetAffectResist();
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.nextAction = en.mob.boss.death.DeathAction.None;
        this.forcedAction = en.mob.boss.death.DeathAction.None;
        if (this.scythe != null) {
            this.scythe.destroy();
            this.scythe = null;
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(184549376);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(186646528);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        if (this.scytheComboFx != null) {
            this.scytheComboFx.kill();
            this.scytheComboFx = null;
        }
        var var38: Int = this.phases[this.bossLevel];
        switch (var38) {
            case 0:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = true;
                this.scytheCombo.active = false;
                this.bigScytheAtkDown.active = false;
                this.bigScytheAtkUp.active = false;
                this.scytheThrow.active = false;
                this.soulShot.active = false;
                this.soulBlast.active = false;
                this.soulUltimate.active = false;
            case 1:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = false;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = false;
                this.bigScytheAtkDown.active = false;
                this.bigScytheAtkUp.active = false;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
                this.forcedAction = en.mob.boss.death.DeathAction.ScytheThrow;
            case 2:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = false;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = false;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = false;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
                this.forcedAction = en.mob.boss.death.DeathAction.BigScytheAttack;
            case 3:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = false;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = true;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = true;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
                this.forcedAction = en.mob.boss.death.DeathAction.ScytheCombo;
            case 4:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = true;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = true;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = true;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
            case 5:
                this.speedMul = 1.0;
                this.scytheCombo.speedMod = this.speedMul;
                this.bigScytheAtkDown.speedMod = this.speedMul;
                this.bigScytheAtkUp.speedMod = this.speedMul;
                this.scytheThrow.speedMod = this.speedMul;
                this.soulShot.speedMod = this.speedMul;
                this.soulBlast.speedMod = this.speedMul;
                this.sicklesEnabled = true;
                this.soulShot.active = true;
                this.soulBlast.active = true;
                this.scytheCombo.active = true;
                this.bigScytheAtkDown.active = true;
                this.bigScytheAtkUp.active = true;
                this.scytheThrow.active = true;
                this.soulUltimate.active = true;
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var sourceItemKind2: tool.InventItemKind;
        var var45: Bool;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        super.stopOverrideMusic();
        this.setAffectS(5, 99999.0, 0.0, null);
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.nextAction = en.mob.boss.death.DeathAction.None;
        this.forcedAction = en.mob.boss.death.DeathAction.None;
        this.resetSoulLevel();
        if (this.scythe != null) {
            this.scythe.destroy();
            this.scythe = null;
        }
        var cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(184549376);
        if (get3 != null) {
            cd2.cdList.remove(get3);
            get3.frames = 0.0;
            cd2.fastCheck.remove(get3.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(186646528);
        if (get4 != null) {
            cd3.cdList.remove(get4);
            get4.frames = 0.0;
            cd3.fastCheck.remove(get4.k);
        }
        this.sicklesEnabled = false;
        this.destroySickles();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 3370) : Array<en.bu.HomingSoul>)) {
            e.destroy();
        }
        if (this.scytheComboFx != null) {
            this.scytheComboFx.kill();
            this.scytheComboFx = null;
        }
        this._level.viewport.track(this, null);
        this.lockAiS(99999.0);
        var cd4: tool.Cooldown = this.cd;
        var var89: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(748683264);
        if (get5 == null || var89 >= get5.frames || !false) {
            if (var89 <= 0.0 && get5 != null) {
                if (get5 != null) {
                    cd4.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd4.fastCheck.remove(get5.k);
                }
            } else {
                if (get5 != null) {
                    get5.frames = var89;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(748683264, var89);
                    cd4.fastCheck.set(748683264, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
        var cd5: tool.Cooldown = this.cd;
        var var114: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get6: tool.Cooldown.CdInst = cd5.fastCheck.get(1595932672);
        if (get6 == null || var114 >= get6.frames || !false) {
            if (var114 <= 0.0 && get6 != null) {
                if (get6 != null) {
                    cd5.cdList.remove(get6);
                    get6.frames = 0.0;
                    cd5.fastCheck.remove(get6.k);
                }
            } else {
                if (get6 != null) {
                    get6.frames = var114;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(1595932672, var114);
                    cd5.fastCheck.set(1595932672, cdInst3);
                    cd5.cdList.push(cdInst3);
                }
            }
        }
        this.resetMove();
        var var32: String = null;
        var bossSpot: Marker = this.bossRoom.getMarker("BossSpot", null, false);
        var moveDestX: Int = this.bossRoom.x + bossSpot.cx;
        var moveDestY: Int = this.bossRoom.y + bossSpot.cy - 3;
        var destroyForceFields: (Void -> Void) = function() {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
            e.open();
        }
    };
        if (this.isChokingHero) {
            this.endHeroChoke();
        }
        for (chain in this.ultiChains) {
            chain.destroy();
        }
        var ultiChains2: Array<DeathChain> = cast this.ultiChains;
        ultiChains2.splice(0, ultiChains2.length);
        if (a != null && a.sourceItem != null) {
            var sourceItemKind: tool.InventItemKind = a.sourceItem.kind;
            switch (sourceItemKind) {
                case Weapon(enumParam273):
                    var32 = enumParam273;
                case Active(enumParam274):
                    var32 = enumParam274;
                case Talisman(enumParam275):
                    var32 = enumParam275;
                case BagItem(enumParam276):
                    var32 = enumParam276;
                case __D_Passive:
                    var32 = null;
                case Consumable(enumParam277):
                    var32 = enumParam277;
                case PreciousLoot(enumParam278):
                    var32 = enumParam278;
                case Meta(enumParam279):
                    var32 = enumParam279;
                case Perk(enumParam280):
                    var32 = enumParam280;
                case Skin(enumParam281):
                    var32 = enumParam281;
                case Head(enumParam282):
                    var32 = enumParam282;
                case Aspect(enumParam283):
                    var32 = enumParam283;
                case BossRushStatueUnlock(enumParam284):
                    var32 = enumParam284;
            }
            var var43: String = "SpawnCat";
            if (var32 != "SpawnCat") {
                sourceItemKind2 = a.sourceItem.kind;
                switch (sourceItemKind2) {
                    case Weapon(enumParam285):
                        var43 = enumParam285;
                    case Active(enumParam286):
                        var43 = enumParam286;
                    case Talisman(enumParam287):
                        var43 = enumParam287;
                    case BagItem(enumParam288):
                        var43 = enumParam288;
                    case __D_Passive:
                        var43 = null;
                    case Consumable(enumParam289):
                        var43 = enumParam289;
                    case PreciousLoot(enumParam290):
                        var43 = enumParam290;
                    case Meta(enumParam291):
                        var43 = enumParam291;
                    case Perk(enumParam292):
                        var43 = enumParam292;
                    case Skin(enumParam293):
                        var43 = enumParam293;
                    case Head(enumParam294):
                        var43 = enumParam294;
                    case Aspect(enumParam295):
                        var43 = enumParam295;
                    case BossRushStatueUnlock(enumParam296):
                        var43 = enumParam296;
                }
                var45 = var43 == "CatAttack";
            } else {
                var45 = true;
            }
        } else {
            var45 = false;
        }
        if (var45 && !this._level.game.isBossRush() && !this._level.game.isTraining()) {
            Achievements.setAchievement(EAchievement.FEAT_CAT_KILL_DEATH);
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_death_die1.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
        gc.cm.__add(function() {
        var play2: AnimManager = this.spr.get_anim().play("implosion", null, null);
        play2.play("implosion_loop", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
    }, 0, null);
        gc.cm.__add(() -> {
        var cx2: Int = this.cx;
        var var6: Int = (moveDestX < cx2 ? -1 : 1);
        var var8: Int = (var6 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var8) {
            this.onDirChange(var8);
        }
        this.dir = var8;
        return;
    }, 0, null);
        gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = arg0Cd.fastCheck.get(1598029824);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    arg0Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    arg0Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1598029824, var18);
                    arg0Cd.fastCheck.set(1598029824, cdInst);
                    arg0Cd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        gc.cm.__add((__anon_30162).bind(__ClosureCtx_15302.Ctx(this, gc)), 0, null);
        gc.cm.__add(() -> this.move.gotoPixel(moveDestX * 24, moveDestY * 24, true), 0, null);
        gc.cm.__add(() -> this.move.speed = 0.17, 0, null);
        gc.cm.__add(__anon_30166, 0, "targetReached");
        gc.cm.__add(__anon_30167, 500, null);
        gc.cm.__add(() -> destroyForceFields(), 0, null);
        gc.cm.__add(function() {
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
    }, 0, null);
        gc.cm.__add(() -> this.spr.get_anim().play("death_start", null, null).play("death_loop", 99999, true), 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_death_die2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
        gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_30174).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 0.85, null, 4000.0).update(viewport2.updateSizes);
    }, 0, null);
        gc.cm.__add(__anon_30175, 4000, null);
        gc.cm.__add(() -> this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxDeath, "fx_adeleDeath", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir), 0, null);
        gc.cm.__add(__anon_30177, 1000, null);
        gc.cm.__add(() -> this._level.scroller.lightningPos = this._level.viewport.getNormalizeScreenPos((this.cx + this.xr) * 24.0 + 96.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 192.0), 0, null);
        gc.cm.__add(function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this._level.tw;
        var var4: (Void -> Dynamic) = () -> this._level.scroller.lightningAmount;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this._level.scroller.lightningAmount = cast(_setV, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, cast 1, 0.0, TType.TEaseIn, 1000.0);
    }, 0, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(__anon_30183, 500, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        var var28: (Void -> Float);
        var var30: ((Float) -> Void);
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var27: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var27 == null) {
            var28 = null;
        } else {
            var28 = () -> cast(var27(), Float);
        }
        var var29: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var30 = var29;
        tw2.create_(var28, var30, null, 1.0, null, 4000.0).update(viewport2.updateSizes);
        this._level.game.delayer.addS(null, function() {
        if (this._level.viewport.tracked != this._level.game.hero) {
            this._level.viewport.track(this._level.game.hero, null);
        }
    }, 1.0);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            e.openAndUnlock();
        }
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_die.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
        super.giveAchievements();
    }

    public override function onTouch(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onTouch(e);
        if (e == this.scythe && this.cd.fastCheck.exists(186646528)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(186646528);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.scythe.destroy();
            this.scythe = null;
            this.resetMove();
            this.currentAction = en.mob.boss.death.DeathAction.None;
            this.lockAiAdaptedS(1.5 + Math.random());
            var cd3: tool.Cooldown = this.cd;
            var var35: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(748683264);
            if (get3 == null || var35 >= get3.frames || !false) {
                if (var35 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var35;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(748683264, var35);
                        cd3.fastCheck.set(748683264, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function getRandomDest(distMin: Float): tool.CPoint {
        var var23: Float;
        var var29: Float;
        var var33: Float;
        var var36: Float;
        var dist: Float;
        var ar: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        for (c in this.availableDests) {
            var23 = this.cx + this.xr;
            var29 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var33 = c.cx + 0.5;
            var36 = c.cy + 0.5;
            dist = Math.sqrt((var23 - var33) * (var23 - var33) + (var29 - var36) * (var29 - var36));
            if (dist >= distMin) {
                ar.push(c);
            }
        }
        if (ar.length == 0) {
            return this.getRandomDest(distMin * 0.5);
        }
        return this.rseed.arrayPick((cast ar : Array<Dynamic>));
    }

    public function movementUpdate(): Void {
        var var11: Array<tool.CPoint>;
        var var57: Float;
        var var63: Float;
        var var67: Float;
        var var70: Float;
        var var84: Array<tool.CPoint>;
        var var94: Float;
        var var102: Float;
        var var106: Float;
        var var110: Float;
        var destMove: tool.CPoint;
        var tx2: Float;
        var ty2: Float;
        var var142: Float;
        var var152: Float;
        var distToDest: Float;
        var maxDist: Int;
        var var161: Float;
        var normalizedDist: Float;
        var factor: Float;
        var ang: Float;
        var moveDestX: Float;
        var moveDestY: Float;
        var var203: Float;
        var var213: Float;
        var gameHero: en.Hero;
        var var232: Int;
        var var246: Int;
        if (this.cd.fastCheck.exists(1602224128) || this.cd.fastCheck.exists(748683264)) {
            return;
        }
        if (this.phases[this.bossLevel] == 0) {
            if (!this.move.hasTarget()) {
                var11 = ([] : Array<tool.CPoint>);
                for (var17 in this.availableDests) {
                    var57 = this.cx + this.xr;
                    var63 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var67 = var17.cx + 0.5;
                    var70 = var17.cy + 0.5;
                    if (Math.sqrt((var57 - var67) * (var57 - var67) + (var63 - var70) * (var63 - var70)) >= 5.0) {
                        var11.push(var17);
                    }
                }
                if (var11.length == 0) {
                    var84 = ([] : Array<tool.CPoint>);
                    for (var88 in this.availableDests) {
                        var94 = this.cx + this.xr;
                        var102 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var106 = var88.cx + 0.5;
                        var110 = var88.cy + 0.5;
                        if (Math.sqrt((var94 - var106) * (var94 - var106) + (var102 - var110) * (var102 - var110)) >= 2.5) {
                            var84.push(var88);
                        }
                    }
                    if (var84.length == 0) {
                        destMove = this.getRandomDest(1.25);
                    } else {
                        destMove = this.rseed.arrayPick((cast var84 : Array<Dynamic>));
                    }
                } else {
                    destMove = this.rseed.arrayPick((cast var11 : Array<Dynamic>));
                }
                this.move.goto(destMove.cx, destMove.cy);
                this.move.speed = 2.0;
            } else {
                tx2 = super.get_mvFly().tx;
                ty2 = super.get_mvFly().ty;
                var142 = (this.cx + this.xr) * 24.0;
                var152 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                distToDest = Math.sqrt((var142 - tx2) * (var142 - tx2) + (var152 - ty2) * (var152 - ty2));
                maxDist = 240;
                if (distToDest < maxDist) {
                    var161 = distToDest;
                } else {
                    var161 = maxDist;
                }
                normalizedDist = var161 / maxDist;
                factor = 0.08 * normalizedDist;
                ang = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) - this.dir * Math.PI / 4.0;
                this.dx += factor * Math.cos(ang);
                this.dy += factor * Math.sin(ang);
            }
            return;
        }
        this.frict = 0.7;
        if (this.moveDest != null) {
            this.move.gotoPixel(this.moveDest.x, this.moveDest.y);
            if (this.moveMode == en.mob.boss.death.DeathMoveMode.Constant) {
                this.move.speed = this.moveSpeed * this.speedMul;
            } else {
                if (this.moveMode == en.mob.boss.death.DeathMoveMode.Distance) {
                    moveDestX = this.moveDest.x;
                    moveDestY = this.moveDest.y;
                    var203 = (this.cx + this.xr) * 24.0;
                    var213 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    distToDest = Math.sqrt((var203 - moveDestX) * (var203 - moveDestX) + (var213 - moveDestY) * (var213 - moveDestY));
                    this.move.speed = Math.max(distToDest * 0.041666666666666664 * this.moveSpeed * this.speedMul, 1.0);
                }
            }
        } else {
            if (!super.hasSkillCharging()) {
                this.frict = 0.97;
                gameHero = this._level.game.hero;
                if (gameHero == null) {
                    var232 = this.dir;
                } else {
                    var232 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var246 = (var232 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var246) {
                    this.onDirChange(var246);
                }
                this.dir = var246;
                this.hoverHero();
            }
        }
    }

    public function actionUpdate(): Void {
        var var36: Int;
        var var47: Int;
        var gameHero: en.Hero;
        var var52: Int;
        var var65: Int;
        var var88: Int;
        var gameHero2: en.Hero;
        var var103: Int;
        var var117: Int;
        var gameHero3: en.Hero;
        var var129: Int;
        var var143: Int;
        var gameHero4: en.Hero;
        var var155: Int;
        var var169: Int;
        var var193: Int;
        var var207: Int;
        var gameHero6: en.Hero;
        var var235: Float;
        var var241: Float;
        var var249: Float;
        var var255: Float;
        var var263: Float;
        if (this.cd.fastCheck.exists(1602224128) || this.cd.fastCheck.exists(186646528)) {
            return;
        }
        var var31: Int = Type.enumIndex(this.currentAction);
        switch (var31) {
            case 0:
                if (this.nextAction == en.mob.boss.death.DeathAction.None) {
                    this.chooseNextAction();
                } else {
                    if (this.moveDest == null) {
                        this.currentAction = this.nextAction;
                        this.nextAction = en.mob.boss.death.DeathAction.None;
                        var36 = Type.enumIndex(this.currentAction);
                        switch (var36) {
                            case 1:
                                var47 = ((Math.abs(this.cx - this.arenaLeft.cx) < Math.abs(this.cx - this.arenaRight.cx) ? 1 : -1) >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var47) {
                                    this.onDirChange(var47);
                                }
                                this.dir = var47;
                                this.scytheCombo.prepareOnOwnerTarget(true, null);
                            case 2:
                                gameHero = this._level.game.hero;
                                if (gameHero == null) {
                                    var52 = this.dir;
                                } else {
                                    var52 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var65 = (var52 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var65) {
                                    this.onDirChange(var65);
                                }
                                this.dir = var65;
                                this.bigScytheAtkDown.prepareOnOwnerTarget(true, null);
                            case 3:
                                var88 = ((Math.abs(this.cx - this.arenaLeft.cx) < Math.abs(this.cx - this.arenaRight.cx) ? 1 : -1) >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var88) {
                                    this.onDirChange(var88);
                                }
                                this.dir = var88;
                                if (this.bossRushModifiers.enabled) {
                                    this.scytheThrow.chargeMul = 0.5;
                                }
                                this.scytheThrow.prepareOnOwnerTarget(true, null);
                            case 4:
                                gameHero2 = this._level.game.hero;
                                if (gameHero2 == null) {
                                    var103 = this.dir;
                                } else {
                                    var103 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var117 = (var103 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var117) {
                                    this.onDirChange(var117);
                                }
                                this.dir = var117;
                                this.soulShot.prepareOnOwnerTarget(true, null);
                            case 5:
                                gameHero3 = this._level.game.hero;
                                if (gameHero3 == null) {
                                    var129 = this.dir;
                                } else {
                                    var129 = ((gameHero3.cx + gameHero3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var143 = (var129 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var143) {
                                    this.onDirChange(var143);
                                }
                                this.dir = var143;
                                this.soulBlast.prepareOnOwnerTarget(true, null);
                            case 6:
                                gameHero4 = this._level.game.hero;
                                if (gameHero4 == null) {
                                    var155 = this.dir;
                                } else {
                                    var155 = ((gameHero4.cx + gameHero4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                var169 = (var155 >= 0 ? 1 : -1);
                                if (this.onDirChange != null && this.dir != var169) {
                                    this.onDirChange(var169);
                                }
                                this.dir = var169;
                                this.soulUltimate.prepareOnOwnerTarget(true, null);
                        }
                    }
                }
            case 1:
                if (this.moveDest == null) {
                    var193 = ((Math.abs(this.cx - this.arenaLeft.cx) < Math.abs(this.cx - this.arenaRight.cx) ? 1 : -1) >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var193) {
                        this.onDirChange(var193);
                    }
                    this.dir = var193;
                    this.scytheThrow.chargeMul = 0.5;
                    this.scytheThrow.prepareOnOwnerTarget(true, null);
                }
            case 2:
                var gameHero5: en.Hero = this._level.game.hero;
                if (gameHero5 == null) {
                    var207 = this.dir;
                } else {
                    var207 = ((gameHero5.cx + gameHero5.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var var221: Int = (var207 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var221) {
                    this.onDirChange(var221);
                }
                this.dir = var221;
                this.bigScytheAtkUp.prepareOnOwnerTarget(true, null);
            case 3:
                if (this.moveDest == null) {
                    gameHero6 = this._level.game.hero;
                    if (gameHero6 == null) {
                        var235 = 99999.0;
                    } else {
                        var241 = (this.cx + this.xr) * 24.0;
                        var249 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var255 = (gameHero6.cx + gameHero6.xr) * 24.0;
                        var263 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5;
                        var235 = Math.sqrt((var241 - var255) * (var241 - var255) + (var249 - var263) * (var249 - var263));
                    }
                    if (var235 < 144.0) {
                        this.soulBlast.prepareOnOwnerTarget(true, null);
                    } else {
                        this.soulShot.prepareOnOwnerTarget(true, null);
                    }
                }
        }
    }

    public function hoverHero(): Void {
        var time: Float = pr.Game.ME.framesToSec(pr.Game.ME.ftime);
        var destX: Float = this._level.game.hero.get_headX() + Math.cos(2.0 * time) * 5.0 * 24.0;
        var destY: Float = this._level.game.hero.get_headY() - 48.0;
        var diff: tool.FPoint = new tool.FPoint(destX - (this.cx + this.xr) * 24.0, destY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
        diff.normalize();
        this.dx += diff.x / 72.0;
        this.dy += diff.y / 72.0;
    }

    public function resetMove(): Void {
        this.move.stop();
        this.moveDest = null;
        this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
        this.moveSpeed = 1.5;
        this.dx = 0.0;
        this.dy = 0.0;
    }

    public function chooseNextAction(): Void {
        var gameHero: en.Hero;
        var var55: Float;
        var var60: Float;
        var var68: Float;
        var var74: Float;
        var var82: Float;
        var var26: Bool;
        var cxDest: Int;
        var dirToHero: Int;
        var xDest: Float;
        var gameHero2: en.Hero;
        var cdInst: tool.Cooldown.CdInst;
        var gameHero9: en.Hero;
        if (this.forcedAction != en.mob.boss.death.DeathAction.None) {
            this.nextAction = this.forcedAction;
            this.forcedAction = en.mob.boss.death.DeathAction.None;
        } else {
            if (this.soulLevel >= 6) {
                this.summonUltiChains();
                this.lockAiS(99999.0);
                return;
            }
            var usableActions: RandList = new RandList(Std.random, cast null);
            if (this.scytheCombo.isReady()) {
                usableActions.add(en.mob.boss.death.DeathAction.ScytheCombo, 3);
            } else {
                if (this.scytheThrow.isReady()) {
                    usableActions.add(en.mob.boss.death.DeathAction.ScytheThrow, 3);
                }
            }
            if (this.bigScytheAtkDown.isReady()) {
                usableActions.add(en.mob.boss.death.DeathAction.BigScytheAttack, 2);
            }
            if (this.soulShot.isReady()) {
                gameHero = this._level.game.hero;
                if (gameHero == null) {
                    var55 = 99999.0;
                } else {
                    var60 = (this.cx + this.xr) * 24.0;
                    var68 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var74 = (gameHero.cx + gameHero.xr) * 24.0;
                    var82 = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
                    var55 = Math.sqrt((var60 - var74) * (var60 - var74) + (var68 - var82) * (var68 - var82));
                }
                var26 = var55 > 144.0;
            } else {
                var26 = false;
            }
            if (var26) {
                usableActions.add(en.mob.boss.death.DeathAction.SoulShot, 4);
            }
            if (this.soulBlast.isReady()) {
                usableActions.add(en.mob.boss.death.DeathAction.SoulBlast, 4);
            }
            if (usableActions.drawList.length == 0) {
                return;
            }
            this.nextAction = usableActions.draw(null);
        }
        var var107: Int = Type.enumIndex(this.nextAction);
        switch (var107) {
            case 1, 3:
                if (Math.abs(this.cx - this.arenaRight.cx) < Math.abs(this.cx - this.arenaLeft.cx)) {
                    cxDest = this.arenaRight.cx;
                } else {
                    cxDest = this.arenaLeft.cx;
                }
                var gameHero3: en.Hero = this._level.game.hero;
                this.moveDest = new tool.FPoint((cxDest + 0.5) * 24.0, (gameHero3.cy + gameHero3.yr) * 24.0 - this.hei / 2.0 - 5.0);
                this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
                this.moveSpeed = 0.7;
            case 2:
                var gameHero4: en.Hero = this._level.game.hero;
                if (gameHero4 == null) {
                    dirToHero = this.dir;
                } else {
                    dirToHero = ((gameHero4.cx + gameHero4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var gameHero5: en.Hero = this._level.game.hero;
                xDest = (gameHero5.cx + gameHero5.xr) * 24.0 - dirToHero * 3 * 24;
                if (dirToHero < 0 && (this.arenaRight.cx + 1) * 24 < xDest || dirToHero > 0 && xDest < this.arenaLeft.cx * 24) {
                    gameHero2 = this._level.game.hero;
                    xDest = (gameHero2.cx + gameHero2.xr) * 24.0 + dirToHero * 3 * 24;
                }
                var gameHero6: en.Hero = this._level.game.hero;
                this.moveDest = new tool.FPoint(xDest, (gameHero6.cy + gameHero6.yr) * 24.0 - this.hei / 2.0 - 12.0);
                this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
                this.moveSpeed = 0.7;
            case 4:
                this.lockAiS(0.2);
                var cd2: tool.Cooldown = this.cd;
                var var224: Float = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(748683264);
                if (get2 == null || var224 >= get2.frames || !false) {
                    if (var224 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var224;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(748683264, var224);
                            cd2.fastCheck.set(748683264, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.resetMove();
            case 5:
                var gameHero7: en.Hero = this._level.game.hero;
                if (gameHero7 == null) {
                    dirToHero = this.dir;
                } else {
                    dirToHero = ((gameHero7.cx + gameHero7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var gameHero8: en.Hero = this._level.game.hero;
                xDest = (gameHero8.cx + gameHero8.xr) * 24.0 - dirToHero * 24;
                if (dirToHero < 0 && (this.arenaRight.cx + 1) * 24 < xDest || dirToHero > 0 && xDest < this.arenaLeft.cx * 24) {
                    gameHero9 = this._level.game.hero;
                    xDest = (gameHero9.cx + gameHero9.xr) * 24.0 + dirToHero * 24;
                }
                var gameHero10: en.Hero = this._level.game.hero;
                this.moveDest = new tool.FPoint(xDest, (gameHero10.cy + gameHero10.yr) * 24.0 - this.hei / 2.0 - 5.0);
                this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
                this.moveSpeed = 0.7;
        }
    }

    public function startHeroChoke(): Void {
        this._level.game.hero.lockControlsS(99999.0);
        this._level.game.hero.setAffectS(5, 99999.0, 0.0, null);
        this._level.game.hero.setAffectS(16, 99999.0, 0.0, null);
        this._level.game.hero.dx = 0.0;
        this._level.game.hero.bdx = 0.0;
        this._level.game.hero.dy = 0.0;
        this._level.game.hero.bdy = 0.0;
        this._level.game.hero.hasGravity = false;
        this._level.game.hero.spr.get_anim().play("Choke", null, null).loop(null);
        this.isChokingHero = true;
        this.setAffectS(5, 99999.0, 0.0, null);
    }

    public function endHeroChoke(): Void {
        this._level.game.hero.removeAllAffects(5);
        this._level.game.hero.removeAllAffects(16);
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        this._level.game.hero.unlockControls();
        this._level.game.hero.hasGravity = true;
        this.isChokingHero = false;
        super.removeAllAffects(5);
        for (chain in this.ultiChains) {
            chain.destroy();
        }
        var ultiChains2: Array<DeathChain> = cast this.ultiChains;
        ultiChains2.splice(0, ultiChains2.length);
    }

    public function summonUltiChains(): Void {
        var ultiChains2: Array<DeathChain> = cast this.ultiChains;
        var var4: pr.Level = this._level;
        var var8: Float = (this.arenaRight.cx + 15) * 24;
        var var28: Int = (this.arenaRight.cy + 1) * 24;
        var game2: pr.Game = this._level.game;
        var deathChain: DeathChain = new DeathChain(var4, var8, var28, this, game2.hero, null);
        deathChain.init();
        ultiChains2.push(deathChain);
        var ultiChains3: Array<DeathChain> = cast this.ultiChains;
        var var30: pr.Level = this._level;
        var var37: Float = (this.arenaLeft.cx - 16) * 24;
        var var43: Int = (this.arenaRight.cy + 1) * 24;
        var game3: pr.Game = this._level.game;
        var deathChain2: DeathChain = new DeathChain(var30, var37, var43, this, game3.hero, null);
        deathChain2.init();
        ultiChains3.push(deathChain2);
        var ultiChains4: Array<DeathChain> = cast this.ultiChains;
        var var50: pr.Level = this._level;
        var var57: Float = (this.arenaRight.cx + 15) * 24;
        var var63: Int = (this.arenaRight.cy - 18) * 24;
        var game4: pr.Game = this._level.game;
        var deathChain3: DeathChain = new DeathChain(var50, var57, var63, this, game4.hero, null);
        deathChain3.init();
        ultiChains4.push(deathChain3);
        var ultiChains5: Array<DeathChain> = cast this.ultiChains;
        var var70: pr.Level = this._level;
        var var77: Float = (this.arenaLeft.cx - 16) * 24;
        var var83: Int = (this.arenaRight.cy - 18) * 24;
        var game5: pr.Game = this._level.game;
        var deathChain4: DeathChain = new DeathChain(var70, var77, var83, this, game5.hero, null);
        deathChain4.init();
        ultiChains5.push(deathChain4);
    }

    public function onHeroCaughtByChain(): Bool {
        var dirToHero: Int;
        var cdInst: tool.Cooldown.CdInst;
        if (this.nextAction == en.mob.boss.death.DeathAction.SoulUltimate || this.currentAction == en.mob.boss.death.DeathAction.SoulUltimate) {
            return false;
        }
        this.resetMove();
        this.nextAction = en.mob.boss.death.DeathAction.SoulUltimate;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            dirToHero = this.dir;
        } else {
            dirToHero = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var gameHero5: en.Hero = this._level.game.hero;
        var xDest: Float = (gameHero5.cx + gameHero5.xr) * 24.0 - dirToHero * 4.9 * 24.0;
        if (dirToHero < 0 && (this.arenaRight.cx + 1) * 24 < xDest || dirToHero > 0 && xDest < this.arenaLeft.cx * 24) {
            var gameHero2: en.Hero = this._level.game.hero;
            xDest = (gameHero2.cx + gameHero2.xr) * 24.0 + dirToHero * 4.9 * 24.0;
        }
        var gameHero6: en.Hero = this._level.game.hero;
        this.moveDest = new tool.FPoint(xDest, (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - 139.2);
        this.moveMode = en.mob.boss.death.DeathMoveMode.Distance;
        this.moveSpeed = 0.7;
        this.destroySickles();
        var cd2: tool.Cooldown = this.cd;
        var var110: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(717225984);
        if (get2 == null || var110 >= get2.frames || !false) {
            if (var110 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var110;
                } else {
                    cdInst = new tool.Cooldown.CdInst(717225984, var110);
                    cd2.fastCheck.set(717225984, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var gameHero3: en.Hero = this._level.game.hero;
        var gameHero4: en.Hero = this._level.game.hero;
        var var137: Int = ((xDest < (gameHero4.cx + gameHero4.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
        if (gameHero3.onDirChange != null && gameHero3.dir != var137) {
            gameHero3.onDirChange(var137);
        }
        gameHero3.dir = var137;
        this.startHeroChoke();
        super.unlockAi();
        this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_DeathChain_Grab.wav", hxd.res.Sound) : hxd.res.Sound), this._level.game.hero, null, null, null);
        return true;
    }

    public function getStealSoulCount(): Int {
        if (this.bossRushModifiers.enabled) {
            return this.bossRushModifiers.soulsToSteal;
        }
        return 1;
    }

    public function stealSoul(soul: Int): Void {
        var soulOrbs2: Array<en.mob.boss.death.SoulOrb>;
        var var13: pr.Level;
        var game2: pr.Game;
        var hero2: en.Hero;
        var heroCx: Int;
        var game3: pr.Game;
        var hero3: en.Hero;
        var soulOrb: en.mob.boss.death.SoulOrb;
        if (this.soulLevel >= 6 || !this.soulUltimate.active) {
            return;
        }
        var var24: Int = this.soulLevel + 1;
        var min2: Int = Std.int(Math.min(this.soulLevel + soul + 1, 7.0));
        for (i in var24...min2) {
            soulOrbs2 = cast this.soulOrbs;
            var13 = this._level;
            game2 = this._level.game;
            hero2 = game2.hero;
            heroCx = game2.hero.cx;
            game3 = this._level.game;
            hero3 = game3.hero;
            soulOrb = new en.mob.boss.death.SoulOrb(var13, heroCx, game3.hero.cy, this, i * 2 * Math.PI / 6.0);
            soulOrb.init();
            soulOrbs2.push(soulOrb);
        }
        this.soulLevel += soul;
    }

    public function resetSoulLevel(): Void {
        this.soulLevel = 0;
        for (orb in this.soulOrbs) {
            orb.destroy();
        }
        this.soulOrbs = ([] : Array<en.mob.boss.death.SoulOrb>);
    }

    public function resistAllAffects(): Void {
        super.setAffectResist(15, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(93, 1.0);
    }

    public function resetAffectResist(): Void {
        super.setAffectResist(15, 0.7);
        super.setAffectResist(23, 0.95);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.9);
        super.setAffectResist(93, 0.7);
        super.setAffectResist(46, 0.7);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (!cast(ignoreResist, Bool) && x == 8) {
            var f: Float = super.getDiminishingFactor(74, 1, 3, cast 10);
            sec *= f;
        }
        super.setAffectS(x, sec, val, ignoreResist);
    }

    public function spawnSickles(): Void {
        if (this._level.game.hero == null) {
            return;
        }
        var curNbSickles: Int = (pr.Level.inlineL41(this._level.entitiesByClass, 6565) : Array<Dynamic>).length;
        var viewport2: Viewport = this._level.viewport;
        var minX: Float = viewport2.realX - viewport2.wid * 0.5;
        var viewport3: Viewport = this._level.viewport;
        var maxX: Float = viewport3.realX + viewport3.wid * 0.5;
        var viewport4: Viewport = this._level.viewport;
        var minY: Float = viewport4.realY - viewport4.hei * 0.5;
        var viewport5: Viewport = this._level.viewport;
        var maxY: Float = viewport5.realY + viewport5.hei * 0.5;
        var i: Int = curNbSickles;
        while (i < 4) {
            i++;
            var posX: Float = minX + Math.random() * (maxX - minX);
            var gameHero: en.Hero = this._level.game.hero;
            var cx2: Int = gameHero.cx;
            var cx3: Float = gameHero.cx;
            var xr2: Float = gameHero.xr;
            var diffX: Float = Math.abs((cx3 + gameHero.xr) * 24.0 - posX);
            if (diffX < 96.0 && (this._level.game.hero.cx + this._level.game.hero.xr) * 24.0 < posX) {
                var var68: Float = 96.0 - diffX;
                posX += var68 + Math.random() * (maxX - posX - var68);
            }
            var posY: Float = minY + Math.random() * (maxY - minY);
            var var75: pr.Level = this._level;
            var game2: pr.Game = this._level.game;
            var hero2: en.Hero = game2.hero;
            var sickle: en.mob.boss.death.DeathSickle = new en.mob.boss.death.DeathSickle(var75, posX, posY, this, game2.hero);
            sickle.init();
            sickle.speedMul = this.speedMul;
        }
    }

    public function destroySickles(): Void {
        for (sickle in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6565) : Array<en.mob.boss.death.DeathSickle>)) {
            sickle.destroy();
        }
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var14: hl.Bytes = new hl.Bytes(8);
        var14.setI32(0 << 2, cast(flesh12, Int));
        var14.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
        bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(var14, 2), 1.0, 2.0, null, null, null, "bodyPartBone", null);
        return bodyPartArray;
    }

    public override function getCLID(): Int {
        return en.mob.boss.death.Death.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var out15: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out16: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out17: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        var out21: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out22: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out23: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.scythe);
        var ultiChains2: Array<DeathChain> = cast this.ultiChains;
        if (ultiChains2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var29: Int = ultiChains2.length + 1;
            if (var29 >= 0 && var29 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var29;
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
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var29);
                @:privateAccess out5.pos += 4;
            }
            for (var13 in ultiChains2) {
                __ctx.addKnownRef(var13);
            }
        }
        var soulLevel2: Int = this.soulLevel;
        if (soulLevel2 >= 0 && soulLevel2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = soulLevel2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), soulLevel2);
            @:privateAccess out8.pos += 4;
        }
        var soulOrbs2: Array<en.mob.boss.death.SoulOrb> = cast this.soulOrbs;
        if (soulOrbs2 == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 0;
        } else {
            var var106: Int = soulOrbs2.length + 1;
            if (var106 >= 0 && var106 < 128) {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b8 = (@:privateAccess out10.b);
                pos8 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos8 + 1;
                b8[pos8] = var106;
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
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), var106);
                @:privateAccess out12.pos += 4;
            }
            for (var16 in soulOrbs2) {
                __ctx.addKnownRef(var16);
            }
        }
        var var143: Int = (this.isChokingHero ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out13.b);
        var pos10: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos10 + 1;
        b10[pos10] = var143;
        var v: { var cdMul: Float; var enabled: Bool; var lockMul: Float; var soulsToSteal: Int; } = this.bossRushModifiers;
        if (v == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out14.b);
            var pos11: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos11 + 1;
            b11[pos11] = 0;
        } else {
            var fbits: Int = 0;
            var var162: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                b12 = (@:privateAccess out15.b);
                pos12 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos12 + 1;
                b12[pos12] = var162;
            } else {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b13 = (@:privateAccess out16.b);
                pos13 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos13 + 1;
                b13[pos13] = 128;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var162);
                @:privateAccess out17.pos += 4;
            }
            var vCdMul: Float = v.cdMul;
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                (@:privateAccess out18.__expand(0));
            }
            if ((@:privateAccess out18.pos) & 3 == 0) {
                (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), vCdMul);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vCdMul);
                ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out18.pos += 4;
            var var216: Int = (v.enabled ? 1 : 0);
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                (@:privateAccess out19.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out19.b);
            var pos14: Int = (@:privateAccess out19.pos);
            @:privateAccess out19.pos = pos14 + 1;
            b14[pos14] = var216;
            var vLockMul: Float = v.lockMul;
            var out20: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                (@:privateAccess out20.__expand(0));
            }
            if ((@:privateAccess out20.pos) & 3 == 0) {
                (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), vLockMul);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vLockMul);
                ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out20.pos += 4;
            var vSoulsToSteal: Int = v.soulsToSteal;
            if (vSoulsToSteal >= 0 && vSoulsToSteal < 128) {
                out21 = __ctx.out;
                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                    (@:privateAccess out21.__expand(0));
                }
                b15 = (@:privateAccess out21.b);
                pos15 = (@:privateAccess out21.pos);
                @:privateAccess out21.pos = pos15 + 1;
                b15[pos15] = vSoulsToSteal;
            } else {
                out22 = __ctx.out;
                if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                    (@:privateAccess out22.__expand(0));
                }
                b16 = (@:privateAccess out22.b);
                pos16 = (@:privateAccess out22.pos);
                @:privateAccess out22.pos = pos16 + 1;
                b16[pos16] = 128;
                out23 = __ctx.out;
                if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                    (@:privateAccess out23.__expand(0));
                }
                (@:privateAccess out23.b).setI32((@:privateAccess out23.pos), vSoulsToSteal);
                @:privateAccess out23.pos += 4;
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("scythe");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.death.DeathScythe"));
        schema.fieldsNames.push("ultiChains");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.mob.boss.death.DeathChain") : Dynamic)));
        schema.fieldsNames.push("soulLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("soulOrbs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.mob.boss.death.SoulOrb") : Dynamic)));
        schema.fieldsNames.push("isChokingHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bossRushModifiers");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var7[0] = cast { name: "cdMul", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "enabled", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "lockMul", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "soulsToSteal", opt: false, type: hxbit.PropTypeDesc.PInt };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.death.Death.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.phases = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.sicklesEnabled = false;
        this.currentAction = en.mob.boss.death.DeathAction.None;
        this.nextAction = en.mob.boss.death.DeathAction.None;
        this.forcedAction = en.mob.boss.death.DeathAction.None;
        this.moveMode = en.mob.boss.death.DeathMoveMode.Constant;
        this.moveSpeed = 1.5;
        this.scythe = null;
        this.ultiChains = ([] : Array<DeathChain>);
        this.soulLevel = 0;
        this.soulOrbs = ([] : Array<en.mob.boss.death.SoulOrb>);
        this.isChokingHero = false;
        this.shotSouls = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var12: Array<DeathChain>;
        var e0: DeathChain;
        var var71: Array<en.mob.boss.death.SoulOrb>;
        var e01: en.mob.boss.death.SoulOrb;
        super.unserialize(__ctx);
        this.scythe = (cast __ctx.getRef(en.mob.boss.death.DeathScythe, en.mob.boss.death.DeathScythe.__clid) : en.mob.boss.death.DeathScythe);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var31: Int = input2.get(inPos2);
        if (var31 == 128) {
            var31 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var31 == 0) {
            var12 = null;
        } else {
            var12 = ([] : Array<DeathChain>);
            var var42: Int = var31 - 1;
            for (var15 in 0...var42) {
                e0 = (cast __ctx.getRef(DeathChain, DeathChain.__clid) : DeathChain);
                var12[var15] = e0;
            }
        }
        this.ultiChains = var12;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var47: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var49: Int = input3.get(inPos3);
        if (var49 == 128) {
            var49 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.soulLevel = var49;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var59: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var61: Int = input4.get(inPos4);
        if (var61 == 128) {
            var61 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var61 == 0) {
            var71 = null;
        } else {
            var71 = ([] : Array<en.mob.boss.death.SoulOrb>);
            var var77: Int = var61 - 1;
            for (var78 in 0...var77) {
                e01 = (cast __ctx.getRef(en.mob.boss.death.SoulOrb, en.mob.boss.death.SoulOrb.__clid) : en.mob.boss.death.SoulOrb);
                var71[var78] = e01;
            }
        }
        this.soulOrbs = var71;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.isChokingHero = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var90: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var92: Int = input6.get(inPos6);
        if (var92 == 128) {
            var92 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var92;
        if (var92 == 0) {
            this.bossRushModifiers = null;
        } else {
            fbits--;
            var cdMul: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input7: haxe.io.Bytes = __ctx.input;
            var inPos7: Int = __ctx.inPos;
            __ctx.inPos = inPos7 + 1;
            var enabled: Bool = input7.get(inPos7) != 0;
            var lockMul: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input8: haxe.io.Bytes = __ctx.input;
            var inPos8: Int = __ctx.inPos;
            var var119: Int = inPos8;
            __ctx.inPos = inPos8 + 1;
            var soulsToSteal: Int = input8.get(inPos8);
            if (soulsToSteal == 128) {
                soulsToSteal = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.bossRushModifiers = { cdMul: cdMul, enabled: enabled, lockMul: lockMul, soulsToSteal: soulsToSteal };
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.Death.__eclids;
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_30103(inf: __ClosureCtx_15270): Void {
        (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.playChargeSfx(null, null, false, 0.0, null);
        var atkFx: HParticle = (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; })._level.fx.playDynamicAtlasAnim((switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).sbFx, DynamicLoadAtlas.FxDeath, "fxSytheSummoning", ((switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).yr) * 24.0, (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).dir, false, 90, 1.0, (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.getCastSpeed());
        var play2: AnimManager = (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).spr.get_anim().play("invocation_start", null, null);
        play2.play((switch (inf) { case __ClosureCtx_15270.Ctx(__param, _): __param; }).chargeAnim, 1, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_15270.Ctx(__param, _): __param; }).chargeAnimSpd, Float);
        }
        atkFx.onUpdate = function(this_: HParticle) {
        var scytheComboChargeF: Float = (switch (inf) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.chargeF;
        if (!(0.0 < scytheComboChargeF)) {
            this_.kill();
        }
    };
    }

    public static function __anon_30107(_arg: __ClosureCtx_15270, inf: Float): Void {
        (switch (_arg) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).moveSpeed = cast((switch (_arg) { case __ClosureCtx_15270.Ctx(__param, _): __param; }).props.speed, Float);
        (switch (_arg) { case __ClosureCtx_15270.Ctx(_, __param): __param; }).scytheCombo.playReleaseSfx(null, null, false, 0.0, null);
    }

    public static function __anon_30110(arg0: __ClosureCtx_15276): Void {
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.playChargeSfx(null, null, false, 0.0, null);
        var invocationAnim: AnimManager = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).spr.get_anim().play("invocation_start", null, null);
        invocationAnim.onEnd(function() {
        var var13: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).charge - (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).spr.get_anim().getDurationS(60.0);
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).scythePreshotFx_loop(var13, (switch (arg0) { case __ClosureCtx_15276.Ctx(_, __param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown);
    });
        var atkFx: HParticle = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; })._level.fx.playDynamicAtlasAnim((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).sbFx, DynamicLoadAtlas.FxDeath, "fxSytheSummoning", ((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).yr) * 24.0, (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).dir, false, 90, 1.0, (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.getCastSpeed());
        invocationAnim.play((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).chargeAnim, 1, true);
        if (!invocationAnim.destroyed && invocationAnim.stack.length > 0) {
            invocationAnim.stack[invocationAnim.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).chargeAnimSpd, Float);
        }
        invocationAnim.play("fauchageDown_charge", 99999, true);
        if (!invocationAnim.destroyed && invocationAnim.stack.length > 0) {
            invocationAnim.stack[invocationAnim.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).chargeAnimSpd, Float);
        }
        atkFx.onUpdate = function(preshotFxOffsetX: HParticle) {
        var bigScytheAtkDownChargeF: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.chargeF;
        if (!(0.0 < bigScytheAtkDownChargeF)) {
            preshotFxOffsetX.kill();
        }
    };
    }

    public static function __anon_30114(arg0: __ClosureCtx_15279): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).execAnimSpd, Float);
        }
        if (!(switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bigScytheAtkUp.isReady()) {
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
            var var59: Float = Math.ffloor(((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().getDurationF() - 1.0) * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(759169024);
            if (get2 == null || var59 >= get2.frames || !false) {
                if (var59 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var59;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(759169024, var59);
                        cd2.fastCheck.set(759169024, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var xFx: Float = ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).props.x, Float);
        var yFx: Float = ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr) * 24.0 + cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).props.y, Float);
        var atkFx: HParticle = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.fx.playDynamicAtlasAnim((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).sbFx, DynamicLoadAtlas.FxDeath, (switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).fxId, xFx, yFx, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir, false, 0, 1.0, cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).execAnimSpd, Float) * (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bigScytheAtkDown.getCastSpeed());
        atkFx.onUpdate = function(inf: HParticle) {
        var bigScytheAtkDownChargeF: Float = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bigScytheAtkDown.chargeF;
        if (!(0.0 < bigScytheAtkDownChargeF)) {
            inf.kill();
        }
    };
        var cd4: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
        var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
        var var126: Float = Math.ffloor(((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().getDurationS(60.0) + 0.15) * cd3.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd4.fastCheck.get(748683264);
        if (get3 == null || var126 >= get3.frames || !false) {
            if (var126 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd4.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd4.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var126;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(748683264, var126);
                    cd4.fastCheck.set(748683264, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
    }

    public static function __anon_30116(arg0: __ClosureCtx_15276, preshotFxOffsetX: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkDown.playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).scythePreshotFx_exec((switch (arg0) { case __ClosureCtx_15276.Ctx(_, __param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }));
        if ((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkUp.isReady()) {
            (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).lockAiS(0.3);
        } else {
            (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).currentAction = en.mob.boss.death.DeathAction.None;
            var var35: Float = 1.2 + Math.random() * 1.3;
            (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).lockAiAdaptedS(var35);
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd;
            var var43: Float = Math.ffloor((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(748683264);
            if (get2 == null || var43 >= get2.frames || !false) {
                if (var43 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var43;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(748683264, var43);
                        cd2.fastCheck.set(748683264, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var w: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).radius * 24.0;
        var h: Float = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).props.height, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }), w * 0.5, 0.0);
    }

    public static function __anon_30121(arg0: __ClosureCtx_15276, preshotFxOffsetX: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).bigScytheAtkUp.playReleaseSfx(null, null, false, 0.0, null);
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).scythePreshotFx_exec((switch (arg0) { case __ClosureCtx_15276.Ctx(_, __param, _, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }));
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).currentAction = en.mob.boss.death.DeathAction.None;
        var var32: Float = 1.2 + Math.random() * 1.3;
        (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).lockAiAdaptedS(var32);
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd;
        var var40: Float = Math.ffloor((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(748683264);
        if (get2 == null || var40 >= get2.frames || !false) {
            if (var40 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var40;
                } else {
                    cdInst = new tool.Cooldown.CdInst(748683264, var40);
                    cd2.fastCheck.set(748683264, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var w: Float = (switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).radius * 24.0;
        var h: Float = cast((switch (arg0) { case __ClosureCtx_15276.Ctx(_, _, _, __param): __param; }).props.height, Float) * 24.0;
        var a: tool.Area = new tool.Area(w, h);
        a.setRelativePos((switch (arg0) { case __ClosureCtx_15276.Ctx(__param, _, _, _): __param; }), w * 0.5, 0.0);
    }

    public static function __anon_30124(arg0: __ClosureCtx_15279): Void {
        var fx2: Fx;
        var sbFx2: HSpriteBatch;
        var var17: DynamicLoadAtlas;
        var var49: Float;
        var var56: Float;
        var dir2: Int;
        var castSpeed: Float;
        var atkFx: HParticle;
        var play2: AnimManager;
        var var111: AnimManager;
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.playChargeSfx(null, null, false, 0.0, null);
        var currentAction2: en.mob.boss.death.DeathAction = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).currentAction;
        if (currentAction2 == en.mob.boss.death.DeathAction.ScytheThrow) {
            var bossRushModifiers2: { var cdMul: Float; var enabled: Bool; var lockMul: Float; var soulsToSteal: Int; } = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).bossRushModifiers;
            if (!bossRushModifiers2.enabled) {
                fx2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.fx;
                sbFx2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).sbFx;
                var17 = DynamicLoadAtlas.FxDeath;
                var49 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr;
                var56 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr;
                dir2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir;
                castSpeed = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.getCastSpeed();
                atkFx = fx2.playDynamicAtlasAnim(sbFx2, var17, "fxSytheSummoning", var49 * 24.0, var56 * 24.0, dir2, false, 90, cast 1, castSpeed);
                play2 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play("invocation_start", null, null);
                play2.play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, 1, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                play2.play("lanceFaux_charge", 99999, true);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                atkFx.onUpdate = function(inf: HParticle) {
        var scytheThrowChargeF: Float = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.chargeF;
        if (!(0.0 < scytheThrowChargeF)) {
            inf.kill();
        }
    };
            } else {
                var111 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, null, null);
                if (!var111.destroyed && var111.stack.length > 0) {
                    var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                var111.play("lanceFaux_charge", 99999, true);
                if (!var111.destroyed && var111.stack.length > 0) {
                    var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
                }
                (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).currentAction = en.mob.boss.death.DeathAction.ScytheThrow;
            }
        } else {
            var111 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, null, null);
            if (!var111.destroyed && var111.stack.length > 0) {
                var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
            }
            var111.play("lanceFaux_charge", 99999, true);
            if (!var111.destroyed && var111.stack.length > 0) {
                var111.stack[var111.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
            }
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).currentAction = en.mob.boss.death.DeathAction.ScytheThrow;
        }
    }

    public static function __anon_30127(arg0: __ClosureCtx_15279, inf: Float): Void {
        var var37: Int;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.playReleaseSfx(null, null, false, 0.0, null);
        var gameHero: en.Hero = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.game.hero;
        var dir2: Int = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir;
        if (dir2 == -1) {
            var37 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).arenaLeft.cx;
        } else {
            var37 = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).arenaRight.cx;
        }
        var var48: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
        var fPoint: tool.FPoint = new tool.FPoint(var37 * 24, var48 - 24.0);
        var deathScythe: en.mob.boss.death.DeathScythe = new en.mob.boss.death.DeathScythe((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir * 25, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).hei * 0.5 + 24.0, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }), fPoint, (switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).power, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).speedMul);
        deathScythe.init();
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scythe = deathScythe;
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scythe.onHit = function(inf: Entity, e: tool.atk.AttackData) {
        if (Std.is(inf, en.Hero) && (e.hitResult == HitResult.Normal || e.hitResult == HitResult.Critical)) {
            var stealSoulCount: Int = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).getStealSoulCount();
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).stealSoul(stealSoulCount);
        }
    };
        if ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulShot.isReady()) {
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).lockAiS(0.3);
            var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
            var var99: Float = Math.ffloor(0.3 * (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(748683264);
            if (get2 == null || var99 >= get2.frames || !false) {
                if (var99 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var99;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(748683264, var99);
                        cd2.fastCheck.set(748683264, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).lockAiS(1.1);
            var cd3: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd;
            var var126: Float = Math.ffloor((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(184549376);
            if (get3 == null || var126 >= get3.frames || !false) {
                if (var126 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var126;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(184549376, var126);
                        cd3.fastCheck.set(184549376, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).resetAffectResist();
        }
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).scytheThrow.chargeMul = 1.0;
    }

    public static function __anon_30134(arg0: __ClosureCtx_15279): Void {
        (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulBlast.playChargeSfx(null, null, false, 0.0, null);
        var fxCharge: HParticle = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; })._level.fx.playDynamicAtlasAnim((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).sbFx, DynamicLoadAtlas.FxDeath, "FXAtkExplosion", ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).yr) * 24.0, (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).dir, false, 0, 1.0, cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float) * (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulBlast.getCastSpeed());
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).spr.get_anim().play((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
        }
        play2.play("explosion_charge", 99999, true);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).chargeAnimSpd, Float);
        }
        fxCharge.set_lifeS((switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).charge - (switch (arg0) { case __ClosureCtx_15279.Ctx(_, __param): __param; }).hitFrame / 60.0);
        fxCharge.onUpdate = function(inf: HParticle) {
        var soulBlastChargeF: Float = (switch (arg0) { case __ClosureCtx_15279.Ctx(__param, _): __param; }).soulBlast.chargeF;
        if (!(0.0 < soulBlastChargeF)) {
            inf.kill();
        }
    };
    }

    public static function __anon_30150(preshotFxOffsetX: __ClosureCtx_15290, preshotFxOffsetY: HParticle): Void {
        var chargeF2: Float = (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, __param, _): __param; }).chargeF;
        if (!(0.0 < chargeF2)) {
            preshotFxOffsetY.kill();
            return;
        }
        preshotFxOffsetY.x = ((switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).cx + (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).xr) * 24.0 + (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).dir * (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(__param, _, _, _): __param; });
        preshotFxOffsetY.y = (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, _, _, __param): __param; }).groundY + (switch (preshotFxOffsetX) { case __ClosureCtx_15290.Ctx(_, __param, _, _): __param; });
    }

    public static function __anon_30151(preshotFxOffsetX: __ClosureCtx_15292, preshotFxOffsetY: HParticle): Void {
        var chargeF2: Float = (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, __param, _, _): __param; }).chargeF;
        if (!(0.0 < chargeF2)) {
            preshotFxOffsetY.kill();
            return;
        }
        preshotFxOffsetY.x = (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, _, __param, _): __param; }).x + (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, _, _, __param): __param; }).dir * (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(__param, _, _, _, _): __param; }) * 1.5;
        preshotFxOffsetY.y = (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, _, _, _, __param): __param; }).groundY + (switch (preshotFxOffsetX) { case __ClosureCtx_15292.Ctx(_, __param, _, _, _): __param; });
    }

    public static function __anon_30152(preshotFxOffsetX: __ClosureCtx_15294, preshotFxOffsetY: HParticle): Void {
        var chargeF2: Float = (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, __param, _, _): __param; }).chargeF;
        if (!(0.0 < chargeF2)) {
            preshotFxOffsetY.kill();
            return;
        }
        preshotFxOffsetY.x = (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, _, _, __param): __param; }).x + (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, _, __param, _): __param; }).dir * (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(__param, _, _, _, _): __param; }) * 1.5;
        preshotFxOffsetY.y = (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, _, _, __param, _): __param; }).groundY + (switch (preshotFxOffsetX) { case __ClosureCtx_15294.Ctx(_, __param, _, _, _): __param; });
    }

    public static function __anon_30162(arg0: __ClosureCtx_15302): Void {
        (switch (arg0) { case __ClosureCtx_15302.Ctx(__param, _): __param; }).get_mvFly().onTargetReached = function() {
        (switch (arg0) { case __ClosureCtx_15302.Ctx(_, __param): __param; }).cm.signal("targetReached");
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_15302.Ctx(__param, _): __param; }).cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1598029824);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    };
    }

    public static function __anon_30166(): Void {
    }

    public static function __anon_30167(): Void {
    }

    public static function __anon_30174(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_30175(): Void {
    }

    public static function __anon_30177(): Void {
    }

    public static function __anon_30183(): Void {
    }
}
