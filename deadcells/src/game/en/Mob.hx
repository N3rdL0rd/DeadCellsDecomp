// This file has been completely decompiled.
package en;

import achievements.EAchievement;
import level.GameplayMod;
import level.LevelAudio;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.MerchantType;
import level.Platform;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.Emitter;
import ui.HUD;
import libs.MLib;
import libs.Rand;
import libs.RandList;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.Color;
import libs.misc.Lib;
import shader.ColorSwapping;
import ui.LifeBar;
import ui.LogManager;

enum __ClosureCtx_7971 {
    Ctx(arg0: { var conf: String; var count: Int; var spriteBatch: Int; var tickRate: Float; var trackerName: String; }, arg1: Emitter, arg2: HSpriteBatch, arg3: en.Mob);
}

enum __ClosureCtx_7991 {
    Ctx(arg0: Rows.MobSkillRow, arg1: hxd.res.Sound, arg2: en.Mob);
}

enum __ClosureCtx_7993 {
    Ctx(arg0: en.Mob, arg1: Rows.MobSkillRow);
}

enum __ClosureCtx_8023 {
    Ctx(arg0: Rows.ItemRow2, arg1: en.Grenade, arg2: Array<Dynamic>, arg3: Int, arg4: en.Mob);
}

enum __ClosureCtx_8025 {
    Ctx(arg0: en.Mob, arg1: Rows.AffixRow);
}

enum __ClosureCtx_8029 {
    Ctx(arg0: en.Mob, arg1: Float);
}

enum __ClosureCtx_8031 {
    Ctx(arg0: en.Mob, arg1: en.gr.EnemyGrenade, arg2: Fx);
}

class Mob extends Entity {
    @:generated public static var __eclids: Array<Int> = [32068, 38538];

    @:s public var type: String;
    public var _infos: Rows.MobRow;
    @:s public var forcedBlueprint: String;
    @:s public var delayedVolte: { var dir: Int; var tf: Int; };
    @:s public var allowHitOverlapAnims: Bool;
    @:s public var attackeds: haxe.ds.IntMap<Bool>;
    public var oldSkills: Array<OldSkill>;
    public var skills: Array<tool.skill.Skill>;
    public var queuedOldSkill: { @:optional var a: tool.skill.OldMobSkill; @:optional var data: Null<Int>; var reqTargetInArea: Bool; };
    public var queuedSkill: { @:optional var a: tool.skill.MobSkill; @:optional var data: Null<Int>; var reqTargetInArea: Bool; };
    public var baseMoveSpeedMul: Float;
    public var baseMovePauseMul: Float;
    @:s public var move: tool.AutoMove;
    @:s public var pfEndMinDist: Int = 0;
    @:s public var threatList: Array<en.Mob.MobThreat>;
    @:s public var aTarget: Entity;
    @:s public var nemesisTarget: Entity;
    @:s public var elite: Bool;
    @:s public var loots: Array<LootType>;
    @:s public var lootDropDelay: Float;
    @:s public var multGlobalCD: Float;
    @:s public var trueLifeTier: Int;
    @:s public var eliteSkillId: String;
    public var aggrTeleport: OldSkill;
    public var necroTeleport: OldSkill;
    public var btTarget: tool.CPoint;
    public var eTeleport: OldSkill;
    public var etTarget: tool.CPoint;
    public var eSpecialInfos: Rows.MobSkillRow;
    public var eSpecialAtkUpdate: (Void -> Void);
    public var eSpecialAtkInterrupt: (Void -> Void);
    public var revive: OldSkill;
    @:s public var revivals: Int;
    @:s public var hidden: Bool;
    @:s public var revealer: Entity;
    @:s public var revealDurationS: Float;
    @:s public var flawlessLoots: Array<LootType>;
    @:s public var disableSplatter: Bool = false;
    public var disableDeathSplatter: Bool = false;
    public var forceBodyPart: Bool = false;
    public var useBodyParts: Bool = true;
    @:s public var minPfSize: Int = 3;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;
    public var particleEmitters: Array<Emitter>;
    public var thawMaxStacks: Int = 99999;
    public var thawMinDiminushingFactor: Int;
    public var thawMaxDiminushingFactor: Int;
    public var moveWalkSpeed: Float;
    public var moveWalkPause: Float;
    public var threatDistanceAttack: Float;
    public var threatChangeTargetThreshold: Float;
    public var threatDecrease: Float;
    public var threatDecreaseDelayLastIncrement: Float;
    public var threatIncrementStep: Float;
    public var threatMaxScore: Float;
    public var threatTouchIncrementStep: Float;
    public var threatTouchMaxScore: Float;
    public var detectRangeFacing: Float;
    public var detectRangeBehind: Float;
    public var poisonPropagationRange: Int;
    public var poisonMinDuration: Float;
    public var poisonDamageRatio: Float;
    public var poisonCountLimit: Int;
    public var poisonAOEDuration: Float;
    public var poisonAOEDotDuration: Float;
    public var infectionReductionOnMobKill: Float;
    public var infectionReductionOnEliteKill: Float;
    public var infectionReductionOnBossKill: Float;
    public var breachDamageThreshold: Float;
    public var breachStunDuration: Float;
    public var breachDamageReduction: Float;
    public var fallSplashDamageFactor: Float;
    public var fallSplashDamageRange: Float;
    public var fallMobLowDamage: Float;
    public var fallMobHighDamage: Float;
    public var fallMobForceDamage: Float;
    public var fallMobForceSplashDamage: Float;
    public var modBloodthirstHealPercentage: Float;
    public var modBloodthirstHealSuspend: Float;
    public var modDeathGrenadeTimer: Float;
    public var modDeathGrenadeRadius: Float;
    public var modDeathGrenadeDamage: Float;
    public var bleedMaxStack: Int;
    public var scoreModeEliteValue: Int;
    public var diminishingReturnFallOff: Float;
    public var timeDistorsionFactor: Float;
    public var petrificationFallDamageFactor: Float;
    public var lockAttackAngleDelay: Float;
    public var darknessReductionOnKill: Float;
    public var wetStatusDuration: Float;
    public var isHitAddInfection: Bool;
    public dynamic function onBodyPartCreated(bodyParts: Array<en.BodyPart>): Void {
    }

    public var breachDamage: Float = 0.0;
    public var pawGroundOffset: Int = 4;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        dmgTier = Const.getIdealMobTier(dmgTier);
        this.trueLifeTier = Const.getIdealMobTier(lifeTier);
        this.type = kind;
        this.baseMoveSpeedMul = 1.0;
        this.baseMovePauseMul = 1.0;
        super(lvl, x, y);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.threatList = ([] : Array<en.Mob.MobThreat>);
        this.loots = ([] : Array<LootType>);
        this.flawlessLoots = ([] : Array<LootType>);
        this.lootDropDelay = 0.0;
        this.elite = false;
        this.eliteSkillId = null;
        super.setBrutalityTier(dmgTier);
        super.setSurvivalTier(dmgTier);
        super.setTacticTier(dmgTier);
        this.revivals = 0;
        this.radius = 14.399999999999999;
        var var71: Int = ((((pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>).length : Int) % 2 == 0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var71) {
            this.onDirChange(var71);
        }
        @:bypassAccessor this.dir = var71;
        this.allowHitOverlapAnims = true;
        this.callInitLife();
        this.revealDurationS = 0.5;
        this.hidden = false;
        this.disableSplatter = false;
        this.attackeds = new haxe.ds.IntMap<Bool>();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var props2: Rows.MobRowProps = this._infos.props;
        var var28: Float;
        if (props2.bumpResistance != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var28 = cast(this._infos.props.bumpResistance, Float);
        } else {
            var28 = 0.0;
        }
        this.bumpResistance = var28;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var29: Float;
        if (this._infos.weight == null) {
            var29 = 0.0;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var29 = cast(this._infos.weight, Float) * (0.8 + Math.random() * 0.3999999999999999);
        }
        this.baseWeight = var29;
        this.hei = 48.0;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var props3: Rows.MobRowProps = this._infos.props;
        if (props3.dmgSoftCap != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.dmgSoftCapMin = cast(this._infos.props.dmgSoftCap[0], Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.dmgSoftCapMax = cast(this._infos.props.dmgSoftCap[1], Float);
        }
        this.multGlobalCD = 1.0;
        this.colLayer = 2;
    }

    @:generated public static function create(k: String, level_: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int = -1): en.Mob {
        var createFunc: ((pr.Level, Int, Int, Int, Int) -> en.Mob);
        if (lifeTier < 0) {
            lifeTier = dmgTier;
        }
        switch ((k : SwitchCases.KCase)) {
            case "AdeleScytheGhost":
                throw "Cannot invoke adele scythe ghost like that";
            case "AggressiveZombie":
                createFunc = en.mob.AggressiveZombie.create;
            case "AmazonBrutal":
                createFunc = __anon_19349;
            case "AmazonSurvival":
                createFunc = __anon_19350;
            case "AmazonTactic":
                createFunc = __anon_19351;
            case "AnchorGuy":
                createFunc = en.mob.AnchorGuy.create;
            case "Arbiter":
                createFunc = en.mob.Arbiter.create;
            case "Archer":
                createFunc = en.mob.Archer.create;
            case "AxeStatue":
                createFunc = en.mob.AxeStatue.create;
            case "AxeThrower":
                createFunc = en.mob.AxeThrower.create;
            case "BackShield":
                createFunc = en.mob.BackShield.create;
            case "BatDasher":
                createFunc = en.mob.BatDasher.create;
            case "BatDasherPurple":
                createFunc = en.mob.BatDasherPurple.create;
            case "BatKamikaze":
                createFunc = en.mob.BatKamikaze.create;
            case "Behemoth":
                createFunc = en.mob.boss.Behemoth.create;
            case "Beholder":
                createFunc = en.mob.boss.Beholder.create;
            case "BeholderTtcl":
                createFunc = en.mob.boss.BeholderTtcl.create;
            case "BlackBoilerRoom":
                createFunc = __anon_19638;
            case "Blobby":
                createFunc = en.mob.Blobby.create;
            case "Blowgunner":
                createFunc = en.mob.Blowgunner.create;
            case "BoilerRoom":
                createFunc = __anon_19678;
            case "Bomber":
                createFunc = en.mob.Bomber.create;
            case "BonePillar":
                createFunc = en.mob.BonePillar.create;
            case "BoneThrower":
                createFunc = en.mob.BoneThrower.create;
            case "BootlegBowman":
                createFunc = __anon_19708;
            case "BootlegHomunculus":
                createFunc = __anon_19774;
            case "BootlegRandom":
                createFunc = (lvl, x, y, dmg, life) -> en.mob.BootlegRandom.create(lvl, x, y, dmg, life, false);
            case "BootlegShovelman":
                createFunc = __anon_19814;
            case "BootlegSwordsman":
                createFunc = __anon_19822;
            case "Buer":
                createFunc = en.mob.Buer.create;
            case "Bull":
                createFunc = en.mob.Bull.create;
            case "CastleKnight":
                createFunc = en.mob.CastleKnight.create;
            case "ClusterGrenader":
                createFunc = en.mob.ClusterGrenader.create;
            case "Collector":
                createFunc = __anon_19881;
            case "Comboter":
                createFunc = en.mob.Comboter.create;
            case "CrossbowMan":
                createFunc = en.mob.CrossbowMan.create;
            case "Curser":
                createFunc = en.mob.Curser.create;
            case "Death":
                createFunc = en.mob.boss.death.Death.create;
            case "DeathMage":
                createFunc = en.mob.DeathMage.create;
            case "Decoy", "EliteSideKick", "ExplosiveBarrel", "FlyingCrow", "GenericEliteInfos", "GiantEye", "GiantHand":
                throw "Cannot create an '" + (cast Data.mob.byId.get(k) : Rows.MobRow).name + "' this way.";
            case "Defender":
                createFunc = en.mob.Defender.create;
            case "Demon":
                createFunc = en.mob.Demon.create;
            case "Dooku":
                createFunc = en.mob.boss.Dooku.create;
            case "DookuBeast":
                createFunc = en.mob.boss.DookuBeast.create;
            case "DoomBringer":
                createFunc = en.mob.DoomBringer.create;
            case "Duelist":
                createFunc = en.mob.Duelist.create;
            case "Earthquaker":
                createFunc = en.mob.Earthquaker.create;
            case "Enforcer":
                createFunc = en.mob.Enforcer.create;
            case "FatZombie":
                createFunc = en.mob.FatZombie.create;
            case "Fly":
                createFunc = en.mob.Fly.create;
            case "FlyZombie":
                createFunc = en.mob.FlyZombie.create;
            case "FlyingShooter":
                createFunc = en.mob.FlyingShooter.create;
            case "Fogger":
                createFunc = en.mob.Fogger.create;
            case "Fugitive":
                createFunc = en.mob.Fugitive.create;
            case "GardenerBoss":
                createFunc = __anon_20150;
            case "Giant":
                createFunc = en.mob.boss.Giant.create;
            case "GoldenBatKamikaze":
                createFunc = en.mob.GoldenBatKamikaze.create;
            case "Golem":
                createFunc = en.mob.Golem.create;
            case "Grenader":
                createFunc = en.mob.Grenader.create;
            case "Hammer":
                createFunc = en.mob.Hammer.create;
            case "Harpy":
                createFunc = en.mob.Harpy.create;
            case "HauntedArmor":
                createFunc = __anon_20227;
            case "Hooker":
                createFunc = en.mob.Hooker.create;
            case "Hurler":
                createFunc = en.mob.Hurler.create;
            case "Imp":
                createFunc = en.mob.Imp.create;
            case "JavelinSnake":
                createFunc = en.mob.JavelinSnake.create;
            case "KingsFinger":
                createFunc = en.mob.KingsFinger.create;
            case "KingsHand":
                createFunc = en.mob.boss.KingsHand.create;
            case "KunaiMaster":
                createFunc = en.mob.KunaiMaster.create;
            case "Lancer":
                createFunc = en.mob.Lancer.create;
            case "LancerPurple":
                createFunc = en.mob.LancerPurple.create;
            case "LeapingDuelyst":
                createFunc = en.mob.LeapingDuelyst.create;
            case "Librarian":
                createFunc = en.mob.Librarian.create;
            case "Mage360":
                createFunc = en.mob.Mage360.create;
            case "MamaTick":
                createFunc = en.mob.boss.MamaTick.create;
            case "MariaCat":
                createFunc = en.mob.MariaCat.create;
            case "Medusa":
                createFunc = en.mob.Medusa.create;
            case "Merman":
                createFunc = en.mob.Merman.create;
            case "Mimic":
                createFunc = en.mob.Mimic.create;
            case "MiniWerewolf":
                createFunc = __anon_20590;
            case "Minimoth":
                createFunc = en.mob.Minimoth.create;
            case "Morpher":
                createFunc = en.mob.Morpher.create;
            case "Necromant":
                createFunc = en.mob.Necromant.create;
            case "Ninja":
                createFunc = en.mob.Ninja.create;
            case "NoMob":
                createFunc = en.mob.Scarecrow.create;
            case "OrbLauncher":
                createFunc = en.mob.OrbLauncher.create;
            case "PirateChief":
                createFunc = en.mob.PirateChief.create;
            case "Pitcher":
                createFunc = en.mob.Pitcher.create;
            case "Queen":
                createFunc = en.mob.boss.Queen.create;
            case "Rampager":
                createFunc = en.mob.Rampager.create;
            case "Rat":
                createFunc = en.mob.Rat.create;
            case "Runner":
                createFunc = en.mob.Runner.create;
            case "S_Cat":
                throw "Cannot invoke cat pet like that";
            case "S_Fly":
                createFunc = en.mob.S_Fly.create;
            case "S_HeroChicken":
                createFunc = en.mob.S_HeroChicken.create;
            case "S_HeroWorm":
                createFunc = en.mob.S_HeroWorm.create;
            case "S_LilStaphy":
                throw "Cannot invoke mob like that";
            case "S_ProtectorMushroom":
                throw "Cannot invoke mob like that";
            case "S_WallEggWorm":
                createFunc = en.mob.S_WallEggWorm.create;
            case "S_Worm":
                createFunc = __anon_20840;
            case "S_ZombieFly":
                createFunc = en.mob.S_ZombieFly.create;
            case "Samurai":
                createFunc = en.mob.Samurai.create;
            case "Scarecrow":
                createFunc = en.mob.Scarecrow.create;
            case "Scorpio":
                createFunc = en.mob.Scorpio.create;
            case "Screamer":
                createFunc = en.mob.Screamer.create;
            case "SewerTtcl":
                createFunc = en.mob.SewerTtcl.create;
            case "Shield":
                createFunc = en.mob.Shield.create;
            case "Shielder":
                createFunc = en.mob.Shielder.create;
            case "Shocker":
                createFunc = en.mob.Shocker.create;
            case "ShopMimic":
                createFunc = __anon_20938;
            case "Skull":
                createFunc = en.mob.Skull.create;
            case "SoreLooser":
                createFunc = en.mob.SoreLooser.create;
            case "Spawner":
                createFunc = en.mob.Spawner.create;
            case "Spawnling":
                createFunc = en.mob.Spawnling.create;
            case "SpikedSatyr":
                createFunc = en.mob.SpikedSatyr.create;
            case "Spiker":
                createFunc = en.mob.Spiker.create;
            case "Spinner":
                createFunc = en.mob.Spinner.create;
            case "StompSkeleton":
                createFunc = en.mob.StompSkeleton.create;
            case "Stomper":
                createFunc = en.mob.Stomper.create;
            case "ThrowableMushroom":
                createFunc = en.mob.ThrowableMushroom.create;
            case "Tick":
                createFunc = en.mob.Tick.create;
            case "TimeKeeper":
                createFunc = en.mob.boss.TimeKeeper.create;
            case "TimeKeeperBot":
                createFunc = en.mob.TimeKeeperBot.create;
            case "U28_Steal":
                createFunc = en.mob.U28_Steal.create;
            case "U28_VacuumCleaner":
                createFunc = en.mob.U28_VacuumCleaner.create;
            case "Werewolf":
                createFunc = __anon_21124;
            case "Worm":
                createFunc = en.mob.Worm.create;
            case "WormZombie":
                createFunc = en.mob.WormZombie.create;
            case "Zombie":
                createFunc = en.mob.Zombie.create;
        }
        return createFunc(level_, cx, cy, dmgTier, lifeTier);
    }

    @:generated public static function createSideKick(h: en.Hero, k: String, cx: Int, cy: Int, tier: Int): en.Mob {
        var e: en.Mob = en.Mob.create(k, h._level, cx, cy, tier);
        h.addSideKick(e);
        e.set_team(h._team);
        e.parent = h;
        e.dx = 0.2 * h.dir;
        return e;
    }

    public function addAttack_tool_skill_mobSkill_Melee(atkType: Class<Dynamic>, id: String): tool.skill.mobSkill.Melee {
        var inf: Rows.MobSkillRow = this.getOldSkillInfos(id);
        var atk: tool.skill.mobSkill.Melee = (cast Type.createInstance(atkType, [id, this]) : tool.skill.mobSkill.Melee);
        atk.useMobSkillInfos(inf, this.getSkillSpeedMul());
        atk.initWithInfo(inf);
        this.oldSkills.push(atk);
        return atk;
    }

    public function addAttack_tool_skill_OldMobSkill(atkType: Class<Dynamic>, id: String): tool.skill.OldMobSkill {
        var inf: Rows.MobSkillRow = this.getOldSkillInfos(id);
        var atk: tool.skill.OldMobSkill = (cast Type.createInstance(atkType, [id, this]) : tool.skill.OldMobSkill);
        atk.useMobSkillInfos(inf, this.getSkillSpeedMul());
        atk.initWithInfo(inf);
        this.oldSkills.push(atk);
        return atk;
    }

    public function addAttack_tool_skill_mobSkill_TeleJump(atkType: Class<Dynamic>, id: String): tool.skill.mobSkill.TeleJump {
        var inf: Rows.MobSkillRow = this.getOldSkillInfos(id);
        var atk: tool.skill.mobSkill.TeleJump = (cast Type.createInstance(atkType, [id, this]) : tool.skill.mobSkill.TeleJump);
        atk.useMobSkillInfos(inf, this.getSkillSpeedMul());
        atk.initWithInfo(inf);
        this.oldSkills.push(atk);
        return atk;
    }

    public function get_mvWalk(): tool.mv.MobWalk {
        var move2: tool.AutoMove = this.move;
        return Std.downcast(move2, tool.mv.MobWalk);
    }

    public function get_mvFly(): tool.mv.MvFly {
        var move2: tool.AutoMove = this.move;
        return Std.downcast(move2, tool.mv.MvFly);
    }

    public function get_mvBounce(): tool.mv.MobWalkBounce {
        var move2: tool.AutoMove = this.move;
        return Std.downcast(move2, tool.mv.MobWalkBounce);
    }

    public function seeThroughOneWays(e: Entity): Bool {
        return false;
    }

    public function get_flying(): Bool {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return this._infos.genTags & ((cast 1 : Int) << 1) != 0;
    }

    public function get_slowPerStack(): Float {
        return 1.0 / this.thawMaxStacks;
    }

    public function get_slowFactor(): Float {
        var var7: Float = 1.0 - this.get_slowPerStack() * super.countAffect(133);
        if (var7 < 0.0) {
            return 0.0;
        }
        return (var7 > 1.0 ? 1.0 : var7);
    }

    public override function createAttackSource(): Void {
        this.attackSource = new tool.atk.atkSources.MobAttackSource(this);
    }

    public override function createAttackTarget(): Void {
        this.attackTarget = new tool.atk.atkTargets.MobAttackTarget(this);
    }

    public override function get_tmod(): Float {
        if (Main.ME.options.assistMode.slowerMobs) {
            return pr.Game.ME.tmod * 0.85;
        }
        return pr.Game.ME.tmod;
    }

    public override function initLife(v: Float, max: Null<Int>): Void {
        var mul: Float;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.genTags & 1 << 2 != 0) {
            mul = 1.0 + (this._level == null ? null : this._level.game.user).br_getBossExtraLife();
        } else {
            if (this.elite) {
                mul = 1.0 + (this._level == null ? null : this._level.game.user).br_getEliteExtraLife();
            } else {
                mul = 1.0;
            }
        }
        var v2: Float = v * mul;
        var var20: Null<Int>;
        if (max == null) {
            var20 = null;
        } else {
            var20 = Std.int(cast(max, Int) * mul);
        }
        super.initLife(v2, var20);
    }

    public override function init(): Void {
        this.initCDBData();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var10: Float;
        if (this._infos.props.moveSpeedMul == null) {
            var10 = 1.0;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var10 = cast(this._infos.props.moveSpeedMul, Float);
        }
        this.baseMoveSpeedMul = var10;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var11: Float;
        if (this._infos.props.movePauseMul == null) {
            var11 = 1.0;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var11 = cast(this._infos.props.movePauseMul, Float);
        }
        this.baseMovePauseMul = var11;
        super.init();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.glowInnerColor != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor2: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor2, Int), this._infos.glowOuterColor, null, null);
        }
        this.initSkills();
        this.initMove();
        if (tool.DLC.mobIsPressHidden(this.type)) {
            this.destroy();
        }
        if (this.canApplyColorSwap()) {
            this.applyColorSwap();
        }
        this.onSprAlphaChanged = this.onMobAlphaChanged;
    }

    public function initCDBData(): Void {
        this.thawMaxStacks = Std.int((5 : Float));
        this.thawMinDiminushingFactor = Std.int((15 : Float));
        this.thawMaxDiminushingFactor = Std.int((25 : Float));
        this.moveWalkSpeed = 0.07;
        var var3: Array<Float> = [0.3];
        var var7: libs.Rand = null;
        var var69: Float;
        if (var3.length == 1) {
            if (Cdb.NO_RANDOM) {
                var69 = var3[0];
            } else {
                var var72: Float;
                var72 = var3[0];
                var var13: Float;
                if (var7 == null) {
                    var13 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var82: Float;
                    var82 = (var7.seed * 16807.0) % 2147483647.0;
                    var7.seed = var82;
                    var13 = 0.9 + ((Std.int(var82) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var94: Float;
                var94 = var72 * var13;
                var69 = (Type.typeof(var3[0]) == Type.ValueType.TInt ? Std.int((var94 > 0.0 ? var94 + 0.5 : (var94 < 0.0 ? var94 - 0.5 : 0.0))) : var94);
            }
        } else {
            if (var7 == null) {
                var var110: Float;
                var110 = var3[0];
                var var116: Float;
                var116 = var3[1];
                var69 = var110 + Math.random() * (var116 - var110);
            } else {
                var var126: Float;
                var126 = var3[0];
                var var134: Float;
                var134 = (var7.seed * 16807.0) % 2147483647.0;
                var7.seed = var134;
                var69 = var126 + ((Std.int(var134) & 1073741823) : Int) % 10007 / 10007.0 * (var3[1] - var126);
            }
        }
        this.moveWalkPause = var69;
        this.threatDistanceAttack = (15 : Float);
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get("ChangeTargetThreshold");
        }
        var var158: Float;
        if (c == null) {
            var158 = 0.0;
        } else {
            var cValue1: Dynamic = c.value1;
            var var12: libs.Rand = null;
            if (cValue1 == null) {
                var158 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(cValue1);
                switch (typeof2) {
                    case TInt, TFloat:
                        var158 = cast(cValue1, Float);
                    case TBool:
                        var158 = (cast(cValue1, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var var8: Array<Float>;
                        var8 = cValue1;
                        if (var8.length == 1) {
                            if (Cdb.NO_RANDOM) {
                                var158 = var8[0];
                            } else {
                                var var180: Float = var8[0];
                                var var189: Float;
                                if (var12 == null) {
                                    var189 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var194: Float = (var12.seed * 16807.0) % 2147483647.0;
                                    var12.seed = var194;
                                    var189 = 0.9 + ((Std.int(var194) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var206: Float = var180 * var189;
                                var158 = (Type.typeof(var8[0]) == Type.ValueType.TInt ? Std.int((var206 > 0.0 ? var206 + 0.5 : (var206 < 0.0 ? var206 - 0.5 : 0.0))) : var206);
                            }
                        } else {
                            if (var12 == null) {
                                var var223: Float = var8[0];
                                var var229: Float = var8[1];
                                var158 = var223 + Math.random() * (var229 - var223);
                            } else {
                                var var239: Float = var8[0];
                                var var247: Float = (var12.seed * 16807.0) % 2147483647.0;
                                var12.seed = var247;
                                var158 = var239 + ((Std.int(var247) & 1073741823) : Int) % 10007 / 10007.0 * (var8[1] - var239);
                            }
                        }
                    case TClass(String):
                        var158 = cast(Std.parseInt("0x" + (cValue1 == null ? null : Std.string(cValue1)).substr(1, 999)), Int);
                    default:
                        var158 = 0.0;
                }
            }
        }
        this.threatChangeTargetThreshold = var158;
        this.threatDecrease = (16 : Float);
        this.threatDecreaseDelayLastIncrement = 1.7;
        this.threatIncrementStep = (3 : Float);
        this.threatMaxScore = (25 : Float);
        this.threatTouchIncrementStep = (15 : Float);
        this.threatTouchMaxScore = (50 : Float);
        this.detectRangeFacing = (15 : Float);
        this.detectRangeBehind = (7 : Float);
        this.poisonPropagationRange = Std.int((5 : Float));
        this.poisonMinDuration = 0.4;
        this.poisonDamageRatio = 0.75;
        this.poisonCountLimit = Std.int((5 : Float));
        this.poisonAOEDuration = (2 : Float);
        this.poisonAOEDotDuration = (5 : Float);
        this.infectionReductionOnMobKill = 1.8;
        this.infectionReductionOnEliteKill = (25 : Float);
        this.infectionReductionOnBossKill = (250 : Float);
        this.breachDamageThreshold = (100 : Float);
        this.breachStunDuration = 1.4;
        this.breachDamageReduction = (20 : Float);
        this.fallSplashDamageFactor = 0.5;
        this.fallSplashDamageRange = (2 : Float);
        var var321: Array<Float> = [100.0];
        var var322: libs.Rand = null;
        var var333: Float;
        if (var321.length == 1) {
            if (Cdb.NO_RANDOM) {
                var333 = var321[0];
            } else {
                var var336: Float;
                var336 = var321[0];
                var var345: Float;
                if (var322 == null) {
                    var345 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var350: Float;
                    var350 = (var322.seed * 16807.0) % 2147483647.0;
                    var322.seed = var350;
                    var345 = 0.9 + ((Std.int(var350) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var362: Float;
                var362 = var336 * var345;
                var333 = (Type.typeof(var321[0]) == Type.ValueType.TInt ? Std.int((var362 > 0.0 ? var362 + 0.5 : (var362 < 0.0 ? var362 - 0.5 : 0.0))) : var362);
            }
        } else {
            if (var322 == null) {
                var var381: Float;
                var381 = var321[0];
                var var387: Float;
                var387 = var321[1];
                var333 = var381 + Math.random() * (var387 - var381);
            } else {
                var var397: Float;
                var397 = var321[0];
                var var405: Float;
                var405 = (var322.seed * 16807.0) % 2147483647.0;
                var322.seed = var405;
                var333 = var397 + ((Std.int(var405) & 1073741823) : Int) % 10007 / 10007.0 * (var321[1] - var397);
            }
        }
        this.fallMobLowDamage = var333;
        var var32: Array<Float> = [250.0];
        var var17: libs.Rand = null;
        var var441: Float;
        if (var32.length == 1) {
            if (Cdb.NO_RANDOM) {
                var441 = var32[0];
            } else {
                var var444: Float;
                var444 = var32[0];
                var var453: Float;
                if (var17 == null) {
                    var453 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var458: Float;
                    var458 = (var17.seed * 16807.0) % 2147483647.0;
                    var17.seed = var458;
                    var453 = 0.9 + ((Std.int(var458) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var470: Float;
                var470 = var444 * var453;
                var441 = (Type.typeof(var32[0]) == Type.ValueType.TInt ? Std.int((var470 > 0.0 ? var470 + 0.5 : (var470 < 0.0 ? var470 - 0.5 : 0.0))) : var470);
            }
        } else {
            if (var17 == null) {
                var var489: Float;
                var489 = var32[0];
                var var495: Float;
                var495 = var32[1];
                var441 = var489 + Math.random() * (var495 - var489);
            } else {
                var var505: Float;
                var505 = var32[0];
                var var513: Float;
                var513 = (var17.seed * 16807.0) % 2147483647.0;
                var17.seed = var513;
                var441 = var505 + ((Std.int(var513) & 1073741823) : Int) % 10007 / 10007.0 * (var32[1] - var505);
            }
        }
        this.fallMobHighDamage = var441;
        var var39: Array<Float> = [45.0];
        var var33: libs.Rand = null;
        var var549: Float;
        if (var39.length == 1) {
            if (Cdb.NO_RANDOM) {
                var549 = var39[0];
            } else {
                var var552: Float;
                var552 = var39[0];
                var var561: Float;
                if (var33 == null) {
                    var561 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var566: Float;
                    var566 = (var33.seed * 16807.0) % 2147483647.0;
                    var33.seed = var566;
                    var561 = 0.9 + ((Std.int(var566) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var578: Float;
                var578 = var552 * var561;
                var549 = (Type.typeof(var39[0]) == Type.ValueType.TInt ? Std.int((var578 > 0.0 ? var578 + 0.5 : (var578 < 0.0 ? var578 - 0.5 : 0.0))) : var578);
            }
        } else {
            if (var33 == null) {
                var var597: Float;
                var597 = var39[0];
                var var603: Float;
                var603 = var39[1];
                var549 = var597 + Math.random() * (var603 - var597);
            } else {
                var var613: Float;
                var613 = var39[0];
                var var621: Float;
                var621 = (var33.seed * 16807.0) % 2147483647.0;
                var33.seed = var621;
                var549 = var613 + ((Std.int(var621) & 1073741823) : Int) % 10007 / 10007.0 * (var39[1] - var613);
            }
        }
        this.fallMobForceDamage = var549;
        var var42: Array<Float> = [45.0];
        var var40: libs.Rand = null;
        var var657: Float;
        if (var42.length == 1) {
            if (Cdb.NO_RANDOM) {
                var657 = var42[0];
            } else {
                var var660: Float;
                var660 = var42[0];
                var var669: Float;
                if (var40 == null) {
                    var669 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var674: Float;
                    var674 = (var40.seed * 16807.0) % 2147483647.0;
                    var40.seed = var674;
                    var669 = 0.9 + ((Std.int(var674) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var686: Float;
                var686 = var660 * var669;
                var657 = (Type.typeof(var42[0]) == Type.ValueType.TInt ? Std.int((var686 > 0.0 ? var686 + 0.5 : (var686 < 0.0 ? var686 - 0.5 : 0.0))) : var686);
            }
        } else {
            if (var40 == null) {
                var var705: Float;
                var705 = var42[0];
                var var711: Float;
                var711 = var42[1];
                var657 = var705 + Math.random() * (var711 - var705);
            } else {
                var var721: Float;
                var721 = var42[0];
                var var729: Float;
                var729 = (var40.seed * 16807.0) % 2147483647.0;
                var40.seed = var729;
                var657 = var721 + ((Std.int(var729) & 1073741823) : Int) % 10007 / 10007.0 * (var42[1] - var721);
            }
        }
        this.fallMobForceSplashDamage = var657;
        this.modBloodthirstHealPercentage = 0.05;
        this.modBloodthirstHealSuspend = (4 : Float);
        this.modDeathGrenadeTimer = (1 : Float);
        this.modDeathGrenadeRadius = 2.5;
        var var45: Array<Float> = [5.0];
        var var43: libs.Rand = null;
        var var771: Float;
        if (var45.length == 1) {
            if (Cdb.NO_RANDOM) {
                var771 = var45[0];
            } else {
                var var774: Float;
                var774 = var45[0];
                var var783: Float;
                if (var43 == null) {
                    var783 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var788: Float;
                    var788 = (var43.seed * 16807.0) % 2147483647.0;
                    var43.seed = var788;
                    var783 = 0.9 + ((Std.int(var788) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var800: Float;
                var800 = var774 * var783;
                var771 = (Type.typeof(var45[0]) == Type.ValueType.TInt ? Std.int((var800 > 0.0 ? var800 + 0.5 : (var800 < 0.0 ? var800 - 0.5 : 0.0))) : var800);
            }
        } else {
            if (var43 == null) {
                var var819: Float;
                var819 = var45[0];
                var var825: Float;
                var825 = var45[1];
                var771 = var819 + Math.random() * (var825 - var819);
            } else {
                var var835: Float;
                var835 = var45[0];
                var var843: Float;
                var843 = (var43.seed * 16807.0) % 2147483647.0;
                var43.seed = var843;
                var771 = var835 + ((Std.int(var843) & 1073741823) : Int) % 10007 / 10007.0 * (var45[1] - var835);
            }
        }
        this.modDeathGrenadeDamage = var771;
        this.bleedMaxStack = Std.int((5 : Float));
        this.scoreModeEliteValue = Std.int((5 : Float));
        this.diminishingReturnFallOff = (5 : Float);
        this.timeDistorsionFactor = 0.05;
        this.petrificationFallDamageFactor = 1.5;
        this.lockAttackAngleDelay = 0.35;
        this.darknessReductionOnKill = 0.11;
        this.wetStatusDuration = (10 : Float);
        this.isHitAddInfection = (0 : Float) >= 1.0;
    }

    public function onMobAlphaChanged(oldVal: Float, newVal: Float): Void {
        if (this.spr == null) {
            return;
        }
        if (newVal < 1.0 && this.spr.blendMode == h2d.BlendMode.None) {
            this.spr.blendMode = h2d.BlendMode.Alpha;
        } else {
            if (newVal == 1.0 && this.spr.blendMode == h2d.BlendMode.Alpha) {
                this.spr.blendMode = h2d.BlendMode.None;
            }
        }
    }

    public function reloadLife(): Void {
        var lifePrct: Float = super.getLifeRatio();
        this.callInitLife();
        var life2: Float = this.life;
        this.life = Math.ceil(life2 * lifePrct);
    }

    public function callInitLife(): Void {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life2: Dynamic = this._infos.life;
        var var8: libs.Rand = null;
        var var9: Bool = false;
        var var11: Float;
        if (life2 == null) {
            var11 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(life2);
            switch (typeof2) {
                case TInt, TFloat:
                    var11 = cast(life2, Float);
                case TBool:
                    var11 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var var21: Array<Float>;
                    var21 = life2;
                    if (var21.length == 1) {
                        if (var9 || Cdb.NO_RANDOM) {
                            var11 = var21[0];
                        } else {
                            var var55: Float = var21[0];
                            var var25: Float;
                            if (var8 == null) {
                                var25 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var65: Float = (var8.seed * 16807.0) % 2147483647.0;
                                var8.seed = var65;
                                var25 = 0.9 + ((Std.int(var65) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var77: Float = var55 * var25;
                            var11 = (Type.typeof(var21[0]) == Type.ValueType.TInt ? Std.int((var77 > 0.0 ? var77 + 0.5 : (var77 < 0.0 ? var77 - 0.5 : 0.0))) : var77);
                        }
                    } else {
                        if (var9) {
                            var11 = (var21[0] + var21[1]) * 0.5;
                        } else {
                            if (var8 == null) {
                                var var108: Float = var21[0];
                                var var114: Float = var21[1];
                                var11 = var108 + Math.random() * (var114 - var108);
                            } else {
                                var var124: Float = var21[0];
                                var var132: Float = (var8.seed * 16807.0) % 2147483647.0;
                                var8.seed = var132;
                                var11 = var124 + ((Std.int(var132) & 1073741823) : Int) % 10007 / 10007.0 * (var21[1] - var124);
                            }
                        }
                    }
                case TClass(String):
                    var11 = cast(Std.parseInt("0x" + (life2 == null ? null : Std.string(life2)).substr(1, 999)), Int);
                default:
                    var11 = 0.0;
            }
        }
        var life: Int = Math.ceil(var11 * Main.ME.options.assistMode.enemyHealth);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (cast(this._infos.props.doNotScaleLife, Bool)) {
            this.initLife(life, null);
        } else {
            var scaleMobLifeToTier2: Float = Const.scaleMobLifeToTier(life, this.trueLifeTier);
            this.initLife(scaleMobLifeToTier2, null);
        }
    }

    public override function initGfx(): Void {
        var var37: (Void -> Bool);
        var var42: __ClosureCtx_7971;
        var var41: (Void -> Void);
        super.initGfx();
        super.set_easeSpritePos(true);
        this.initSprite(Assets.gameElements, "todoRed", null, null, null, null, null, null);
        super.enableBar(15279397, true);
        this.visible = !this.hidden;
        if (this.elite) {
            en.mob.EliteSideKick.preloadGfx();
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var emitterConfs: Array<{ var conf: String; var count: Int; var spriteBatch: Int; var tickRate: Float; var trackerName: String; }> = cast this._infos.particles;
        if (emitterConfs.length > 0) {
            this.particleEmitters = ([] : Array<Emitter>);
            var i: Int = 0;
            var rpConfs = emitterConfs;
            var rpI = 0;
            while (rpI < rpConfs.length) {
                var emitterConf = rpConfs[rpI++];
                var fx2: Fx = this._level.fx;
                var sprX: Null<Float> = this.spr.x;
                var sprY: Null<Float> = this.spr.y;
                var emitterConfTickRate: Null<Float> = emitterConf.tickRate;
                var particleEmitter: Emitter = new Emitter("mobEmitter" + this.__uid, 60);
                if (sprX != null) {
                    particleEmitter.x = cast(sprX, Float);
                }
                if (sprY != null) {
                    particleEmitter.y = cast(sprY, Float);
                }
                if (emitterConfTickRate != null) {
                    particleEmitter.tickS = cast(emitterConfTickRate, Float);
                }
                particleEmitter.padding = 100;
                var emitters2: Array<Emitter> = cast fx2.emitters;
                emitters2.push(particleEmitter);
                var37 = () -> {
        var viewport2: Viewport = fx2.viewport;
        var x2: Float = particleEmitter.x;
        var y2: Float = particleEmitter.y;
        var padding2: Int = particleEmitter.padding;
        if (viewport2.x + (viewport2.wid >> 1) + padding2 < x2) return false;
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = particleEmitter.wid;
            if (x2 + wid2 < var25) return false;
        if (viewport2.y + (viewport2.hei >> 1) + padding2 < y2) return false;
        var var44: Float = viewport2.y - (viewport2.hei >> 1) - padding2;
        if (y2 + particleEmitter.hei < var44) return false;
        return true;
    };
                particleEmitter.activeCond = var37;
                var sb: HSpriteBatch;
                var emitterConfSpriteBatch: Int = emitterConf.spriteBatch;
                switch (emitterConfSpriteBatch) {
                    case 0:
                        sb = this._level.fx.bgNormalSb;
                    case 1:
                        sb = this._level.fx.bgAddSb;
                    case 2:
                        sb = this._level.fx.bgDisplaceSb;
                    case 3:
                        sb = this._level.fx.midAddSb;
                    case 4:
                        sb = this._level.fx.mainDisplaceSb;
                    case 5:
                        sb = this._level.fx.topNormalSb;
                    case 6:
                        sb = this._level.fx.topAddSb;
                    case 7:
                        sb = this._level.fx.topDisplaceSb;
                }
                particleEmitter.activeCond = function(): Bool {
        if (this.isOnScreen && this.spr != null) {
            return this.visible;
        }
        return false;
    };
                var41 = function(): Void {
                    var trackerName2: String = emitterConf.trackerName;
                    if (trackerName2 != "") {
                        if (this.animationTracks != null) {
                            var tracker: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get(emitterConf.trackerName);
                            var posX = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir + (tracker : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
                            var posY = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY + (tracker : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
                            var rpW: Null<Float> = null;
                            var rpH: Null<Float> = null;
                            particleEmitter.x = posX;
                            particleEmitter.y = posY;
                            if (rpW != null) particleEmitter.wid = cast(rpW,Float);
                            if (rpH != null) particleEmitter.hei = cast(rpH,Float);
                            if (rpH == null && rpW != null) particleEmitter.hei = cast(rpW,Float);
                        } else {
                            var var10 = this.spr.y;
                            var rpW: Null<Float> = null;
                            var rpH: Null<Float> = null;
                            particleEmitter.x = this.spr.x;
                            particleEmitter.y = var10;
                            if (rpW != null) particleEmitter.wid = cast(rpW,Float);
                            if (rpH != null) particleEmitter.hei = cast(rpH,Float);
                            if (rpH == null && rpW != null) particleEmitter.hei = cast(rpW,Float);
                        }
                    } else {
                        var var10 = this.spr.y;
                        var rpW: Null<Float> = null;
                        var rpH: Null<Float> = null;
                        particleEmitter.x = this.spr.x;
                        particleEmitter.y = var10;
                        if (rpW != null) particleEmitter.wid = cast(rpW,Float);
                        if (rpH != null) particleEmitter.hei = cast(rpH,Float);
                        if (rpH == null && rpW != null) particleEmitter.hei = cast(rpW,Float);
                    }
                    var j: Int = 0;
                    var count2: Int = emitterConf.count;
                    while (j < count2) {
                        j++;
                        this._level.fx.generateParticleFromConf((emitterConf : Data.Mob_particles).conf, this._level.fx.pool, sb, particleEmitter.x, particleEmitter.y, this.dir, this.spr.alpha);
                    }
                };
                particleEmitter.onUpdate = var41;
                this.particleEmitters.push(particleEmitter);
                i++;
            }
        }
    }

    public function getMobSprites(): Array<h2d.Drawable> {
        return [this.spr];
    }

    public function canApplyColorSwap(): Bool {
        return true;
    }

    public function applyColorSwap(): Void {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var colorSwapData: Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }> = tool.CdbTypeConverter.getColorSwapData(this._infos);
        if (colorSwapData.length > 0) {
            for (sprite in this.getMobSprites()) {
                sprite.removeShader((cast sprite.getShader(ColorSwapping) : ColorSwapping));
                (cast sprite.addShader(new ColorSwapping(colorSwapData)) : ColorSwapping);
            }
        }
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.spr.blendMode = h2d.BlendMode.None;
        if (this._team == this._level.teamMob) {
            this.outlineColor = -16777216 | Main.ME.options.outlineMobsColor;
            if (Main.ME.options.outlineMobs) {
                this.enableOutline();
            }
        } else {
            if (this._team == this._level.teamHero) {
                this.outlineColor = -16777216 | Main.ME.options.outlineActivesColor;
                if (Main.ME.options.outlineActives) {
                    this.enableOutline();
                }
            }
        }
    }

    public function canBeGrabbedByHomunculus(): Bool {
        return !Std.is(this, en.mob.EliteSideKick);
    }

    public function isSideKick(): Bool {
        if (!Std.is(this, en.mob.EliteSideKick)) {
            if (this.affects[35].length <= 0) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                return cast(this._infos.props.isTrashMob, Bool);
            }
        }
        return true;
    }

    public override function invisibilitySuspended(): Bool {
        if (!super.invisibilitySuspended()) {
            return this.hasSkillCharging();
        }
        return true;
    }

    public function initMove(): Void {
        this.move = new tool.mv.MobWalk(this);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "delayedReveal":
                if (this.hidden) {
                    this.reveal();
                }
            case "eCageRunning":
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("cage");
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(94371840, inf.coolDown * this.cd.baseFps, false);
            case "rising":
                this.onRevealComplete();
        }
    }

    public function isWalking(): Bool {
        var var18: Bool;
        if (this._level != null) {
            var var2: LevelMap = (this._level == null ? null : this._level.map);
            if (var2 != null) {
                var var25: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var27: Int;
                var27 = this.cy + 1;
                var var50: LevelMap;
                var var52: Int;
                var var53: Int;
                if ((cx2 >= 0 && cx2 < var25.wid && var27 >= 0 && var27 < var25.hei ? var25.collisions[cx2 + var27 * var25.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var18 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var50 = null;
                        } else {
                            var50 = this._level.map;
                        }
                        var52 = this.cx;
                        var53 = this.cy;
                        var18 = var52 >= 0 && var52 < var50.wid && var53 >= 0 && var53 < var50.hei && var50.collisions[var52 + var53 * var50.wid] & 512 != 0;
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
        if (var18 && !this.isUnconscious() && !this.moveBlocked() && (!this.aiLocked() || this._level.game.hasCinematic())) {
            return this.isMovingAtWalkSpeed();
        }
        return false;
    }

    public function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) >= 0.03 * this.getMoveSpeedMul();
    }

    public function onDetectRevealer(h: en.Hero): Void {
        var var2: Int = (h == null ? this.dir : ((this.cx + this.xr) * 24.0 > (h.cx + h.xr) * 24.0 ? -1 : 1));
        var var18: Int = (var2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var18) {
            this.onDirChange(var18);
        }
        @:bypassAccessor this.dir = var18;
        this.delayedRevealS(Math.random());
    }

    public function hide(revealDurationS: Float): Void {
        this.hidden = true;
        this.visible = false;
        super.disableRepellingForS(99999.0, true);
        this.revealDurationS = revealDurationS;
    }

    public function onRevealComplete(): Void {
    }

    public function reveal(): Void {
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer2: Entity = this.revealer;
            var var5: Int = (revealer2 == null ? this.dir : ((revealer2.cx + revealer2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var var31: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var31) {
                this.onDirChange(var31);
            }
            @:bypassAccessor this.dir = var31;
            this.addThreat(this.revealer, 100.0);
        }
        this.visible = true;
        this.lockAiS(this.revealDurationS);
        this.cd._setS(262144000, this.revealDurationS, false);
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(262144000);
        var var66: Float = (get3 == null ? 0.0 : get3.frames);
        cd3._setF(260046848, var66 / this.cd.baseFps * 0.75 * cd4.baseFps, false);
    }

    public function delayedRevealS(s: Float): Void {
        if (!this.hidden || this.cd.fastCheck.exists(343932928)) {
            return;
        }
        if (s <= 0.0) {
            this.reveal();
        } else {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(343932928, s * this.cd.baseFps, false);

        }
    }

    public function canBeElite(): Bool {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return this._infos.canBeElite;
    }

    public function setElite(disableEliteSkill: Bool): Void {
        var var60: Float;
        var var26: Float;
        if (this.elite) {
            return;
        }
        this.elite = true;
        var var54: Int = Std.int(((this : en.Mob).brutalityTier + (this : en.Mob).survivalTier + (this : en.Mob).tacticTier) / 3.0) + 1;
        super.setBrutalityTier(var54);
        super.setSurvivalTier(var54);
        super.setTacticTier(var54);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life2: Dynamic = this._infos.life;
        var var14: libs.Rand = null;
        var var58: Bool = false;
        if (life2 == null) {
            var60 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(life2);
            switch (typeof2) {
                case TInt, TFloat:
                    var60 = cast(life2, Float);
                case TBool:
                    var60 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var var23: Array<Float> = life2;
                    if (var23.length == 1) {
                        if (var58 || Cdb.NO_RANDOM) {
                            var60 = var23[0];
                        } else {
                            var var76: Float = var23[0];
                            if (var14 == null) {
                                var26 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var26 = 0.9 + var14.rand() * 0.20000000000000007;
                            }
                            var var98: Float = var76 * var26;
                            var var111: Float = (Type.typeof(var23[0]) == Type.ValueType.TInt ? Std.int((var98 > 0.0 ? var98 + 0.5 : (var98 < 0.0 ? var98 - 0.5 : 0.0))) : var98);
                            var60 = var111;
                        }
                    } else {
                        if (var58) {
                            var60 = (var23[0] + var23[1]) * 0.5;
                        } else {
                            if (var14 == null) {
                                var var129: Float = var23[0];
                                var var135: Float = var23[1];
                                var60 = var129 + Math.random() * (var135 - var129);
                            } else {
                                var var145: Float = var23[0];
                                var60 = var145 + var14.rand() * (var23[1] - var145);
                            }
                        }
                    }
                case TClass(String):
                    var60 = cast(Std.parseInt("0x" + (life2 == null ? null : Std.string(life2)).substr(1, 999)), Int);
                default:
                    var60 = 0.0;
            }
        }
        var scaleMobLifeToTier2: Float = Const.scaleMobLifeToTier(var60 + 420.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        this.initLife(scaleMobLifeToTier2, null);
        var bumpResistance2: Float = this.bumpResistance;
        this.bumpResistance = (bumpResistance2 > 0.75 ? bumpResistance2 : 0.75);
        super.setAffectResist(8, 0.15);
        super.setAffectResist(23, 0.15);
        super.setAffectResist(46, 0.15);
        super.setAffectResist(15, 0.15);
        super.setAffectResist(89, 0.5);
        super.setAffectResist(90, 0.5);
        super.setAffectResist(88, 0.5);
        super.setAffectResist(91, 0.5);
        if (this.affects[35].length <= 0) {
            this.setAffectS(33, 99999.0);
        }
        super.createConfLight("Elite");
        super.createLight(16711680, 1.8, cast 10, 0.5);
        if (this.affects[60].length <= 0) {
            this.customStatuses.remove("elite");
            this.refreshIcons();
            this.customStatuses.push("elite");
            this.refreshIcons();
        }
        if (disableEliteSkill) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(102760448, 99999.0 * this.cd.baseFps, false);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(102760448);
        }
        this.refreshIcons();
        this.initSkills();
    }


    public function turnIntoPokebombElite(): en.Mob {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var outType: String;
        if (this._infos.canBeElite) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            outType = this._infos.id;
        } else {
            outType = this.getAltEliteForm();
        }
        var e: en.Mob = en.Mob.create(outType, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        this.initPokebombElite(e);
        this.destroy();
        return e;
    }

    public function getAltEliteForm(): String {
        return "Zombie";
    }

    public function initPokebombElite(e: en.Mob): en.Mob {
        var var2: User = (this._level == null ? null : this._level.game.user);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        e.forcedBlueprint = var2.getPokebombBlueprintFor(this._infos.id, cast this._level.game.hero.blueprints);
        e.setElite(true);
        e.eliteWakeUp(this.parent);
        e.setAffectS(60, 99999.0);
        e.setAffectS(8, 1.2);
        if (this.cd.fastCheck.exists(190840832)) {
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(190840832, 99999.0 * e.cd.baseFps, false);
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/enm/enm_elite_phase.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        Boot.ME.slowMo(0.7, 0.2, true, null);
        return e;
    }

    public function lookAtDelayed(e: Entity): Bool {
        var var3: Int = e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
        return this.setDirDelayed(var3);
    }

    public function onDelayedVolteStart(): Void {
    }

    public function onDelayedVolteCancel(): Void {
    }

    public function onDelayedVolteDone(): Void {
    }

    public function setDirDelayed(d: Int): Bool {
        if (this.dir == d) {
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            return true;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.props.cannotChangeDir == true) {
            return this.dir == d;
        }
        if (this.aiLocked() || this.isUnconscious() || this.moveBlocked()) {
            return false;
        }
        if (this.delayedVolte != null && this.delayedVolte.dir == d) {
            return false;
        }
        var t: Float = this.getVolteDelay();
        if (this._level.game.infection.volteDivider.isActive && !this.elite) {
            t /= this._level.game.infection.volteDivider.value;
        }
        if (this.cd.fastCheck.exists(58720256) && !this.elite) {
            t /= pow.Taunt.VOLTEDIVIDER;
        }
        var var52: Float = t * 30.0;
        var var53: { var dir: Int; var tf: Int; } = { dir: d, tf: Std.int((var52 > 0.0 ? var52 + 0.5 : (var52 < 0.0 ? var52 - 0.5 : 0.0))) };
        this.delayedVolte = var53;
        this.onDelayedVolteStart();
        return false;
    }

    public function getVolteDelay(): Float {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.volteDelay == null) {
            return 0.28;
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return cast(this._infos.volteDelay, Float);
    }

    public override function lookAt(e: Entity): Void {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.props.cannotChangeDir != true) {
            super.lookAt(e);
        }
    }

    public function getOldSkillInfos(id: String): Rows.MobSkillRow {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var arr: Array<Rows.MobSkillRow> = cast this._infos.skill;
        var i = 0;
        while (i < arr.length) {
            var s = arr[i++];
            if (s.id == id) {
                return s;
            }
        }
        return null;
    }

    public function getSkillInfos(id: String): { var area: Array<Rows.MobRowNewSkillArea>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<Rows.MobRowNewSkillCommonEffects>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<Rows.MobNewSkillFxRow>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Rows.MobRowNewSkillProjectile>; var props: Rows.MobSkillRowProps; var sfx: Array<Rows.MobRowNewSkillSfx>; var triggerFlags: Int; } {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var arr:Array<{ var area: Array<Rows.MobRowNewSkillArea>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<Rows.MobRowNewSkillCommonEffects>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<Rows.MobNewSkillFxRow>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Rows.MobRowNewSkillProjectile>; var props: Rows.MobRowNewSkillProps; var sfx: Array<Rows.MobRowNewSkillSfx>; var triggerFlags: Int; }>=cast this._infos.newSkill;
        var i = 0;
        while (i < arr.length) {
            var s = arr[i++];
            if (s.id == id) {
                return s;
            }
        }
        return null;
    }

    public function getEliteSkillInfos(id: String): Rows.MobSkillRow {
        var arr = (cast Data.mob.byId.get("GenericEliteInfos") : Rows.MobRow).skill;
        var i = 0;
        while (i < arr.length) {
            var s = arr[i++];
            if (s.id == id) {
                return s;
            }
        }
        return null;
    }

    public function canTeleportNow(): Bool {
        if (this.life > 0 && !this.destroyed && !this.isUnconscious()) {
            if (this.affects[28].length <= 0 && !this.hasSkillCharging()) {
                var unavailableSkill: tool.skill.OldMobSkill = null;
                var var17: Bool = (this.queuedOldSkill == null ? false : unavailableSkill == null || this.queuedOldSkill.a == unavailableSkill);
                return !var17;
            }
        }
        return false;
    }

    public function canUseAggressiveTeleport(): Bool {
        var var17: Bool;
        if (this.life > 0 && !this.destroyed && (this._level.game.user.br_hasAggressiveMobs() || this.cd.fastCheck.exists(58720256)) && this._team == this._level.teamMob) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var17 = this._infos.genTags & ((cast 1 : Int) << 2) == 0;
        } else {
            var17 = false;
        }
        var var19: Bool;
        if (var17 && !this.elite) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var19 = this._infos.genTags & ((cast 1 : Int) << 5) == 0;
        } else {
            var19 = false;
        }
        var var20: Null<Int>;
        var var21: Null<Int>;
        var var22: Null<Int>;
        var var23: Null<Int>;
        var var24: Null<Int>;
        var var27: LevelMap;
        if (var19) {
            var20 = null;
            var21 = null;
            var22 = null;
            var23 = 0;
            var24 = null;
            if (this._level == null) {
                var27 = null;
            } else {
                var27 = this._level.map;
            }
        } else {
            return false;
        }
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var27.infos.flagsProps;
        var var63: Bool;
        if (var20 != null) {
            var63 = infosFlagsProps.genFlags & 1 << cast(var20, Int) != 0;
        } else {
            if (var21 != null) {
                var63 = infosFlagsProps.lootFlags & 1 << cast(var21, Int) != 0;
            } else {
                if (var22 != null) {
                    var63 = infosFlagsProps.gameplayFlags & 1 << cast(var22, Int) != 0;
                } else {
                    if (var23 != null) {
                        var63 = infosFlagsProps.metaFlags & 1 << cast(var23, Int) != 0;
                    } else {
                        var63 = var24 == null || infosFlagsProps.visualFlags & 1 << cast(var24, Int) != 0;
                    }
                }
            }
        }
        return !var63;
    }

    public function setChargeTimerForAggressiveTeleport(value: Float): Void {
        if (this.aggrTeleport != null) {
            var inf: Rows.MobSkillRow = this.getEliteSkillInfos("aggressiveTeleport");
            this.aggrTeleport.setTimers(value, 0.0, inf.lockAiAfter);
        }
    }

    public function resetChargeTimerForAggressiveTeleport(): Void {
        if (this.aggrTeleport != null) {
            var inf: Rows.MobSkillRow = this.getEliteSkillInfos("aggressiveTeleport");
            this.aggrTeleport.setTimers(inf.charge, 0.0, inf.lockAiAfter);
        }
    }

    public function initSkills(): Void {
        if (this.oldSkills != null) {
            for (e1001 in this.oldSkills) {
                e1001.destroyed = true;
            }
        }
        this.oldSkills = ([] : Array<OldSkill>);
        if (this.skills != null) {
            for (e1 in this.skills) {
                e1.destroyed = true;
            }
        }
        this.skills = ([] : Array<tool.skill.Skill>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var newSkillList=this._infos.newSkill;var autoIndex=0;while(autoIndex<newSkillList.length){var attack=newSkillList[autoIndex++];
            if (attack.autoInit) {
                new tool.skill.MobSkill(attack.id, this);
            }
        }
        this.aggrTeleport = this.createOldSkill("aggrTeleport", null);
        var inf: Rows.MobSkillRow = this.getEliteSkillInfos("aggressiveTeleport");
        var sfxCharge: hxd.res.Sound = hxd.Res.load(inf.sfxCharge).toSound();
        var sfxRelease: hxd.res.Sound = hxd.Res.load(inf.sfxRelease).toSound();
        if (this.cd.fastCheck.exists(58720256) && !this.elite) {
            var tpcharge=pow.Taunt.TPCHARGE;this.aggrTeleport.setTimers(tpcharge,0.0,inf.lockAiAfter);
        } else {
            if (this._level.game.infection.chargeTeleportationValue.isActive && !this.elite) {
                var tpVal=this._level.game.infection.chargeTeleportationValue.value;            this.aggrTeleport.setTimers(tpVal, 0.0, inf.lockAiAfter);
            } else {
                this.aggrTeleport.setTimers(inf.charge, 0.0, inf.lockAiAfter);
            }
        }
        var var39: User;
        if (this._level == null) {
            var39 = null;
        } else {
            var39 = this._level.game.user;
        }
        if (var39.br_hasInfection() && this.isHitAddInfection) {
            this.setAffectS(115, 99999.0, cast 0, null);
        }
        this.aggrTeleport.dynOnCharging = (this_) -> {
            var var11: Bool;
            var var35: Float;
            var get2: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            var var51: Bool;
            if (this_ >= 0.4 && !this.cd._hasSetF(60817408, this.cd.baseFps, false)) {
                var var52: en.Mob = this;
                var o: tool.OnionSkin = tool.OnionSkin.fromEntity(var52, null, 16711680, cast 1, inf.charge * 0.8, false);
                var var62: Float = (this.btTarget.cx + 0.5) * 24.0;
                var var68: Int = (this.btTarget.cy + 1) * 24;
                o.x = var62;
                o.y = var68;
            }
            this._level.fx.chargeCaster(this, this_, 15286550);
            return;
        };
        this.aggrTeleport.dynOnChargeStart = () -> {
            var d: Float;
            ui.Console.ME.flags.exists("aggTel");
            var aggrTeleport2: OldSkill = this.aggrTeleport;
            if (aggrTeleport2.chargeF > 0.0) {
                d = aggrTeleport2.framesToSec(aggrTeleport2.chargeF);
            } else {
                d = 0.0;
            }
            this._level.lAudio.playEventAt(sfxCharge, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            this._level.fx.teleportArrival((this.btTarget.cx + 0.5) * 24.0, (this.btTarget.cy + 0.5) * 24.0, d, 15286550);
            this._level.fx.aggressiveTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.btTarget.cx + 0.5) * 24.0, (this.btTarget.cy + 0.5) * 24.0, 15286550, d * 0.7, d * 0.3);
            this.interruptRunningEliteSkills();
            return;
        };
        this.aggrTeleport.dynOnExecute = function(rtLiftedArg0: Float): Void {
            ui.Console.ME.flags.exists("aggTel");
            var btTargetCx: Int = this.btTarget.cx;
            var var40: Int;
            if (this.cx < btTargetCx) {
                var40 = 1;
            } else {
                var btTargetCx2: Int = this.btTarget.cx;
                if (btTargetCx2 < this.cx) {
                    var40 = -1;
                } else {
                    var40 = this.dir;
                }
            }
            var var48: Int = (var40 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var48) {
                this.onDirChange(var48);
            }
            @:bypassAccessor this.dir = var48;
            this.setPosCase(this.btTarget.cx, this.btTarget.cy, null, null);
            this._level.lAudio.playEventAt(sfxRelease, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(65011712, this.getAiLockS() * 0.8 * cd3.baseFps, false);
            var var33: LevelMap = (this._level == null ? null : this._level.map);
            var pf: Platform = var33.platformGrid[this.cx + this.cy * var33.wid];
            if (pf != null && pf.wid <= 7) {
                var aggrTeleport2: OldSkill = this.aggrTeleport;
                var secToFrames2: Float = aggrTeleport2.secToFrames(inf.coolDown * 0.5 * (0.9 + Math.random() * 0.20000000000000007));
                aggrTeleport2.coolDownF = secToFrames2;
                aggrTeleport2.onSetCooldown(secToFrames2);
            } else {
                var aggrTeleport3: OldSkill = this.aggrTeleport;
                var secToFrames3: Float = aggrTeleport3.secToFrames(inf.coolDown * (0.8 + Math.random() * 0.3999999999999999));
                aggrTeleport3.coolDownF = secToFrames3;
                aggrTeleport3.onSetCooldown(secToFrames3);
            }
            this.interruptRunningEliteSkills();
        };
        this.necroTeleport = this.createOldSkill("necromancedTeleport", null);
        var inf1: Rows.MobSkillRow = this.getEliteSkillInfos("necromancedTeleport");
        if (inf1 != null) {
            var sfxCharge1: hxd.res.Sound = hxd.Res.load(inf1.sfxCharge).toSound();
            var sfxRelease1: hxd.res.Sound = hxd.Res.load(inf1.sfxRelease).toSound();
            this.necroTeleport.setTimers(inf1.charge, 0.0, inf1.lockAiAfter);
            this.necroTeleport.dynOnCharging = (inf) -> {
                var var11: Bool;
                var var35: Float;
                var get2: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var var51: Bool;
                if(inf>=0.4 && !this.cd._hasSetF(60817408,this.cd.baseFps,false)){
                    var var52: en.Mob = this;
                    var o: tool.OnionSkin = tool.OnionSkin.fromEntity(var52, null, 10769627, cast 1, inf1.charge * 0.8, false);
                    var var62: Float = (this.btTarget.cx + 0.5) * 24.0;
                    var var68: Int = (this.btTarget.cy + 1) * 24;
                    o.x = var62;
                    o.y = var68;
                }
                this._level.fx.chargeCaster(this, inf, 8394473);
                return;
            };
            this.necroTeleport.dynOnChargeStart = () -> {
                var d: Float;
                ui.Console.ME.flags.exists("aggTel");
                var necroTeleport2: OldSkill = this.necroTeleport;
                if (necroTeleport2.chargeF > 0.0) {
                    d = necroTeleport2.framesToSec(necroTeleport2.chargeF);
                } else {
                    d = 0.0;
                }
                this._level.lAudio.playEventAt(sfxCharge1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                this._level.fx.teleportArrival((this.btTarget.cx + 0.5) * 24.0, (this.btTarget.cy + 0.5) * 24.0, d, 8394473);
                this._level.fx.aggressiveTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.btTarget.cx + 0.5) * 24.0, (this.btTarget.cy + 0.5) * 24.0, 8394473, d * 0.7, d * 0.3);
                this.interruptRunningEliteSkills();
                return;
            };
            this.necroTeleport.dynOnExecute = (inf) -> {
                var var40: Int;
                var cdInst: tool.Cooldown.ToolCdInst;
                var var33: LevelMap;
                ui.Console.ME.flags.exists("aggTel");
                var btTargetCx: Int = this.btTarget.cx;
                if (this.cx < btTargetCx) {
                    var40 = 1;
                } else {
                    var btTargetCx2: Int = this.btTarget.cx;
                    if (btTargetCx2 < this.cx) {
                        var40 = -1;
                    } else {
                        var40 = this.dir;
                    }
                }
                var var48: Int = (var40 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var48) {
                    this.onDirChange(var48);
                }
                @:bypassAccessor this.dir = var48;
                this.setPosCase(this.btTarget.cx, this.btTarget.cy, null, null);
                this._level.lAudio.playEventAt(sfxRelease1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                var cd2: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                cd2._setF(65011712, this.getAiLockS() * 0.8 * cd3.baseFps, false);
                if (this._level == null) {
                    var33 = null;
                } else {
                    var33 = this._level.map;
                }
                var pf: Platform = var33.platformGrid[this.cx + this.cy * var33.wid];
                if (pf != null && pf.wid <= 7) {
                    var necroTeleport2: OldSkill = this.necroTeleport;
                    var secToFrames2: Float = necroTeleport2.secToFrames(inf1.coolDown * 0.5 * (0.9 + Math.random() * 0.20000000000000007));
                    necroTeleport2.coolDownF = secToFrames2;
                    necroTeleport2.onSetCooldown(secToFrames2);
                } else {
                    var necroTeleport3: OldSkill = this.necroTeleport;
                    var secToFrames3: Float = necroTeleport3.secToFrames(inf1.coolDown * (0.8 + Math.random() * 0.3999999999999999));
                    necroTeleport3.coolDownF = secToFrames3;
                    necroTeleport3.onSetCooldown(secToFrames3);
                }
                this.interruptRunningEliteSkills();
                return;
            };
        }
        this.eTeleport = this.createOldSkill("eliteTeleport", this.onEliteTeleport);
        if (this._level.game.user.br_hasAggressiveMobs()) {
            this.eTeleport.setTimers(inf1.charge, 0.0, null);
        } else {
            this.eTeleport.setTimers(0.5, 0.4, null);
        }
        this.eTeleport.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 9711313); };
        this.eTeleport.dynOnChargeStart = function(): Void { var audioRecv = this._level.lAudio;var loader=hxd.Res.get_loader();audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_tp_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); };
        this.revive = this.createOldSkill("immortalRevive", this.onTemporaryDeathRevive);
        this.revive.ignoreUnconsciousness = true;
        this.revive.setTimers(1.2, 0.0, null);
        this.revive.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 14842117); };
        if (this.elite) {
            var rseed: Rand = new Rand(this.cx + this.cy * 1000);
            var skillList: RandList = new RandList(rseed.random, cast null);
            var var202: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("rotor");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "rotor";
                var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
                atk.addSurroundingCircle(inf.radius * 1.5);
                atk.canUse = function(): Bool {
                    if (!this.cd.fastCheck.exists(71303168)) {
                        return !this.cd.fastCheck.exists(73400320);
                    }
                    return false;
                };
                var ang: Float = 0.0;
                atk.dynOnChargeStart = () -> {
                    var var18: Float = Math.random() * 6.28;
                    ang = var18;
                    this._level.fx.linePreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, ang, inf.radius * 24.0, inf.charge, 16711680, null);
                    return;
                };
                atk.dynOnExecute = function(rtLiftedArg0: Float): Void {
                    var cd2: tool.Cooldown = this.cd;
                    cd2._setF(71303168, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                };
                this.eSpecialAtkUpdate = () -> {
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var var182: Float;
                    var var206: Float;
                    var var218: Float;
                    var propsDps: Dynamic;
                    var typeof2: Type.ValueType;
                    var var50: String;
                    var var271: Float;
                    var var297: Float;
                    var a: tool.atk.AttackData;
                    var e1Cd: tool.Cooldown;
                    var get2: tool.Cooldown.ToolCdInst;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    if (!this.cd.fastCheck.exists(71303168)) {
                        return;
                    }
                    var x: Float = (this.cx + this.xr) * 24.0 + Math.cos(ang) * cast(inf.props.triggerDistance, Float) * 24.0;
                    var y: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(ang) * cast(inf.props.triggerDistance, Float) * 24.0;
                    var tx: Float = (this.cx + this.xr) * 24.0 + Math.cos(ang) * inf.radius * 24.0;
                    var ty: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(ang) * inf.radius * 24.0;
                    this._level.fx.lightningWall(x, y, tx, ty, 0.0, 0.0, 16777088, 14689311, true, null);
                    this._level.fx.lightningBall(x, y, 0.75, 16744448, 14689311);
                    this._level.fx.lightningBall(tx, ty, 1.0, 16744448, 14689311);
                    if (this._team == null) {
                        e = null;
                    } else {
                        var var164: tool.Team = this._team;
                        e = var164.opponentsIterator.reset(var164);
                    }
                    while (e.hasNext()) {
                        e1 = e.next();
                        if (e1.life > 0 && !e1.destroyed) {
                            var var171: en.Mob = this;
                            if (!e1.canBeHitBy(var171) || e1.cd.fastCheck.exists(75497472)) { continue; } {
                                var182 = (e1.cx + e1.xr) * 24.0;
                                var var191: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var var198: Float = (x - tx) * (x - tx) + (y - ty) * (y - ty);
                                if (var198 == 0.0) {
                                    var206 = (var182 - x) * (var182 - x) + (var191 - y) * (var191 - y);
                                } else {
                                    var var214: Float = ((var182 - x) * (tx - x) + (var191 - y) * (ty - y)) / var198;
                                    var var216: Float = (var214 < 0.0 ? 0.0 : (var214 > 1.0 ? 1.0 : var214));
                                    var218 = x + var216 * (tx - x); var tmpY=y+var216*(ty-y);
                                    var206 = (var182 - var218) * (var182 - var218) + (var191 - tmpY) * (var191 - tmpY);
                                }
                                var var227: Float = Math.sqrt(var206);
                                var e1Radius: Float = e1.radius;
                                var propsRange: Float = cast(inf.props.range, Int);
                                if (e1Radius + propsRange >= var227) {
                                    propsDps = inf.props.dps;
                                    var var239: Float;
                                    var trR0_var2: libs.Rand = null;
                                    var trR0_var3: Bool = false;
                                    if (propsDps == null) {
                                        var239 = 0.0;
                                    } else {
                                        var trR0_typeof2: Type.ValueType = Type.typeof(propsDps);
                                        switch (trR0_typeof2) {
                                            case TInt, TFloat:
                                                var239 = cast(propsDps, Float);
                                            case TBool:
                                                var239 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                            case TClass(Array):
                                                var trR0_var15: Array<Float>;
                                                trR0_var15 = propsDps;
                                                if (trR0_var15.length == 1) {
                                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                                        var239 = trR0_var15[0];
                                                    } else {
                                                        var trR0_var41: Float = trR0_var15[0];
                                                        var trR0_var19: Float;
                                                        if (trR0_var2 == null) {
                                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                                        } else {
                                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                                            trR0_var2.seed = trR0_var51;
                                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                        }
                                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                                        var239 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                                    }
                                                } else {
                                                    if (trR0_var3) {
                                                        var239 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                                    } else {
                                                        if (trR0_var2 == null) {
                                                            var trR0_var94: Float = trR0_var15[0];
                                                            var trR0_var100: Float = trR0_var15[1];
                                                            var239 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                                        } else {
                                                            var trR0_var110: Float = trR0_var15[0];
                                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                                            trR0_var2.seed = trR0_var118;
                                                            var239 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                                        }
                                                    }
                                                }
                                            case TClass(String):
                                                var239 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                            default:
                                                var239 = 0.0;
                                        }
                                    }
                                    a = tool.atk.AttackUtils.createFromMob(this, var239 * cast(inf.props.tick, Float), null);
                                    a.addTags([6, 0]);
                                    tool.atk.AttackUtils.hit(a, e1);
                                    if (a.hitResult == HitResult.Block) {
                                        this.eSpecialAtkInterrupt();
                                    } else {
                                        e1.cd._setF(75497472,cast(inf.props.tick, Float)*e1.cd.baseFps,false);
                                    }
                                }
                            }
                        }
                    }
                    ang += cast(inf.props.speed, Float);
                    return;
                };
                this.eSpecialAtkInterrupt = function() {
                    var arg0Cd: tool.Cooldown = this.cd;
                    arg0Cd._unsetK(71303168);
                };
            };
            var var56: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "rotor" || Std.is(this, en.mob.AggressiveZombie) || Std.is(this, en.mob.Bomber) || Std.is(this, en.mob.Demon)) {
                var56 = 0;
            } else {
                var56 = 1;
            }
            skillList.add(var202, var56);
            var var240: Null<Int>;
            var var338: Int;
            var var210: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("aoeShock");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "aoeShock";
                var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
                atk.addSurroundingCircle(inf.radius * 1.75);
                atk.canUse = () -> !this.cd.fastCheck.exists(77594624);
                atk.dynOnCharging = function(rtLiftedArg0: Float): Void {
                    this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf.radius * 24.0, rtLiftedArg0, 16711680);
                };
                atk.dynOnExecute = function(rtLiftedArg0: Float): Void {
                    var cd2: tool.Cooldown = this.cd;
                    cd2._setF(77594624, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                };
                this.eSpecialAtkUpdate = () -> {
                    var var11: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var var100: Float;
                    var var108: Float;
                    var var125: Float;
                    var propsDps: Dynamic;
                    var typeof2: Type.ValueType;
                    var var46: String;
                    var var41: Array<Float>;
                    var var180: Float;
                    var var206: Float;
                    var var240: Float;
                    var a: tool.atk.AttackData;
                    var ang: Float;
                    var var338: Float;
                    var e1Cd: tool.Cooldown;
                    var get3: tool.Cooldown.ToolCdInst;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    if (!this.cd.fastCheck.exists(77594624)) {
                        return;
                    }
                    if (!this.cd._hasSetF(79691776, (0.06) * this.cd.baseFps, false)) {
                        this._level.fx.electricArea(this, inf.radius * 24.0, 16711680, 13074488);
                    }
                    if (this._team == null) {
                        e = null;
                    } else {
                        var var86: tool.Team = this._team;
                        e = var86.opponentsIterator.reset(var86);
                    }
                    while (e.hasNext()) {
                        e1 = e.next();
                        if (e1.life > 0 && !e1.destroyed) {
                            var var93: en.Mob = this;
                            if (!e1.canBeHitBy(var93) || e1.cd.fastCheck.exists(81788928)) { continue; } {
                                if (e1 == null) {
                                    var100 = 99999.0;
                                } else {
                                    var108 = (this.cx + this.xr) * 24.0;
                                    var var119: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                                    var125 = (e1.cx + e1.xr) * 24.0;
                                    var var133: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                    var100 = Math.sqrt((var108 - var125) * (var108 - var125) + (var119 - var133) * (var119 - var133));
                                }
                                if (inf.radius * 24.0 + e1.radius >= var100) {
                                    propsDps = inf.props.dps;
                                    var var150: Float;
                                    var trR1_var2: libs.Rand = null;
                                    var trR1_var3: Bool = false;
                                    if (propsDps == null) {
                                        var150 = 0.0;
                                    } else {
                                        var trR1_typeof2: Type.ValueType = Type.typeof(propsDps);
                                        switch (trR1_typeof2) {
                                            case TInt, TFloat:
                                                var150 = cast(propsDps, Float);
                                            case TBool:
                                                var150 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                            case TClass(Array):
                                                var trR1_var15: Array<Float>;
                                                trR1_var15 = propsDps;
                                                if (trR1_var15.length == 1) {
                                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                                        var150 = trR1_var15[0];
                                                    } else {
                                                        var trR1_var41: Float = trR1_var15[0];
                                                        var trR1_var19: Float;
                                                        if (trR1_var2 == null) {
                                                            trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                                        } else {
                                                            var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                            trR1_var2.seed = trR1_var51;
                                                            trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                        }
                                                        var trR1_var63: Float = trR1_var41 * trR1_var19;
                                                        var150 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                                    }
                                                } else {
                                                    if (trR1_var3) {
                                                        var150 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                                    } else {
                                                        if (trR1_var2 == null) {
                                                            var trR1_var94: Float = trR1_var15[0];
                                                            var trR1_var100: Float = trR1_var15[1];
                                                            var150 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                                        } else {
                                                            var trR1_var110: Float = trR1_var15[0];
                                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                            trR1_var2.seed = trR1_var118;
                                                            var150 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                                        }
                                                    }
                                                }
                                            case TClass(String):
                                                var150 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                            default:
                                                var150 = 0.0;
                                        }
                                    }
                                    a = tool.atk.AttackUtils.createFromMob(this, var150 * cast(inf.props.tick, Float), null);
                                    a.addTag(7);
                                    a.addTags([6, 0]);
                                    tool.atk.AttackUtils.hit(a, e1);
                                    if (a.isSuccess()) {
                                        ang = Math.atan2((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e1.cx + e1.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                                        var338 = Math.cos(ang) * cast(inf.props.bump, Float);
                                        var var344: Float = Math.sin(ang) * cast(inf.props.bump, Float);
                                        e1.bump(var338, var344, null);
                                    }
                                    e1Cd = e1.cd;
                                    var var356: Float = Math.ffloor(cast(inf.props.tick, Float) * e1.cd.baseFps * 1000.0) / 1000.0;
                                    get3 = e1Cd.fastCheck.get(81788928);
                                    if (get3 != null && var356 < get3.frames && false) {
                                        continue;
                                    }
                                    if (var356 <= 0.0 && get3 != null) {
                                        if (get3 != null) {
                                            e1Cd.cdList.remove(get3);
                                            get3.frames = 0.0;
                                            e1Cd.fastCheck.remove(get3.k);
                                        }
                                    } else {
                                        if (get3 != null) {
                                            get3.frames = var356;
                                        } else {
                                            cdInst2 = new tool.Cooldown.ToolCdInst(81788928, var356);
                                            e1Cd.fastCheck.set(81788928, cdInst2);
                                            e1Cd.cdList.push(cdInst2);
                                        }
                                    }
                                }
                            }
                        }
                    }
                    return;
                };
                this.eSpecialAtkInterrupt = function() {
                    var arg0Cd: tool.Cooldown = this.cd;
                    arg0Cd._unsetK(77594624);
                };
            };
            var var215: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "aoeShock") {
                var215 = 0;
            } else {
                var215 = 1;
            }
            skillList.add(var210, var215);
            var var250: Null<Int>;
            var var69: LevelMap;
            var cy6: Int;
            var eCx: Int;
            var var345: Float;
            var var218: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("groundShock");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "groundShock";
                var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
                atk.addFrontRect(cast(inf.props.distance, Float), 3.0, null, null, true);
                atk.canUse = function(): Bool {
                    var var5: LevelMap;
                    if (!this.cd.fastCheck.exists(83886080)) {
                        if (this._level == null) {
                            var5 = null;
                        } else {
                            var5 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    var arg0Cx: Int = this.cx;
                    var arg0Cy: Int = this.cy;
                    return !(var5.hasColl(arg0Cx, arg0Cy));
                };
                atk.dynOnChargeStart = function(): Void { this._level.fx.linePreviewBasic((this.cx + this.xr) * 24.0 - cast(inf.props.distance, Float) * 24.0, (this.cy + this.yr) * 24.0 - cast(inf.props.height, Float), 0.0, cast(inf.props.distance, Float) * 2.0 * 24.0, inf.charge, 11800078); };
                atk.dynOnExecute = function(rtLiftedArg0: Float): Void {
                    var cd2: tool.Cooldown = this.cd;
                    cd2._setF(83886080, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                };
                this.eSpecialAtkUpdate = () -> {
                    var var16: LevelMap;
                    var wid2: Int;
                    var var18: Bool;
                    var var137: LevelMap;
                    var wid3: Int;
                    var var160: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var e1Cx: Int;
                    var e1Cx2: Float;
                    var var41: Entity;
                    var is2: Bool;
                    var var46: Bool;
                    var var297: en.Mob;
                    var var299: LevelMap;
                    var e1Cx3: Int;
                    var var320: en.Mob;
                    var e1Cx4: Int;
                    var var323: Int;
                    var sightCheckCase2: Bool;
                    var var325: en.Mob;
                    var e1Cx5: Int;
                    var eCx: Int;
                    var e1Cy3: Int;
                    var var333: Bool;
                    var var335: en.Mob;
                    var var338: en.Mob;
                    var xr2: Float;
                    var var345: Int;
                    var var346: en.Mob;
                    var cy5: Float;
                    var var349: en.Mob;
                    var yr2: Float;
                    var var353: Float;
                    var var354: en.Mob;
                    var hei2: Float;
                    var var361: Int;
                    var e1Cx6: Int;
                    var e1Cx7: Float;
                    var e1Xr2: Float;
                    var var370: Int;
                    var e1Cy4: Int;
                    var e1Cy5: Float;
                    var e1Yr: Float;
                    var var375: Float;
                    var e1Hei: Float;
                    var var381: Int;
                    var var382: Int;
                    var var383: Int;
                    var var52: Int;
                    var var53: Int;
                    var var385: LevelMap;
                    var var404: Bool;
                    var var21: LevelMap;
                    var var423: Array<Int>;
                    var var424: Int;
                    var var426: Int;
                    var var428: Int;
                    var var59: Bool;
                    var var471: LevelMap;
                    var var473: Int;
                    var wid8: Int;
                    var var476: Int;
                    var var61: Bool;
                    var var62: SpotFlags;
                    var var483: Int;
                    var var489: LevelMap;
                    var wid9: Int;
                    var var511: Bool;
                    var wid10: Int;
                    var var530: Array<Int>;
                    var var531: Int;
                    var var533: Int;
                    var var535: Int;
                    var wid11: Int;
                    var var590: SpotFlags;
                    var var594: Int;
                    var var599: Bool;
                    var var602: Int;
                    var var603: Int;
                    var var605: Int;
                    var var608: Bool;
                    var var609: Int;
                    var var610: Int;
                    var var611: Int;
                    var var614: Int;
                    var var618: Int;
                    var var69: Int;
                    var cy6: Int;
                    var var619: Bool;
                    var var72: Int;
                    var var622: LevelMap;
                    var var641: Bool;
                    var wid12: Int;
                    var var655: LevelMap;
                    var var661: Array<Int>;
                    var var662: Int;
                    var var664: Int;
                    var var666: Int;
                    var var709: LevelMap;
                    var var711: Int;
                    var wid13: Int;
                    var var714: Int;
                    var var80: Bool;
                    var fastSpots4: Array<Dynamic>;
                    var var729: Int;
                    var var735: Int;
                    var var738: LevelMap;
                    var wid14: Int;
                    var var760: Bool;
                    var wid15: Int;
                    var var774: LevelMap;
                    var var780: Array<Int>;
                    var var781: Int;
                    var var783: Int;
                    var var785: Int;
                    var var831: LevelMap;
                    var var833: Int;
                    var wid16: Int;
                    var var836: Int;
                    var fastSpots5: Array<Dynamic>;
                    var var842: SpotFlags;
                    var var846: Int;
                    var var852: Int;
                    var var856: Int;
                    var var857: Int;
                    var var859: Int;
                    var var81: ((Int, Int) -> Bool);
                    var var865: Int;
                    var var866: Int;
                    var var868: Int;
                    var var870: Int;
                    var var871: Bool;
                    var var872: Int;
                    var var873: Int;
                    var var875: Int;
                    var var879: Int;
                    var var883: Int;
                    var var884: Int;
                    var var885: Int;
                    var var886: Bool;
                    var var889: Int;
                    var var891: Bool;
                    var var893: Int;
                    var var899: Int;
                    var var901: Bool;
                    var var903: Int;
                    var var908: Rows.MobSkillRow;
                    var props4: Rows.MobSkillRowProps;
                    var propsDps: Dynamic;
                    var typeof2: Type.ValueType;
                    var var89: Array<Float>;
                    var var1013: Float;
                    var var1040: Rows.MobSkillRow;
                    var props5: Rows.MobSkillRowProps;
                    var a: tool.atk.AttackData;
                    var var1062: Rows.MobSkillRow;
                    var props6: Rows.MobSkillRowProps;
                    var e1Cd: tool.Cooldown;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    var get3: Dynamic;
                    var cdList2: Array<Dynamic>;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    if (!this.cd.fastCheck.exists(83886080)) {
                        return;
                    }
                    var fcx: Int = this.cx;
                    while (true) {
                        var var102: en.Mob = this;
                        var var8: Int = fcx - var102.cx;
                        var var11T: Int = (var8 < 0 ? -var8 : var8);
                        var var11: Float = var11T;
                        var var14: Rows.MobSkillRow = inf;
                        var var122: Bool;
                        if (cast(var14.props.distance, Float) >= var11) {
                            var var104: en.Mob = this;
                            if (var104._level == null) {
                                var16 = null;
                            } else {
                                var16 = this._level.map;
                            }
                            var var108: Int = fcx - 1;
                            var var109: en.Mob = this;
                            var cy2: Int = var109.cy;
                            if (var108 >= 0 && var108 < var16.wid && cy2 >= 0 && cy2 < var16.hei) {
                                var18 = var16.collisions[var108 + cy2 * var16.wid] & 1 != 0;
                            } else {
                                var18 = true;
                            }
                            var122 = !var18;
                        } else {
                            var122 = false;
                        }
                        if (!var122) {
                            break;
                        }
                        fcx--;
                    }
                    var tcx: Int = this.cx;
                    while (true) {
                        var var125: en.Mob = this;
                        var var127: Int = tcx - var125.cx;
                        var var130T: Int = (var127 < 0 ? -var127 : var127);
                        var var130: Float = var130T;
                        var var131: Rows.MobSkillRow = inf;
                        if (cast(var131.props.distance, Float) >= var130) {
                            var var135: en.Mob = this;
                            if (var135._level == null) {
                                var137 = null;
                            } else {
                                var137 = this._level.map;
                            }
                            var var141: Int = tcx + 1;
                            var var142: en.Mob = this;
                            var cy3: Int = var142.cy;
                            var var159: Bool;
                            if (var141 >= 0 && var141 < var137.wid && cy3 >= 0 && cy3 < var137.hei) {
                                var159 = var137.collisions[var141 + cy3 * var137.wid] & 1 != 0;
                            } else {
                                var159 = true;
                            }
                            var160 = !var159;
                        } else {
                            var160 = false;
                        }
                        if (!var160) {
                            break;
                        }
                        tcx++;
                    }
                    if (!this.cd._hasSetF(85983232, (0.09) * this.cd.baseFps, false)) {
                        this._level.fx.lightningBolt((fcx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - cast(inf.props.height, Float), (tcx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - cast(inf.props.height, Float), 0.0, 16768548, 12141065, null, null, null);
                    }
                    var y: Float = (this.cy + this.yr) * 24.0 - cast(inf.props.height, Float);
                    if (this._team == null) {
                        e = null;
                    } else {
                        var var243: tool.Team = this._team;
                        e = var243.opponentsIterator.reset(var243);
                    }
                    while (e.hasNext()) {
                        var e1=e.next();if(e1.life<=0||e1.destroyed||!e1.canBeHitBy(this)||e1.cd.fastCheck.exists(88080384))continue;
                        var var334: Bool;
                        if ((e1.cx + e1.xr) * 24.0 >= (fcx + 0.5) * 24.0 && (e1.cx + e1.xr) * 24.0 <= (tcx + 0.5) * 24.0 && (e1.cy + e1.yr) * 24.0 - e1.hei + 5.0 <= y && (e1.cy + e1.yr) * 24.0 >= y) {
                            var tr0_rtFlag0:Bool = false;
                            var tr0_rtLimit0:Null<Int> = null;
                            var tr0_rtOwner0:Entity = this;
                            var tr0_var13: Bool;
                            if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                                var tr0_var9: level.LevelMap;
                                if (this._level == null) {
                                    tr0_var9 = null;
                                } else {
                                    tr0_var9 = this._level.map;
                                }
                                var tr0_eCx: Int = e1.cx;
                                var tr0_eCy: Int = e1.cy;
                                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                            } else {
                                tr0_var13 = false;
                            }
                            if (tr0_var13) {
                                var334 = this.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || this.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                            } else {
                                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                                var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                                if (tr0_rtLimit0 != null) {
                                    var tr0_var127: Int = tr0_var95;
                                    var tr0_var29: Int = tr0_var106;
                                    var tr0_var30: Int = tr0_var115;
                                    var tr0_var31: Int = tr0_var126;
                                    var tr0_var129: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var129 = null;
                                    } else {
                                        tr0_var129 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var37: Bool;
                                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var16: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var16 = null;
                                            } else {
                                                tr0_var16 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                        var tr0_rtIndex = tr0_var106 - 1;
                                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var37 = true;
                                                    }
                                                } else {
                                                    tr0_var37 = false;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = true;
                                    }
                                    var tr0_var40: Bool;
                                    if (!tr0_var37) {
                                        var tr0_var215: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var215 = null;
                                        } else {
                                            tr0_var215 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                            tr0_var40 = false;
                                        } else {
                                            var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                        }
                                    } else {
                                        tr0_var40 = true;
                                    }
                                    var tr0_var341: Bool;
                                    if (tr0_var40) {
                                        var tr0_var231: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var231 = null;
                                        } else {
                                            tr0_var231 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var44: Bool;
                                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var35: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var35 = null;
                                                } else {
                                                    tr0_var35 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                            var tr0_rtIndex = tr0_var126 - 1;
                                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var44 = true;
                                                        }
                                                    } else {
                                                        tr0_var44 = false;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = true;
                                        }
                                        var tr0_var45: Bool;
                                        if (!tr0_var44) {
                                            var tr0_var322: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var322 = null;
                                            } else {
                                                tr0_var322 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                                tr0_var45 = false;
                                            } else {
                                                var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                            }
                                        } else {
                                            tr0_var45 = true;
                                        }
                                        tr0_var341 = !tr0_var45;
                                    } else {
                                        tr0_var341 = true;
                                    }
                                    if (tr0_var341) {
                                        var334 = false;
                                    } else {
                                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                        if (tr0_var350) {
                                            tr0_var127 = tr0_var106;
                                            tr0_var29 = tr0_var95;
                                            tr0_var30 = tr0_var126;
                                            tr0_var31 = tr0_var115;
                                        }
                                        if (tr0_var30 < tr0_var127) {
                                            var tr0_var351: Int = tr0_var127;
                                            tr0_var127 = tr0_var30;
                                            tr0_var30 = tr0_var351;
                                            var tr0_var352: Int = tr0_var29;
                                            tr0_var29 = tr0_var31;
                                            tr0_var31 = tr0_var352;
                                        }
                                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                                        var tr0_var354: Int;
                                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                        var tr0_var356: Int = Math.floor(tr0_var356T);
                                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                        var tr0_var49: Int = tr0_var29;
                                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                        var tr0_var361: Bool = true;
                                        if (tr0_var350) {
                                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                                var tr0_var364: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var364 = null;
                                                } else {
                                                    tr0_var364 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var58: Bool;
                                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                    if (tr0_rtFlag0) {
                                                        var tr0_var397: level.LevelMap;
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var397 = null;
                                                        } else {
                                                            tr0_var397 = tr0_rtOwner0._level.map;
                                                        }
                                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                                } else {
                                                                    tr0_var58 = true;
                                                                }
                                                            } else {
                                                                tr0_var58 = false;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = true;
                                                }
                                                var tr0_var60: Bool;
                                                if (!tr0_var58) {
                                                    var tr0_var451: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var451 = null;
                                                    } else {
                                                        tr0_var451 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                        tr0_var60 = false;
                                                    } else {
                                                        var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                    }
                                                } else {
                                                    tr0_var60 = true;
                                                }
                                                if (!tr0_var60) {
                                                    tr0_var361 = false;
                                                    break;
                                                }
                                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                                tr0_var360 = tr0_var471;
                                                if (tr0_var471 < 0) {
                                                    tr0_var49 += tr0_var50;
                                                    tr0_var360 += tr0_var353;
                                                }
                                            }
                                        } else {
                                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                                var tr0_var480: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var480 = null;
                                                } else {
                                                    tr0_var480 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var571: Bool;
                                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                    if (tr0_rtFlag0) {
                                                        var tr0_var516: level.LevelMap;
                                                        if (tr0_rtOwner0._level == null) {
                                                            tr0_var516 = null;
                                                        } else {
                                                            tr0_var516 = tr0_rtOwner0._level.map;
                                                        }
                                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                                } else {
                                                                    tr0_var571 = true;
                                                                }
                                                            } else {
                                                                tr0_var571 = false;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = true;
                                                }
                                                var tr0_var581: Bool;
                                                if (!tr0_var571) {
                                                    var tr0_var573: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var573 = null;
                                                    } else {
                                                        tr0_var573 = tr0_rtOwner0._level.map;
                                                    }
                                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                        tr0_var581 = false;
                                                    } else {
                                                        var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                    }
                                                } else {
                                                    tr0_var581 = true;
                                                }
                                                if (!tr0_var581) {
                                                    tr0_var361 = false;
                                                    break;
                                                }
                                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                                tr0_var360 = tr0_var594;
                                                if (tr0_var594 < 0) {
                                                    tr0_var49 += tr0_var50;
                                                    tr0_var360 += tr0_var353;
                                                }
                                            }
                                        }
                                        var334 = tr0_var361;
                                    }
                                } else {
                                    var tr0_var598: Int = tr0_var95;
                                    var tr0_var599: Int = tr0_var106;
                                    var tr0_var600: Int = tr0_var115;
                                    var tr0_var601: Int = tr0_var126;
                                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                        var334 = false;
                                    } else {
                                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                        if (tr0_var611) {
                                            tr0_var598 = tr0_var106;
                                            tr0_var599 = tr0_var95;
                                            tr0_var600 = tr0_var126;
                                            tr0_var601 = tr0_var115;
                                        }
                                        if (tr0_var600 < tr0_var598) {
                                            var tr0_var612: Int = tr0_var598;
                                            tr0_var598 = tr0_var600;
                                            tr0_var600 = tr0_var612;
                                            var tr0_var613: Int = tr0_var599;
                                            tr0_var599 = tr0_var601;
                                            tr0_var601 = tr0_var613;
                                        }
                                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                                        var tr0_var615: Int;
                                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                        var tr0_var619: Int = Math.floor(tr0_var619T);
                                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                        var tr0_var624: Int = tr0_var599;
                                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                        var tr0_var626: Bool = true;
                                        if (tr0_var611) {
                                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                    tr0_var626 = false;
                                                    break;
                                                }
                                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                                tr0_var623 = tr0_var633;
                                                if (tr0_var633 < 0) {
                                                    tr0_var624 += tr0_var625;
                                                    tr0_var623 += tr0_var614;
                                                }
                                            }
                                        } else {
                                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                    tr0_var626 = false;
                                                    break;
                                                }
                                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                                tr0_var623 = tr0_var643;
                                                if (tr0_var643 < 0) {
                                                    tr0_var624 += tr0_var625;
                                                    tr0_var623 += tr0_var614;
                                                }
                                            }
                                        }
                                        var334 = tr0_var626;
                                    }
                                }
                            }
                        } else {
                            var334 = false;
                        }
                        if (var334) {
                            var908 = inf;
                            propsDps = var908.props.dps;
                            var var913: Float;
                            var trR2_var2: libs.Rand = null;
                            var trR2_var3: Bool = false;
                            if (propsDps == null) {
                                var913 = 0.0;
                            } else {
                                var trR2_typeof2: Type.ValueType = Type.typeof(propsDps);
                                switch (trR2_typeof2) {
                                    case TInt, TFloat:
                                        var913 = cast(propsDps, Float);
                                    case TBool:
                                        var913 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                    case TClass(Array):
                                        var trR2_var15: Array<Float>;
                                        trR2_var15 = propsDps;
                                        if (trR2_var15.length == 1) {
                                            if (trR2_var3 || Cdb.NO_RANDOM) {
                                                var913 = trR2_var15[0];
                                            } else {
                                                var trR2_var41: Float = trR2_var15[0];
                                                var trR2_var19: Float;
                                                if (trR2_var2 == null) {
                                                    trR2_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var trR2_var51: Float = (trR2_var2.seed * 16807.0) % 2147483647.0;
                                                    trR2_var2.seed = trR2_var51;
                                                    trR2_var19 = 0.9 + ((Std.int(trR2_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var trR2_var63: Float = trR2_var41 * trR2_var19;
                                                var913 = (Type.typeof(trR2_var15[0]) == Type.ValueType.TInt ? Std.int((trR2_var63 > 0.0 ? trR2_var63 + 0.5 : (trR2_var63 < 0.0 ? trR2_var63 - 0.5 : 0.0))) : trR2_var63);
                                            }
                                        } else {
                                            if (trR2_var3) {
                                                var913 = (trR2_var15[0] + trR2_var15[1]) * 0.5;
                                            } else {
                                                if (trR2_var2 == null) {
                                                    var trR2_var94: Float = trR2_var15[0];
                                                    var trR2_var100: Float = trR2_var15[1];
                                                    var913 = trR2_var94 + Math.random() * (trR2_var100 - trR2_var94);
                                                } else {
                                                    var trR2_var110: Float = trR2_var15[0];
                                                    var trR2_var118: Float = (trR2_var2.seed * 16807.0) % 2147483647.0;
                                                    trR2_var2.seed = trR2_var118;
                                                    var913 = trR2_var110 + ((Std.int(trR2_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR2_var15[1] - trR2_var110);
                                                }
                                            }
                                        }
                                    case TClass(String):
                                        var913 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                    default:
                                        var913 = 0.0;
                                }
                            }
                            var var1039: en.Mob = this;
                            var1040 = inf;
                            a = tool.atk.AttackUtils.createFromMob(var1039, var913 * cast(var1040.props.tick, Float), null);
                            a.addTags([6,0]);
                            tool.atk.AttackUtils.hit(a, e1);
                            if (a.hitResult == HitResult.Block) {
                                this.eSpecialAtkInterrupt();
                            } else {
                                e1.cd._setF(88080384,cast(inf.props.tick,Float)*e1.cd.baseFps,false);
                            }
                        }
                    }
                    return;
                };
                this.eSpecialAtkInterrupt = function() {
                    var arg0Cd: tool.Cooldown = this.cd;
                    arg0Cd._unsetK(83886080);
                };
            };
            var var223: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "groundShock") {
                var223 = 0;
            } else {
                var223 = 1;
            }
            skillList.add(var218, var223);
            var var226: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("firefly");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "fireFly";
                this.eSpecialAtkUpdate = () -> {
                    var var28: Bool;
                    var var13: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var var69: Float;
                    var get3: tool.Cooldown.ToolCdInst;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        var28 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        var28 = true;
                    }
                    if (var28) {
                        return;
                    }
                    if (!this.cd._hasSetF(90177536, (0.7) * this.cd.baseFps, false)) {
                        var e: en.inter.FireflyElite = en.inter.FireflyElite.getFromOwner(this);
                        if (e == null) {
                            e = new en.inter.FireflyElite(this._level, this.cx, this.cy, this, inf);
                            e.init();
                            e.bump(0.0, -0.6, null);
                            var eCd: tool.Cooldown = e.cd;
                            var69 = Math.ffloor(0.4 * e.cd.baseFps * 1000.0) / 1000.0;
                            get3 = eCd.fastCheck.get(92274688);
                            if (get3 != null && var69 < get3.frames && false) {} else {
                                if (var69 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        eCd.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        eCd.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var69;
                                    } else {
                                        cdInst2 = new tool.Cooldown.ToolCdInst(92274688, var69);
                                        eCd.fastCheck.set(92274688, cdInst2);
                                        eCd.cdList.push(cdInst2);
                                    }
                                }
                            }
                        }
                    }
                    return;
                };
            };
            var var231: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "firefly") {
                var231 = 0;
            } else {
                var231 = 1;
            }
            skillList.add(var226, var231);
            var var82: Bool;
            var var234: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("cage");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "cage";
                var w: Int = Std.int(cast(inf.props.x, Float));
                var h: Int = Std.int(cast(inf.props.y, Float));
                var cell10: Array<Int> = ([] : Array<Int>);
                var cell13: Array<Int> = ([] : Array<Int>);
                var cell14: Array<Int> = ([] : Array<Int>);
                var cell15: Array<Int> = ([] : Array<Int>);var var15=cell15;var var14=cell14;var var10=cell10;var var13=cell13;
                var rpUid = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
                var15[0] = 0;
                var14[0] = 0;
                var10[0] = 1;
                var13[0] = 1;
                this.eSpecialAtkUpdate = () -> {
                    var var89: Bool;
                    var cx2: Int;
                    var cy2: Int;
                    var var108: Int;
                    var var211: Bool;
                    var cd3: tool.Cooldown;
                    var get2: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var e1Cx: Int;
                    var e1Cy: Int;
                    var e1Cy: Int;
                    var var582: Int;
                    var var582: Array<Int>;
                    var var585: Int;
                    var var585: Int;
                    var var40: Bool;
                    var var42: Rows.MobSkillRow;
                    var a: tool.atk.AttackData;
                    var var636: Rows.MobSkillRow;
                    var props2: Rows.MobSkillRowProps;
                    var e1Cy2: Int;
                    var e1Cy2: Int;
                    var e1Cx2: Int;
                    var var683: Rows.MobSkillRow;
                    var props3: Rows.MobSkillRowProps;
                    var var689: Rows.MobSkillRow;
                    var props4: Rows.MobSkillRowProps;
                    var cd4: tool.Cooldown;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    var get3: Dynamic;
                    var cdList2: Array<Dynamic>;
                    var var710: Rows.MobSkillRow;
                    var cd2: tool.Cooldown;
                    var var719: SpotFlags;
                    var var719: Float;
                    var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    var get4: Dynamic;
                    var var723: Int;
                    var var723: tool.Cooldown.ToolCdInst;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var var46: LevelMap;
                    var cx3: Int;
                    var yr2: Float;
                    var cx4: Int;
                    var cx4: Int;
                    var cy3: Int;
                    var dy2: Float;
                    var var829: Bool;
                    var var829: Int;
                    var var839: Bool;
                    var var839: Array<Int>;
                    var var858: Int;
                    var var858: Array<Int>;
                    var var874: Int;
                    var var874: Int;
                    var var52: Bool;
                    var var928: LevelMap;
                    var cx5: Float;
                    var cx5: Int;
                    var cy4: Int;
                    var cy4: Int;
                    var var975: Int;
                    var var991: Int;
                    var var1000: Int;
                    var var1011: Int;
                    var var1012: Int;
                    var var1013: Int;
                    var var57: LevelMap;
                    var var57: Int;
                    var var58: Int;
                    var var1015: LevelMap;
                    var var1048: LevelMap;
                    var var1102: LevelMap;
                    var var1104: Int;
                    var var1107: Int;
                    var var65: Bool;
                    var var65: Bool;
                    var var66: SpotFlags;
                    var var1114: Int;
                    var var1120: LevelMap;
                    var var49: LevelMap;
                    var var68: Bool;
                    var var1211: LevelMap;
                    var var1213: Int;
                    var var1216: Int;
                    var var69: Bool;
                    var var1221: SpotFlags;
                    var var1225: Int;
                    var var1230: Bool;
                    var var1233: Int;
                    var var1234: Int;
                    var var1236: Int;
                    var var1238: Int;
                    var var1239: Bool;
                    var var1240: Int;
                    var var1241: Int;
                    var var1242: Int;
                    var var1243: Int;
                    var var1245: Int;
                    var var1249: Int;
                    var var74: Int;
                    var var1250: Bool;
                    var var76: Int;
                    var var1253: LevelMap;
                    var wid2: Int;
                    var var1272: Bool;
                    var wid3: Int;
                    var var1286: LevelMap;
                    var var1292: Array<Int>;
                    var var1293: Int;
                    var var1295: Int;
                    var var1297: Int;
                    var var82: Bool;
                    var var1340: LevelMap;
                    var var1342: Int;
                    var wid4: Int;
                    var wid4: Int;
                    var var1345: Int;
                    var var84: Bool;
                    var fastSpots2: Array<Dynamic>;
                    var fastSpots2: Array<Dynamic>;
                    var var1350: SpotFlags;
                    var var1354: Int;
                    var var1360: Int;
                    var var1366: Int;
                    var var1369: LevelMap;
                    var wid5: Int;
                    var wid5: Int;
                    var var1391: Bool;
                    var wid6: Int;
                    var wid6: Int;
                    var var1405: LevelMap;
                    var var1411: Array<Int>;
                    var var1412: Int;
                    var var1414: Int;
                    var var1416: Int;
                    var var1460: Bool;
                    var var1462: LevelMap;
                    var var1464: Int;
                    var wid7: Int;
                    var wid7: Int;
                    var var1467: Int;
                    var var1470: Bool;
                    var fastSpots3: Array<Dynamic>;
                    var fastSpots3: Array<Dynamic>;
                    var var1473: SpotFlags;
                    var var1477: Int;
                    var var1483: Int;
                    var var1487: Int;
                    var var1488: Int;
                    var var1489: Int;
                    var var1490: Int;
                    var var85: ((Int, Int) -> Bool);
                    var var1496: Int;
                    var var1497: Int;
                    var var1499: Int;
                    var var1501: Int;
                    var var1502: Bool;
                    var var1503: Int;
                    var var1504: Int;
                    var var1505: Int;
                    var var1506: Int;
                    var var1510: Int;
                    var var1514: Int;
                    var var1515: Int;
                    var var1516: Int;
                    var var1517: Bool;
                    var var1520: Int;
                    var var1522: Bool;
                    var var1524: Int;
                    var var1530: Int;
                    var var1532: Bool;
                    var var1534: Int;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    var cdInst3: tool.Cooldown.ToolCdInst;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        var89 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        var89 = true;
                    }
                    if(var89||this.cd.fastCheck.exists(94371840))return;
                    var var29: Float;
                    if (this.cd.fastCheck.exists(96468992)) {
                        if (!this.cd.fastCheck.exists(98566144)) {
                            var curX=this.cx;var curY=this.cy;
                            var var12: Null<Int> = -1;
                            if (var12 == null) {
                                var12 = 0;
                            }
                            if(curX>=var15[0]-cast(var12,Int)&&var15[0]+var10[0]-1+cast(var12,Int)>=curX&&curY>=var14[0]-cast(var12,Int)&&var14[0]+var13[0]-1+cast(var12,Int)>=curY){
                                var aTargetCx: Int = this.aTarget.cx;
                                var aTargetCy: Int = this.aTarget.cy;
                                var211=!(aTargetCx>=var15[0]&&var15[0]+var10[0]-1>=aTargetCx&&aTargetCy>=var14[0]&&var14[0]+var13[0]-1>=aTargetCy);}else var211=true;
                            if (var211) {
                                cd3 = this.cd;
                                cd3._unsetK(96468992);
                            } else {
                                this._level.fx.lightningWall((var15[0] + 0.5) * 24.0, (var14[0] + 0.5) * 24.0, (var15[0] + 0.5) * 24.0, (var14[0] + var13[0] - 1 + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                this._level.fx.lightningWall((var15[0] + var10[0] - 1 + 0.5) * 24.0, (var14[0] + 0.5) * 24.0, (var15[0] + var10[0] - 1 + 0.5) * 24.0, (var14[0] + var13[0] - 1 + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                this._level.fx.lightningWall((var15[0] + 0.5) * 24.0, (var14[0] + 0.5) * 24.0, (var15[0] + var10[0] - 1 + 0.5) * 24.0, (var14[0] + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                this._level.fx.lightningWall((var15[0] + 0.5) * 24.0, (var14[0] + var13[0] - 1 + 0.5) * 24.0, (var15[0] + var10[0] - 1 + 0.5) * 24.0, (var14[0] + var13[0] - 1 + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                if (this._team == null) {
                                    e = null;
                                } else {
                                    var var509: tool.Team = this._team;
                                    e = var509.opponentsIterator.reset(var509);
                                }
                                while (e.hasNext()) {
                                    var e1=e.next();var onEdge:Bool;if(e1.life>0&&!e1.destroyed&&e1.canBeHitBy(this)){var x0=e1.cx;var y0=e1.cy;onEdge=(x0>=var15[0]&&var15[0]+var10[0]-1>=x0&&(y0==var14[0]||y0==var14[0]+var13[0]-1))||(y0>=var14[0]&&var14[0]+var13[0]-1>=y0&&(x0==var15[0]||x0==var15[0]+var10[0]-1));}else onEdge=false;
                                    if(onEdge){var a=tool.atk.AttackUtils.createFromMob(this,inf.power,null);
                                        a.addTag(7);
                                        a.addTag(9);
                                        var var633: Array<Int> = [6, 0];
                                        a.addTags(var633);
                                        tool.atk.AttackUtils.hit(a, e1);
                                        if (a.isSuccess()) {
                                            e1.setAffectS(8,cast(inf.props.stunTime,Float));
                                            e1.cancelVelocities();
                                            var my=var14[0]+var13[0]*0.5;var yy=Std.int(my)-e1.cy;var midX=var15[0]+var10[0]*0.5;var a1=Math.atan2(yy,Std.int(midX)-e1.cx);e1.bump(Math.cos(a1)*cast(inf.props.bump,Float),Math.sin(a1)*cast(inf.props.bump,Float),null);
                                            if (Std.is(e1, en.Hero)) {
                                                this.cd._unsetK(96468992);this.cd._setF(94371840,inf.coolDown*this.cd.baseFps,false);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        var var820: Bool;
                        if(this._level!=null&&(this._level==null?null:this._level.map)!=null){var lm=(this._level==null?null:this._level.map);var xx=this.cx;var yy=this.cy+1;if(!(lm.hasColl(xx,yy)&&this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr)&&this.dy==0.0)){
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    var var797:LevelMap;                                    if (this._level == null) {
                                        var797 = null;
                                    } else {
                                        var797 = this._level.map;
                                    }
                                    var var801 = this.cx;
                                    var var803 = this.cy;
                                    var820 = var801 >= 0 && var801 < var797.wid && var803 >= 0 && var803 < var797.hei && var797.collisions[var801 + var803 * var797.wid] & 512 != 0;
                                } else {
                                    var820 = false;
                                }
                            } else {
                                var820 = true;
                            }
                        } else {
                            var820 = false;
                        }
                        if (var820) {
                            var829 = Std.int(this.cx - w * 0.5);
                            var var838: Int = Std.int(this.cy - h * 0.66);
                            var839 = var15;
                            var839[0] = var829;
                            var var845: Array<Int> = var14;
                            var845[0] = var838;
                            var var851: Array<Int> = var10;
                            var851[0] = w;
                            var858 = var13;
                            var858[0] = h;
                            var aTargetCx2: Int = this.aTarget.cx;
                            var aTargetCy2: Int = this.aTarget.cy;
                            var var964:Bool;if(aTargetCx2>=var15[0]&&var15[0]+var10[0]-1>=aTargetCx2&&aTargetCy2>=var14[0]&&var14[0]+var13[0]-1>=aTargetCy2){
                                var aTarget3: Entity = this.aTarget;
                                var tr1_rtFlag0:Bool = false;
                                var tr1_rtLimit0:Null<Int> = null;
                                var tr1_rtOwner0:Entity = this;
                                var tr1_var13: Bool;
                                if (Std.is(aTarget3, en.inter.Door) || Std.is(aTarget3, en.active.EtheralDoorSocle)) {
                                    var tr1_var9: level.LevelMap;
                                    if (this._level == null) {
                                        tr1_var9 = null;
                                    } else {
                                        tr1_var9 = this._level.map;
                                    }
                                    var tr1_eCx: Int = aTarget3.cx;
                                    var tr1_eCy: Int = aTarget3.cy;
                                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                                } else {
                                    tr1_var13 = false;
                                }
                                if (tr1_var13) {
                                    var964 = this.sightCheckCase(aTarget3.cx - 1, aTarget3.cy, (null : Null<Int>)) || this.sightCheckCase(aTarget3.cx + 1, aTarget3.cy, (null : Null<Int>));
                                } else {
                                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                    var tr1_var115: Int = Std.int((aTarget3.cx + aTarget3.xr) * 24.0 / 24.0);
                                    var tr1_var126: Int = Std.int(((aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5) / 24.0);
                                    if (tr1_rtLimit0 != null) {
                                        var tr1_var127: Int = tr1_var95;
                                        var tr1_var29: Int = tr1_var106;
                                        var tr1_var30: Int = tr1_var115;
                                        var tr1_var31: Int = tr1_var126;
                                        var tr1_var129: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var129 = null;
                                        } else {
                                            tr1_var129 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var37: Bool;
                                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                var tr1_var16: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var16 = null;
                                                } else {
                                                    tr1_var16 = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                                            var tr1_rtIndex = tr1_var106 - 1;
                                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var37 = true;
                                                        }
                                                    } else {
                                                        tr1_var37 = false;
                                                    }
                                                } else {
                                                    tr1_var37 = false;
                                                }
                                            } else {
                                                tr1_var37 = false;
                                            }
                                        } else {
                                            tr1_var37 = true;
                                        }
                                        var tr1_var40: Bool;
                                        if (!tr1_var37) {
                                            var tr1_var215: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var215 = null;
                                            } else {
                                                tr1_var215 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                                tr1_var40 = false;
                                            } else {
                                                var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                            }
                                        } else {
                                            tr1_var40 = true;
                                        }
                                        var tr1_var341: Bool;
                                        if (tr1_var40) {
                                            var tr1_var231: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var231 = null;
                                            } else {
                                                tr1_var231 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var44: Bool;
                                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                                if (tr1_rtFlag0) {
                                                    var tr1_var35: level.LevelMap;
                                                    if (tr1_rtOwner0._level == null) {
                                                        tr1_var35 = null;
                                                    } else {
                                                        tr1_var35 = tr1_rtOwner0._level.map;
                                                    }
                                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                                var tr1_rtIndex = tr1_var126 - 1;
                                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                                            } else {
                                                                tr1_var44 = true;
                                                            }
                                                        } else {
                                                            tr1_var44 = false;
                                                        }
                                                    } else {
                                                        tr1_var44 = false;
                                                    }
                                                } else {
                                                    tr1_var44 = false;
                                                }
                                            } else {
                                                tr1_var44 = true;
                                            }
                                            var tr1_var45: Bool;
                                            if (!tr1_var44) {
                                                var tr1_var322: level.LevelMap;
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var322 = null;
                                                } else {
                                                    tr1_var322 = tr1_rtOwner0._level.map;
                                                }
                                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                                    tr1_var45 = false;
                                                } else {
                                                    var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                                }
                                            } else {
                                                tr1_var45 = true;
                                            }
                                            tr1_var341 = !tr1_var45;
                                        } else {
                                            tr1_var341 = true;
                                        }
                                        if (tr1_var341) {
                                            var964 = false;
                                        } else {
                                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                                            if (tr1_var350) {
                                                tr1_var127 = tr1_var106;
                                                tr1_var29 = tr1_var95;
                                                tr1_var30 = tr1_var126;
                                                tr1_var31 = tr1_var115;
                                            }
                                            if (tr1_var30 < tr1_var127) {
                                                var tr1_var351: Int = tr1_var127;
                                                tr1_var127 = tr1_var30;
                                                tr1_var30 = tr1_var351;
                                                var tr1_var352: Int = tr1_var29;
                                                tr1_var29 = tr1_var31;
                                                tr1_var31 = tr1_var352;
                                            }
                                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                                            var tr1_var354: Int;
                                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                            var tr1_var356: Int = Math.floor(tr1_var356T);
                                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                            var tr1_var49: Int = tr1_var29;
                                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                            var tr1_var361: Bool = true;
                                            if (tr1_var350) {
                                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                                    var tr1_var364: level.LevelMap;
                                                    if (tr1_rtOwner0._level == null) {
                                                        tr1_var364 = null;
                                                    } else {
                                                        tr1_var364 = tr1_rtOwner0._level.map;
                                                    }
                                                    var tr1_var58: Bool;
                                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                                        if (tr1_rtFlag0) {
                                                            var tr1_var397: level.LevelMap;
                                                            if (tr1_rtOwner0._level == null) {
                                                                tr1_var397 = null;
                                                            } else {
                                                                tr1_var397 = tr1_rtOwner0._level.map;
                                                            }
                                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                                    } else {
                                                                        tr1_var58 = true;
                                                                    }
                                                                } else {
                                                                    tr1_var58 = false;
                                                                }
                                                            } else {
                                                                tr1_var58 = false;
                                                            }
                                                        } else {
                                                            tr1_var58 = false;
                                                        }
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                    var tr1_var60: Bool;
                                                    if (!tr1_var58) {
                                                        var tr1_var451: level.LevelMap;
                                                        if (tr1_rtOwner0._level == null) {
                                                            tr1_var451 = null;
                                                        } else {
                                                            tr1_var451 = tr1_rtOwner0._level.map;
                                                        }
                                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                                            tr1_var60 = false;
                                                        } else {
                                                            var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                                        }
                                                    } else {
                                                        tr1_var60 = true;
                                                    }
                                                    if (!tr1_var60) {
                                                        tr1_var361 = false;
                                                        break;
                                                    }
                                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                                    tr1_var360 = tr1_var471;
                                                    if (tr1_var471 < 0) {
                                                        tr1_var49 += tr1_var50;
                                                        tr1_var360 += tr1_var353;
                                                    }
                                                }
                                            } else {
                                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                                    var tr1_var480: level.LevelMap;
                                                    if (tr1_rtOwner0._level == null) {
                                                        tr1_var480 = null;
                                                    } else {
                                                        tr1_var480 = tr1_rtOwner0._level.map;
                                                    }
                                                    var tr1_var571: Bool;
                                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                                        if (tr1_rtFlag0) {
                                                            var tr1_var516: level.LevelMap;
                                                            if (tr1_rtOwner0._level == null) {
                                                                tr1_var516 = null;
                                                            } else {
                                                                tr1_var516 = tr1_rtOwner0._level.map;
                                                            }
                                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                                    } else {
                                                                        tr1_var571 = true;
                                                                    }
                                                                } else {
                                                                    tr1_var571 = false;
                                                                }
                                                            } else {
                                                                tr1_var571 = false;
                                                            }
                                                        } else {
                                                            tr1_var571 = false;
                                                        }
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                    var tr1_var581: Bool;
                                                    if (!tr1_var571) {
                                                        var tr1_var573: level.LevelMap;
                                                        if (tr1_rtOwner0._level == null) {
                                                            tr1_var573 = null;
                                                        } else {
                                                            tr1_var573 = tr1_rtOwner0._level.map;
                                                        }
                                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                                            tr1_var581 = false;
                                                        } else {
                                                            var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                                        }
                                                    } else {
                                                        tr1_var581 = true;
                                                    }
                                                    if (!tr1_var581) {
                                                        tr1_var361 = false;
                                                        break;
                                                    }
                                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                                    tr1_var360 = tr1_var594;
                                                    if (tr1_var594 < 0) {
                                                        tr1_var49 += tr1_var50;
                                                        tr1_var360 += tr1_var353;
                                                    }
                                                }
                                            }
                                            var964 = tr1_var361;
                                        }
                                    } else {
                                        var tr1_var598: Int = tr1_var95;
                                        var tr1_var599: Int = tr1_var106;
                                        var tr1_var600: Int = tr1_var115;
                                        var tr1_var601: Int = tr1_var126;
                                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                            var964 = false;
                                        } else {
                                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                                            if (tr1_var611) {
                                                tr1_var598 = tr1_var106;
                                                tr1_var599 = tr1_var95;
                                                tr1_var600 = tr1_var126;
                                                tr1_var601 = tr1_var115;
                                            }
                                            if (tr1_var600 < tr1_var598) {
                                                var tr1_var612: Int = tr1_var598;
                                                tr1_var598 = tr1_var600;
                                                tr1_var600 = tr1_var612;
                                                var tr1_var613: Int = tr1_var599;
                                                tr1_var599 = tr1_var601;
                                                tr1_var601 = tr1_var613;
                                            }
                                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                                            var tr1_var615: Int;
                                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                                            var tr1_var619: Int = Math.floor(tr1_var619T);
                                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                                            var tr1_var624: Int = tr1_var599;
                                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                            var tr1_var626: Bool = true;
                                            if (tr1_var611) {
                                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                                        tr1_var626 = false;
                                                        break;
                                                    }
                                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                                    tr1_var623 = tr1_var633;
                                                    if (tr1_var633 < 0) {
                                                        tr1_var624 += tr1_var625;
                                                        tr1_var623 += tr1_var614;
                                                    }
                                                }
                                            } else {
                                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                                        tr1_var626 = false;
                                                        break;
                                                    }
                                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                                    tr1_var623 = tr1_var643;
                                                    if (tr1_var643 < 0) {
                                                        tr1_var624 += tr1_var625;
                                                        tr1_var623 += tr1_var614;
                                                    }
                                                }
                                            }
                                            var964 = tr1_var626;
                                        }
                                    }
                                }
                            } else {
                                var964 = false;
                            }
                            if (var964) {
                                this.cd._setF(98566144, (inf.charge) * this.cd.baseFps, false);
                                this.cd._setF(96468992, cast(inf.props.duration, Float)*this.cd.baseFps, false);
                                this._level.fx.linePreviewBasic((var15[0] + 0.5) * 24.0, (var14[0] + 0.5) * 24.0, 0.0, (cast(inf.props.x, Float) - 1.0) * 24.0, inf.charge, 16711680);
                                this._level.fx.linePreviewBasic((var15[0] + 0.5) * 24.0, (var14[0] + var13[0] - 1 + 0.5) * 24.0, 0.0, (cast(inf.props.x, Float) - 1.0) * 24.0, inf.charge, 16711680);
                                this._level.fx.linePreviewBasic((var15[0] + 0.5) * 24.0, (var14[0] + 0.5) * 24.0, 1.57, (cast(inf.props.y, Float) - 1.0) * 24.0, inf.charge, 16711680);
                                this._level.fx.linePreviewBasic((var15[0] + var10[0] - 1 + 0.5) * 24.0, (var14[0] + 0.5) * 24.0, 1.57, (cast(inf.props.y, Float) - 1.0) * 24.0, inf.charge, 16711680);
                            }
                        }
                    }
                    return;
                };
                this.eSpecialAtkInterrupt = () -> {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var cd2: tool.Cooldown = this.cd;
                    cd2._unsetK(96468992);
                    this.cd._setF(94371840, (inf.coolDown) * this.cd.baseFps, false);
                    return;
                };
            };
            if (this.eliteSkillId != null && this.eliteSkillId != "cage" || Std.is(this, en.mob.CrossbowMan)) {
                var240 = 0;
            } else {
                var240 = 1;
            }
            skillList.add(var234, var240);
            var var243: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("clone");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "clone";
                this.eSpecialAtkUpdate = () -> {
                    var var44: Bool;
                    var var13: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var var108: Int;
                    var var127: Float;
                    var var130: Int;
                    var pf: Platform;
                    var var164: Float;
                    var var168: Float;
                    var var171: Int;
                    var var180: Float;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        var44 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        return;
                    }
                    if (!this.cd._hasSetF(100663296, (99999.0) * this.cd.baseFps, false)) {
                        var var78: Bool;
                        var var78: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                        var e: en.Mob = en.Mob.create(this.type, this._level, this.cx, this.cy, Std.int(var78));
                        e.setElite(true);
                        var current: Float = this.life * cast(inf.props.life, Float);
                        var max: Int = Math.round(this.maxLife * cast(inf.props.life, Float));
                        this.initLife(current, max);
                        e.initLife(current, max);
                        var var102: Float = -cast(inf.props.bump, Float);
                        var life2: Int = this.life;
                        if (life2 > 0 && !this.destroyed) {
                            var108 = (var102 > 0.0 ? 1 : -1);
                            var var118: Float = 0.5 + (this.dx + this.bdx + (var102 < 0.0 ? -var102 : var102)) * 5.0;
                            var var121: Float;
                            if (this.get_pf() == null) {
                                var121 = 0.0;
                            } else {
                                var127 = this.cx + this.xr;
                                if (var108 == -1) {
                                    var130 = this.get_pf().left;
                                } else {
                                    pf = this.get_pf();
                                    var130 = pf.left + pf.wid - 1 + 1;
                                }
                                var var138: Float = var127 - var130;
                                var121 = (var138 < 0.0 ? -var138 : var138);
                            }
                            if (var118 < var121) {
                                this.bump(var102, -0.1, true);
                            }
                        }
                        var propsBump: Float = cast(inf.props.bump, Float);
                        if (e.life > 0 && !e.destroyed) {
                            var var151: Int = (propsBump > 0.0 ? 1 : -1);
                            var var161: Float = 0.5 + (e.dx + e.bdx + (propsBump < 0.0 ? -propsBump : propsBump)) * 5.0;
                            if (e.get_pf() == null) {
                                var164 = 0.0;
                            } else {
                                var168 = e.cx + e.xr;
                                if (var151 == -1) {
                                    var171 = e.get_pf().left;
                                } else {
                                    var pf2: Platform = e.get_pf();
                                    var171 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var edgeDelta = var168 - var171;
                                var164 = (edgeDelta < 0.0 ? -edgeDelta : edgeDelta);
                            }
                            if (var161 < var164) {
                                e.bump(propsBump, -0.1, true);
                            }
                        }
                        e.disableRepellingForS(0.5, true);
                        e.cd._setF(104857600, (99999.0) * e.cd.baseFps, false);
                        e.eliteWakeUp(this.aTarget);
                        this.setAffectS(8, cast(inf.props.stunTime, Float));
                        e.setAffectS(8,cast(inf.props.stunTime,Float));
                    }
                    return;
                };
            };
            if (this.eliteSkillId != null && this.eliteSkillId != "clone" || Std.is(this, en.mob.Hammer) || Std.is(this, en.mob.Golem)) {
                var250 = 0;
            } else {
                var250 = 1;
            }
            skillList.add(var243, var250);
            var var253: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("invisibility");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "invisibility";
                this.eSpecialAtkUpdate = function() {
                    var var11: Bool;
                    if (this.aTarget != null) {
                        var arg0ATarget: Entity = this.aTarget;
                        var11 = !(arg0ATarget.life > 0 && !arg0ATarget.destroyed);
                    } else {
                        var11 = true;
                    }
                    if (var11) {
                        return;
                    }
                    this.setAffectS(48, 1.0);
                    this.setAffectResist(49, 1.0);
                };
            };
            var var259: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "invisibility" || Std.is(this, en.mob.Rampager)) {
                var259 = 0;
            } else {
                var259 = 1;
            }
            skillList.add(var253, var259);
            var var262: (Void -> Void) = function() {
                var cdInst: tool.Cooldown.ToolCdInst;
                this.cd._setF(111149056, (99999.0) * this.cd.baseFps, false);
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("shieldPylon");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "shieldPylon";
                this.eSpecialAtkUpdate = function(): Void {
                    var var55: Bool;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        var55 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        var55 = true;
                    }
                    if(var55||this.life<=0||this.destroyed)return;
                    var var13=this.cd._hasSetF(113246208,0.15*this.cd.baseFps,false);
                    var var30: Bool;
                    if(!var13&&!this.cd.fastCheck.exists(115343360)){if(this._level!=null&&(this._level==null?null:this._level.map)!=null){
                            var var93: LevelMap = (this._level == null ? null : this._level.map);
                            var cx2: Int = this.cx;
                            var var100: Int = this.cy + 1;
                            if(!(var93.hasColl(cx2,var100)&&this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr)&&this.dy==0.0)){
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    var var137:LevelMap;                                                if (this._level == null) {
                                        var137 = null;
                                    } else {
                                        var137 = this._level.map;
                                    }
                                    var var141 = this.cx;
                                    var var143 = this.cy;
                                    var30 = var141 >= 0 && var141 < var137.wid && var143 >= 0 && var143 < var137.hei && var137.collisions[var141 + var143 * var137.wid] & 512 != 0;
                                } else {
                                    var30 = false;
                                }
                            } else {
                                var30 = true;
                            }
                        }else var30=false;
                    } else {
                        var30 = false;
                    }
                    if (var30 && this.get_pf() != null) {
                        var count: Int = en.inter.ShieldPylon.countFor(this);
                        while(count++<cast(inf.props.count,Int)){
                            var pf: Platform = this.get_pf();
                            var var168: Array<Int> = ([] : Array<Int>);
                            var intIterator: IntIterator = new IntIterator(pf.left, pf.left+pf.wid-1+1);
                            var var38: { function hasNext(): Bool; function next(): Int; };
                            var38 = intIterator;
                            while (var38.hasNext()) {
                                var choice=var38.next(); var168.push(choice);
                            }
                            var dh:tool.DecisionHelper<Dynamic>=new tool.DecisionHelper(cast var168);
                            for (var182 in 0...dh.elementsCount) {
                                var var202: Bool;
                                if (!dh.all[var182].out) {
                                    var var197: Float = this.cx - (cast(dh.all[var182].item, Int) : Int);
                                    var202 = !((var197 < 0.0 ? -var197 : var197) <= cast(inf.props.distance, Float));
                                } else {
                                    var202 = false;
                                }
                                if (var202) {
                                    dh.all[var182].out = true;
                                }
                            }
                            for (var211 in 0...dh.elementsCount) {
                                if (!dh.all[var211].out) {
                                    var var228: Float = this.cx - (cast(dh.all[var211].item, Int) : Int);
                                    var var231: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var211];
                                    var231.score += (var228 < 0.0 ? -var228 : var228) * 0.5;
                                }
                            }
                            for (var241 in 0...dh.elementsCount) {
                                if (!dh.all[var241].out) {
                                    var var259: Float = this.aTarget.cx - (cast(dh.all[var241].item, Int) : Int);
                                    var var262: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var241];
                                    var262.score += (var259 < 0.0 ? -var259 : var259);
                                }
                            }
                            for(e in (cast pr.Level.inlineL41(this._level.entitiesByClass,55878):Array<en.inter.ShieldPylon>)){
                                if (e.life > 0 && !e.destroyed) {
                                    for (var285 in 0...dh.elementsCount) {
                                        if (!dh.all[var285].out) {
                                            var var299: Float = e.cx - (cast(dh.all[var285].item, Int) : Int);
                                            var var302: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[var285];
                                            var302.score += (var299 < 0.0 ? -var299 : var299) * 1.5;
                                        }
                                    }
                                }
                            }
                            var typedDh:tool.DecisionHelper<Null<Int>>=cast dh;var x:Null<Int>=typedDh.getBest();
                            if (x != null) {
                                var e = new en.inter.ShieldPylon(this._level, cast(x, Int), this.cy, this);
                                e.init();
                                e.initLife(cast(inf.props.life, Float), null);
                                e.onPyloneDestroyed = function() {
                                    var cd2: tool.Cooldown;
                                    var cd3: tool.Cooldown;
                                    var aTarget2: Float;
                                    if(this.life<=0||this.destroyed)return;
                                    if (en.inter.ShieldPylon.countFor(this) == 0) {
                                        this.cd._setF(115343360, inf.coolDown * this.cd.baseFps, false);
                                    } else {
                                        this.cd._setF(115343360, 99999.0 * this.cd.baseFps, false);
                                    }
                                    return;
                                };
                            }
                        }
                    }
                    return;
                };
            };
            var var277: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "shieldPylon" || Std.is(this, en.mob.Shield) || Std.is(this, en.mob.Rampager) || Std.is(this, en.mob.Stomper) || Std.is(this, en.mob.Bomber) || Std.is(this, en.mob.Demon) || Std.is(this, en.mob.Golem)) {
                var277 = 0;
            } else {
                var277 = 1;
            }
            skillList.add(var262, var277);
            var var280: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("horizontalWall");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "horizontalWall";
                var x: Float = 0.0;
                var y: Float = 0.0;
                this.eSpecialAtkUpdate = () -> {
                    var var8: Float;
                    var var64: Bool;
                    var var64: Float;
                    var var73: Int;
                    var var73: Float;
                    var var89: Float;
                    var var16: Bool;
                    var var21: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    var cdInst3: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var propsDps: Dynamic;
                    var var580: LevelMap;
                    var var580: Float;
                    var typeof2: Type.ValueType;
                    var var56: String;
                    var var607: Int;
                    var var607: Float;
                    var var612: Int;
                    var var612: Float;
                    var a: tool.atk.AttackData;
                    var propsBump: Float;
                    var e1Cd: tool.Cooldown;
                    var get5: tool.Cooldown.ToolCdInst;
                    var get5: tool.Cooldown.ToolCdInst;
                    if (!this.cd.fastCheck.exists(117440512) && this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        if (aTarget2 == null) {
                            var8 = 99999.0;
                        } else {
                            if (aTarget2 == null) {
                                var64 = 99999.0;
                            } else {
                                var halfCell = 0.020833333333333332;var73 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                                var89 = this.cy + this.yr - halfCell * this.hei - (aTarget2.cy + aTarget2.yr - halfCell * aTarget2.hei);
                                var64 = var73 * var73 + var89 * var89;
                            }
                            var8 = Math.sqrt(var64);
                        }
                        var16 = var8 <= cast(inf.props.range, Int);
                    } else {
                        var16 = false;
                    }
                    if (var16) {
                        var var101: Float = this.cx - this.aTarget.cx;
                        var21 = (var101 < 0.0 ? -var101 : var101) <= cast(inf.props.range, Int) * 0.6;
                    } else {
                        var21 = false;
                    }
                    if (var21) {
                        this.cd._setF(119537664, (inf.charge + cast(inf.props.duration, Float))*this.cd.baseFps, false);
                        this.cd._setF(121634816, (inf.charge) * this.cd.baseFps, false);
                        this.cd._setF(117440512, (inf.charge + cast(inf.props.duration, Float) + inf.coolDown)*this.cd.baseFps, false);
                        x = (this.cx + this.xr) * 24.0 - cast(inf.props.range, Int) * 0.5 * 24.0;
                        y = (this.cy + this.yr) * 24.0 + cast(inf.props.y, Float) * 24.0;
                        this._level.fx.linePreviewBasic(x, y, 0.0, (cast(inf.props.range, Int) : Int) * 24, inf.charge, 16711680);
                    }
                    if (this.cd.fastCheck.exists(119537664) && !this.cd.fastCheck.exists(121634816)) {
                        y -= cast(inf.props.speed,Float);
                        this._level.fx.lightningWall(x, y, x + (cast(inf.props.range, Int) : Int) * 24, y, 0.0, 0.0, 16754176, 12061708, true, null);
                        if (this._team == null) {
                            e = null;
                        } else {
                            var var351: tool.Team = this._team;
                            e = var351.opponentsIterator.reset(var351);
                        }
                        while (e.hasNext()) {
                            e1 = e.next();
                            var var43: Bool;
                            if(e1.life>0&&!e1.destroyed&&e1.canBeHitBy(this)&&!e1.cd.fastCheck.exists(123731968)){
                                var var369: Float = (e1.cx + e1.xr) * 24.0;
                                var var379: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var var394: Float = x + (cast(inf.props.range, Int) : Int) * 24;
                                var var443: Float = (x - var394) * (x - var394) + (y - y) * (y - y);
                                var var479: Float;
                                if (var443 == 0.0) {
                                    var479 = (var369 - x) * (var369 - x) + (var379 - y) * (var379 - y);
                                } else {
                                    var var522: Float = ((var369 - x) * (var394 - x) + (var379 - y) * (y - y)) / var443;
                                    var var524: Float = (var522 < 0.0 ? 0.0 : (var522 > 1.0 ? 1.0 : var522));
                                    var var540: Float = x + var524 * (var394 - x);
                                    var var563: Float = y + var524 * (y - y);
                                    var479 = (var369 - var540) * (var369 - var540) + (var379 - var563) * (var379 - var563);
                                }
                                var43 = Math.sqrt(var479) <= e1.hei * 0.4;
                            } else {
                                var43 = false;
                            }
                            if (var43) {
                                propsDps = inf.props.dps;
                                var trR3_var2: libs.Rand = null;
                                var trR3_var3: Bool = false;
                                if (propsDps == null) {
                                    var580 = 0.0;
                                } else {
                                    var trR3_typeof2: Type.ValueType = Type.typeof(propsDps);
                                    switch (trR3_typeof2) {
                                        case TInt, TFloat:
                                            var580 = cast(propsDps, Float);
                                        case TBool:
                                            var580 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                        case TClass(Array):
                                            var trR3_var15: Array<Float>;
                                            trR3_var15 = propsDps;
                                            if (trR3_var15.length == 1) {
                                                if (trR3_var3 || Cdb.NO_RANDOM) {
                                                    var580 = trR3_var15[0];
                                                } else {
                                                    var trR3_var41: Float = trR3_var15[0];
                                                    var trR3_var19: Float;
                                                    if (trR3_var2 == null) {
                                                        trR3_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                                    } else {
                                                        var trR3_var51: Float = (trR3_var2.seed * 16807.0) % 2147483647.0;
                                                        trR3_var2.seed = trR3_var51;
                                                        trR3_var19 = 0.9 + ((Std.int(trR3_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                    }
                                                    var trR3_var63: Float = trR3_var41 * trR3_var19;
                                                    var580 = (Type.typeof(trR3_var15[0]) == Type.ValueType.TInt ? Std.int((trR3_var63 > 0.0 ? trR3_var63 + 0.5 : (trR3_var63 < 0.0 ? trR3_var63 - 0.5 : 0.0))) : trR3_var63);
                                                }
                                            } else {
                                                if (trR3_var3) {
                                                    var580 = (trR3_var15[0] + trR3_var15[1]) * 0.5;
                                                } else {
                                                    if (trR3_var2 == null) {
                                                        var trR3_var94: Float = trR3_var15[0];
                                                        var trR3_var100: Float = trR3_var15[1];
                                                        var580 = trR3_var94 + Math.random() * (trR3_var100 - trR3_var94);
                                                    } else {
                                                        var trR3_var110: Float = trR3_var15[0];
                                                        var trR3_var118: Float = (trR3_var2.seed * 16807.0) % 2147483647.0;
                                                        trR3_var2.seed = trR3_var118;
                                                        var580 = trR3_var110 + ((Std.int(trR3_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR3_var15[1] - trR3_var110);
                                                    }
                                                }
                                            }
                                        case TClass(String):
                                            var580 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                        default:
                                            var580 = 0.0;
                                    }
                                }
                                a = tool.atk.AttackUtils.createFromMob(this, var580 * cast(inf.props.tick, Float), null);
                                a.addTag(7);
                                a.addTags([6, 0]);
                                tool.atk.AttackUtils.hit(a, e1);
                                if (a.isSuccess()) {
                                    if (e1.affects[11].length <= 0) {
                                        e1.bump(0.0,-cast(inf.props.bump,Float),null);
                                    }
                                }
                                e1.cd._setF(123731968,cast(inf.props.tick,Float)*e1.cd.baseFps,false);
                            }
                        }
                    }
                    return;
                };
                this.eSpecialAtkInterrupt = function() {
                    var arg0Cd: tool.Cooldown = this.cd;
                    arg0Cd._unsetK(119537664);
                };
            };
            var var285: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "horizontalWall") {
                var285 = 0;
            } else {
                var285 = 1;
            }
            skillList.add(var280, var285);
            if (!this.cd.fastCheck.exists(102760448) && skillList.drawList.length > 0) {
                var eliteNearby: Bool = false;
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    if (e != this && e.life > 0 && !e.destroyed && e.elite) {
                        var var310: Int;
                        if (this._level == null) {
                            var310 = -1;
                        } else {
                            if (this._level == null) {
                                var69 = null;
                            } else {
                                var69 = this._level.map;
                            }
                            var cx6: Int = this.cx;
                            cy6 = this.cy;
                            var var319: Int;
                            if (cx6 >= 0 && cx6 < var69.wid && cy6 >= 0 && cy6 < var69.hei) {
                                var319 = var69.cellToRoom[cx6 + cy6 * var69.wid];
                            } else {
                                var319 = -1;
                            }
                            var310 = var319;
                        }
                        var var324: Int;
                        if (e._level == null) {
                            var324 = -1;
                        } else {
                            var var326: LevelMap;
                            if (e._level == null) {
                                var326 = null;
                            } else {
                                var326 = e._level.map;
                            }
                            eCx = e.cx;
                            var eCy: Int = e.cy;
                            if (eCx >= 0 && eCx < var326.wid && eCy >= 0 && eCy < var326.hei) {
                                var338 = var326.cellToRoom[eCx + eCy * var326.wid];
                            } else {
                                var338 = -1;
                            }
                            var324 = var338;
                        }
                        if (var310 != var324) {
                            var var343: Float;
                            if (e == null) {
                                var343 = 99999.0;
                            } else {
                                if (e == null) {
                                    var345 = 99999.0;
                                } else {
                                    var halfCell = 0.020833333333333332;var var352: Float = this.cx + this.xr - (e.cx + e.xr);
                                    var var365: Float = this.cy + this.yr - halfCell * this.hei - (e.cy + e.yr - halfCell * e.hei);
                                    var345 = var352 * var352 + var365 * var365;
                                }
                                var343 = Math.sqrt(var345);
                            }
                            var82 = var343 <= 12.0;
                        } else {
                            var82 = true;
                        }
                    } else {
                        var82 = false;
                    }
                    if (var82) {
                        eliteNearby = true;
                        break;
                    }
                }
                if (!eliteNearby) {
                    skillList.draw(null)();
                }
            }
        }
    }

    public function queueAttack(a: tool.skill.OldMobSkill, requiresTargetInArea: Bool, data: Null<Int>): Void {
        this.queuedOldSkill = { a: a, reqTargetInArea: requiresTargetInArea, data: data };
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(327155712, this.cd.baseFps, false);

    }

    public function resetQueuedOldSkill(): Void {
        if (this.queuedOldSkill == null) {
            return;
        }
        this.queuedOldSkill = null;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(327155712);
    }

    public function shortCautiousJump(jDir: Int, dCase: Float, spd: Null<Float> = 1.0): Void {
        this.get_mvWalk().hJump(jDir * dCase, (dCase >= 2.0 ? 0.6 : 0.25), 1.5 * cast(spd, Float), false);
    }

    public function createOldMobSkill(inf: Rows.MobSkillRow): tool.skill.OldMobSkill {
        var atk: tool.skill.OldMobSkill = new tool.skill.OldMobSkill(inf.id, this);
        atk.useMobSkillInfos(inf, this.getSkillSpeedMul());
        atk.initWithInfo(inf);
        this.oldSkills.push(atk);
        return atk;
    }

    public function createOldSkill(id: String, cb: ((Float) -> Void)): OldSkill {
        var s: OldSkill = new OldSkill(id, this, cb);
        this.oldSkills.push(s);
        return s;
    }

    public function hasOldSkill(id: String): Bool {
        for (s in this.oldSkills) {
            if (s.id == id) {
                return true;
            }
        }
        return false;
    }

    public function getOldSkill(id: String): OldSkill {
        for (s in this.oldSkills) {
            if (s.id == id) {
                return s;
            }
        }
        throw "Unknown tool.skill.OldSkill " + id;
    }

    public function getSkill(id: String): tool.skill.Skill {
        for (s in this.skills) {
            if (s.id == id) {
                return s;
            }
        }
        throw "Unknown tool.skill.Skill " + id;
    }

    public function getChargingOldSkill(): OldSkill {
        if (this.oldSkills == null) {
            return null;
        }
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                return s;
            }
        }
        return null;
    }

    public function getChargingNewSkill(): tool.skill.Skill {
        if (this.skills == null) {
            return null;
        }
        for (s in this.skills) {
            if (s.chargeF > 0.0) {
                return s;
            }
        }
        return null;
    }

    public function isChargingSkill(id: String): Bool {
        if (!this.isChargingOldSkill(id)) {
            return this.isChargingNewSkill(id);
        }
        return true;
    }

    public function isChargingOldSkill(id: String): Bool {
        var s: OldSkill = this.getChargingOldSkill();
        return s != null && s.id == id;
    }

    public function isChargingNewSkill(id: String): Bool {
        var s: tool.skill.Skill = this.getChargingNewSkill();
        return s != null && s.id == id;
    }

    public function hasSkillCharging(): Bool {
        if (!this.hasOldSkillCharging()) {
            return this.hasNewSkillCharging();
        }
        return true;
    }

    public function hasOldSkillCharging(): Bool {
        if (this.oldSkills == null) {
            return false;
        }
        for (a in this.oldSkills) {
            if (a.chargeF > 0.0 && !a.canMoveDuringCharge) {
                return true;
            }
        }
        return false;
    }

    public function hasNewSkillCharging(): Bool {
        if (this.skills == null) {
            return false;
        }
        for (a in this.skills) {
            if (a.chargeF > 0.0 && !a.canMoveDuringCharge) {
                return true;
            }
        }
        return false;
    }

    public function addThreat(source: Entity, v: Float, max: Float = 999.0): Void {
        if (this.life > 0 && !this.destroyed && !(v < 0.0) && source != null) {
            if (source.affects[76].length > 0) {
                return;
            }
            if (!this.move.canGoto(source.cx, source.cy)) {
                v *= 0.4;
            }
            if (this.nemesisTarget != source && (!source._targetable || !super.isOpponent(source) || !source.canBeHit())) {
                return;
            }
            var o: en.Mob.MobThreat = null;
            for (e in (cast this.threatList : Array<en.Mob.MobThreat>)) {
                if (e.e == source) {
                    o = e;
                    break;
                }
            }
            if (o == null) {
                var list: Array<en.Mob.MobThreat> = cast this.threatList;
                o = new en.Mob.MobThreat(source, 0.0, 0.0);
                list.push(o);
            }
            if (o.score < max) {
                o.score = Math.min(o.score + v, max);
                try {
                    var cd2: tool.Cooldown = this.cd;
                    var key: Int = 106954752 | (source.__uid & 2097151);
                    var cdFps: tool.Cooldown = this.cd;
                    cd2._setF(key, this.threatDecreaseDelayLastIncrement * (!this.move.canGoto(source.cx, source.cy) ? 0.3 : 1.0) * cdFps.baseFps, false);
                } catch (err:Dynamic) {
                    hl.Api.rethrow('addThreat fatal error: cd=${Std.string(this.cd == null)} source=${Std.string(source == null)} destroyed=${Std.string(this.destroyed)} source.id=' + (source == null ? null : (source.__uid : Null<Int>)) + " v=" + v + " max=" + max);
                }
                if (o.max < o.score) {
                    o.max = o.score;
                }
            }
        }
    }

    public function setNemesisTarget(e: Entity): Void {
        if (e != null && e.life > 0 && !e.destroyed) {
            this.nemesisTarget = e;
            this.addThreat(e, 100.0);
            this.setAttackTarget(e);
            return;
        }
    }

    public function clearNemesisTarget(): Void {
        var tmpTarget: Entity = this.nemesisTarget;
        this.nemesisTarget = null;
        this.removeAllThreatFor(tmpTarget);
        this.setAttackTarget(null);
    }

    public function reduceThreat(source: Entity, loss: Float): Void {
        if (!source._targetable || !super.isOpponent(source) || this.nemesisTarget == source) {
            return;
        }
        loss = (loss < 0.0 ? -loss : loss);
        for (e in this.threatList) {
            if (e.e == source) {
                e.score -= loss;
                if (e.score <= 0.0) {
                    this.removeAllThreatFor(source);
                }
                break;
            }
        }
    }

    public function removeAllThreatFor(source: Entity): Void {
        if (source == this.nemesisTarget) {
            return;
        }
        for (e in this.threatList) {
            if (e.e == source) {
                if (this.aTarget == source) {
                    this.setAttackTarget(null);
                }
                this.threatList.remove(e);
                return;
            }
        }
    }

    public function onAttackTargetChange(old: Entity): Void {
        if (old != null) {
            old.onLoseAggro(this);
        }
        if (this.aTarget != null) {
            this.aTarget.onAggro(this);
            var col: Int = (Std.is(this.aTarget, en.Hero) ? 16711680 : 16776960);
            if (old == null) {
                this.lookAtDelayed(this.aTarget);
                this.lockAiS(0.25);
            }
            var var130: Bool;
            if (this.elite && !this.cd._hasSetF(104857600, 99999.0 * this.cd.baseFps, false)) {
                var gameCd: Cooldown;
                gameCd = this._level.game.cd;
                var var88: Float;
                var88 = 3.0 * this._level.game.cd.baseFps;
                var var92: Bool;
                if (gameCd.fastCheck.exists(16777216)) {
                    var92 = true;
                } else {
                    gameCd._setCd(16777216, var88, false, null);
                    var92 = false;
                }
                var130 = !var92;
            } else {
                var130 = false;
            }
            if (var130) {
                var gameLog: LogManager;
                gameLog = this._level.game.log;
                var langT: GetText;
                langT = Lang.t;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                gameLog.elite(langT.get(this._infos.name, null));
                if (this._level.game.infection != null) {
                    this._level.game.infection.startGracePeriodFrom(this);
                }
            }
            if (this.elite) {
                var var43: Room;
                if (this._level == null) {
                    var43 = null;
                } else {
                    var var44: LevelMap;
                    if (this._level == null) {
                        var44 = null;
                    } else {
                        var44 = this._level.map;
                    }
                    var43 = var44.getRoomAt(this.cx, this.cy);
                }
                if (var43 != null) {
                    var var152: Room;
                    if (this._level == null) {
                        var152 = null;
                    } else {
                        var var154: LevelMap;
                        if (this._level == null) {
                            var154 = null;
                        } else {
                            var154 = this._level.map;
                        }
                        var152 = var154.getRoomAt(this.cx, this.cy);
                    }
                    var hasMarkerAt2: Bool;
                    hasMarkerAt2 = var152.hasMarkerAt("ForcedMob", this.cx, this.cy);
                    if (hasMarkerAt2) {
                        for (e in this._team.asMobs) {
                            var var203: Bool;
                            if (e != this && e.elite) {
                                var var169: Int;
                                if (e._level == null) {
                                    var169 = -1;
                                } else {
                                    var var171: LevelMap;
                                    if (e._level == null) {
                                        var171 = null;
                                    } else {
                                        var171 = e._level.map;
                                    }
                                    var eCx: Int;
                                    eCx = e.cx;
                                    var eCy: Int;
                                    eCy = e.cy;
                                    var var179: Int;
                                    if (eCx >= 0 && eCx < var171.wid && eCy >= 0 && eCy < var171.hei) {
                                        var179 = var171.cellToRoom[eCx + eCy * var171.wid];
                                    } else {
                                        var179 = -1;
                                    }
                                    var169 = var179;
                                }
                                var var185: Int;
                                if (this._level == null) {
                                    var185 = -1;
                                } else {
                                    var var187: LevelMap;
                                    if (this._level == null) {
                                        var187 = null;
                                    } else {
                                        var187 = this._level.map;
                                    }
                                    var cx2: Int;
                                    cx2 = this.cx;
                                    var cy2: Int;
                                    cy2 = this.cy;
                                    var var199: Int;
                                    if (cx2 >= 0 && cx2 < var187.wid && cy2 >= 0 && cy2 < var187.hei) {
                                        var199 = var187.cellToRoom[cx2 + cy2 * var187.wid];
                                    } else {
                                        var199 = -1;
                                    }
                                    var185 = var199;
                                }
                                var203 = var169 == var185;
                            } else {
                                var203 = false;
                            }
                            if (var203) {
                                var var205: Room;
                                if (this._level == null) {
                                    var205 = null;
                                } else {
                                    var var207: LevelMap;
                                    if (this._level == null) {
                                        var207 = null;
                                    } else {
                                        var207 = this._level.map;
                                    }
                                    var205 = var207.getRoomAt(this.cx, this.cy);
                                }
                                if (var205.hasMarkerAt("ForcedMob", e.cx, e.cy)) {
                                    e.eliteWakeUp(this.aTarget);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function setAttackTarget(target: Entity): Void {
        var old: Entity = this.aTarget;
        this.aTarget = target;
        if (old != this.aTarget) {
            this.onAttackTargetChange(old);
        }
    }

    public function shouldDecideAttackAngle(atk: tool.skill.OldMobSkill): Bool {
        if (this.aTarget != null) {
            var var21: Float = (atk.chargeF > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
            if (this.lockAttackAngleDelay >= var21) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var24: Int;
                var24 = 1713373184 | (atk.index & 2097151);
                var cdBaseFps: Float;
                cdBaseFps = this.cd.baseFps;
                var var13: Bool;
                if (cd2.fastCheck.exists(var24)) {
                    var13 = true;
                } else {
                    cd2._setF(var24, cdBaseFps, false);
                    var13 = false;
                }
                return !var13;
            }
        }
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.oldSkills != null) {
            for (e in this.oldSkills) {
                e.destroyed = true;
            }
        }
        if (this.particleEmitters != null) {
            for (pe in this.particleEmitters) {
                pe.dispose();
            }
        }
    }

    public function tpHeroBackToTraining(): Void {
        this._level.game.hero.fullHeal();
        var heroCd2: tool.Cooldown = this._level.game.hero.cd;
        heroCd2._setF(771751936, 99999.0 * this._level.game.hero.cd.baseFps, false);
        var cm: cine.LevelTransition = cine.LevelTransition.goto((cast Data.level.byId.get("TrainingDojo") : Rows.LevelRow2).id);
        var tpHero: (Void -> Void) = function() {
        this._level.game.hero.setPosCase(123, 52, null, null);
        this._level.game.hero._level.viewport.track(this._level.game.hero, true);
        var heroCd: tool.Cooldown = this._level.game.hero.cd;
        heroCd._unsetK(771751936);
    };
        cm.onDisposeCb = tpHero;
        Audio.ME.playMusic(tool.MusicManager.get("prisonstart_loop", null), null);
        Audio.ME.overrideMusicVolume(1.0, 1.0);
    }

    public function addToLoot(k: LootType, isFlawlessLoot: Bool = false): Void {
        if (isFlawlessLoot) {
            this.flawlessLoots.push(k);
        }
        this.loots.push(k);
        var var14: Bool;
        if (this.hasImportantLoot()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var14 = this._infos.genTags & (cast 1 : Int) << 2 == 0;
        } else {
            var14 = false;
        }
        if (var14) {
            this.customStatuses.remove("affectStar");
            this.refreshIcons();
            this.customStatuses.push("affectStar");
            this.refreshIcons();
        }
    }

    public function removeFromLoot(k: LootType): Void {
        if (!this.hasLoot(k)) {
            return;
        }
        var lootsLength: Int = this.loots.length;
        for (lootIdx in 0...lootsLength) {
            if (Type.enumEq(this.loots[lootIdx], k)) {
                this.loots.remove(this.loots[lootIdx]);
                break;
            }
        }
        if (!this.hasImportantLoot()) {
            this.customStatuses.remove("affectStar");
            this.refreshIcons();
        }
    }

    public function addMoneyToLoot(v: Int, isGold: Bool): Void {
        var var3: Int = (isGold ? 25 : 6);
        var stacks: Int = (v < var3 ? v : var3);
        var var15: Float = v / stacks;
        var stack: Int = Const.getIdealMobTier(Std.int((var15 > 0.0 ? var15 + 0.5 : (var15 < 0.0 ? var15 - 0.5 : 0.0))));
        while (v > 0) {
            if (v >= stack) {
                var var13: LootType = (isGold ? LootType.MoneyGold(stack) : LootType.MoneyGem(stack));
                this.addToLoot(var13);
                v -= stack;
            } else {
                var var20: LootType = (isGold ? LootType.MoneyGold(v) : LootType.MoneyGem(v));
                this.addToLoot(var20);
                v = 0;
            }
        }
    }

    public function removeFlawlessLoots(): Void {
        if (this.flawlessLoots.length == 0) {
            return;
        }
        for (loot in this.flawlessLoots) {
            this.removeFromLoot(loot);
        }
        this.flawlessLoots = ([] : Array<LootType>);
    }

    public override function minimapTracking(): Void {
        if (this.cd._hasSetF(346030080, this.cd.baseFps, false)) {
            return;
        }
        super.minimapTracking();
        if (Std.is(this, en.mob.BootlegBase)) {
            if (this.affects[79].length <= 0) {
                return;
            }
        }
        if (this.hasImportantLoot()) {
            HUD.ME.minimap.track(this, null, "affectStar", null, null, null, null, null);
        } else {
            var var91: Bool;
            if (this._level.game != null && this._level.game.hero != null && this._level.game.hero.isExplorersInstinctActive() && this._team != this._level.game.hero._team) {
                var map2: LevelMap;
                map2 = this._level.map;
                var var78: Int;
                var78 = this.cx + this.cy * map2.wid;
                var var36: Bool;
                if (var78 >= map2.fastSpots.length) {
                    var36 = false;
                } else {
                    var var37: SpotFlags;
                    var37 = map2.fastSpots[var78];
                    var spotK: Int = 24;
                    if (var37 != null && (spotK > 31 ? var37.high : var37.low) & 1 << spotK != 0) { var36 = true; } else { var36 = false; }
                }
                var91 = !var36;
            } else {
                var91 = false;
            }
            if (var91) {
                this._level.game.hud.minimap.track(this, null, "skull", null, null, null, null, null);
            }
        }
    }

    public function hasImportantLoot(): Bool {
        for (k in this.loots) {
            switch ((k : LootType)) {
                case InvItem(i):
                    if (i.hasTag("TierUpgrade")) {
                        return true;
                    }
                    if (i.hasAffix("Legendary")) {
                        return true;
                    }
                default:
            }
        }
        return false;
    }

    public function dropLoot(): Void {
        this.customStatuses.remove("affectStar");
        this.refreshIcons();
        var var24: Bool;
        if (this._level.game != null && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var24 = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            var24 = false;
        }
        if (var24) {
            if (this._level.game.hero.affects[39].length > 0 && !this.isTrashMob()) {
                var var13: LootType;
                var13 = LootType.GenericCellBonus;
                this.addToLoot(var13);
            }
        }
        if (this.affects[40].length > 0 && !this.isTrashMob()) {
            var var44: LootType = LootType.LeechDrop;
            this.addToLoot(var44);
        }
        if (this._level.game.hero.inventory.hasAspect()) {
            this.removeFlawlessLoots();
        }
        this._level.dropMobLoots(this.lastStablePt.cx, this.lastStablePt.cy, cast this.loots, this.lootDropDelay);
    }

    public function hasLoot(k: LootType): Bool {
        for (e in this.loots) {
            if (Type.enumEq(e, k)) {
                return true;
            }
        }
        return false;
    }

    public function hasTag(t: String): Bool {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var tags: Array<{ var tag: String; }> = cast this._infos.mobTags;
        var i: Int = 0;
        while (i < tags.length) {
            if (tags[i++].tag == t) {
                return true;
            }
        }
        return false;
    }

    public override function isUnconscious(): Bool {
        if (!super.isUnconscious() && (this.cd == null || !this.cd.fastCheck.exists(46137344)) && !this.hidden) {
            return this.affects[33].length > 0;
        } else {
            return true;
        }
    }

    public override function moveBlocked(): Bool {
        if (!super.moveBlocked() && (this.cd == null || !this.cd.fastCheck.exists(46137344))) {
            return this.affects[33].length > 0;
        } else {
            return true;
        }
    }

    public function onTemporaryDeath(): Void {
        for (list in super.getAllAffects().copy()) {
            if (list.length > 0) {
                var a: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                a = super.getShortestAffect(null, cast list);
                if (a.t < 59940.0) {
                    super.removeAllAffects(a.a);
                }
            }
        }
        super.removeAllAffects(8);
        this.loots = ([] : Array<LootType>);
        this.interruptSkills();
        en.loot.Ammo.dropFromEntity(this, null, null);
        this.life = 1;
        this.setAffectS(27, 99999.0);
        this.setAffectS(25, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(46137344, 99999.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        cd3._setF(339738624, cast(this._infos.props.immortalityDuration, Float) * (1 + this.revivals) * cd4.baseFps, false);
        this.spr.get_anim().stopWithStateAnims();
        super.disableRepellingForS(99999.0, true);
        if (this.lastAtkData != null) {
            var dirSourceToTarget2: Int = this.lastAtkData.dirSourceToTarget();
            var var119: Float = Math.random() * 0.2;
            this.bdx = dirSourceToTarget2 * (0.3 + var119);
            this.bdy = -(0.2 + Math.random() * 0.09999999999999998);
        }
    }

    public function onTemporaryDeathRevive(r: Float): Void {
        this.revivals++;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(46137344);
        super.enableRepelling();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var56: Float;
        if (this._infos.props.immortalityLifeMul == null) {
            this.initLife(this.maxLife, null);
        } else {
            if (this.revivals == 1) {
                var maxLife2: Int = this.maxLife;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var var50: Float = maxLife2 * cast(this._infos.props.immortalityLifeMul, Float);
                if (var50 > 0.0) {
                    var var53: Int = Std.int(var50 + 0.5);
                    var var57: Int = (var53 < var50 ? var53 + 1 : var53);
                    var56 = var57;
                } else {
                    if (var50 < 0.0) {
                        var var59: Int = Std.int(var50 - 0.5);
                        var var61: Int = (var59 < var50 ? var59 + 1 : var59);
                        var56 = var61;
                    } else {
                        var56 = 0.0;
                    }
                }
            } else {
                var56 = this.maxLife;
            }
            this.initLife(var56, null);
        }
        this._level.fx.revive(this, 14842117);
        super.removeAllAffects(27);
        super.removeAllAffects(25);
        super.removeAllAffects(5);
    }

    public function isTrashMob(): Bool {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return this._infos.props.isTrashMob == true;
    }

    public function markAsSuicided(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(668991488, 99999.0 * this.cd.baseFps, false);
    }

    public override function onDie(): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var103: LibGroup;
        var lib2: SpriteLib;
        var var1132: LibGroup;
        var var106: FrameData;
        var inf2Props: Rows.ItemRowProps;
        var inf2Props2: Rows.ItemRowProps;
        var item: tool.InventItem;
        var inf1Props: Rows.AffixRowProps;
        var inf1Props2: Rows.AffixRowProps;
        var inf11: Rows.AffixRow;
        var inf11Props: Rows.AffixRowProps;
        var inf11Props2: Rows.AffixRowProps;
        var passedDoT: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>;
        var var153: ((Dynamic, Dynamic) -> Int);
        var t: Float;
        var inf12: Rows.AffixRow;
        var inf12Props: Rows.AffixRowProps;
        var inf12Props2: Rows.AffixRowProps;
        var inf12Props3: Rows.AffixRowProps;
        var aInfProps: Rows.AffixRowProps;
        var inf14Props: Rows.AffixRowProps;
        var inf14Props2: Rows.AffixRowProps;
        var inf14Props3: Rows.AffixRowProps;
        var var10: Float;
        var var11: Float;
        if (!this.disableDeathSplatter && !this.disableSplatter) {
            if (this.lastAtkData != null && this.lastAtkData.hitResult == HitResult.Critical) {
                Splatter.directionalThin(this._level,(this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,this.lastAtkData.dirSourceToTarget()==1?0.0:3.14,100.0+Math.random()*50.0);
            }
            Splatter.explosion(this);
        }
        var i: Int;
        if (this._level.game.hero.inventory.hasItem("P_U28_PerkGoldSpeed")) {
            var var202: Bool = this._level.game.hero.hasAnySpeedBuff();
            if (var202) {
                var inf: Rows.ItemRow2 = Data.item.byId.get("P_U28_PerkGoldSpeed");
                var var25: Array<LootType> = ([] : Array<LootType>);
                for (var30 in this.loots) {
                    switch ((var30 : LootType)) {
                        case MoneyGold(_):
                            var202 = true;
                        case MoneyGem(_):
                            var202 = true;
                        case GenericCell, GenericCellBonus, LeechDrop:
                            var202 = false;
                        case Blueprint(_):
                            var202 = false;
                        case InvItem(_):
                            var202 = false;
                        case Ammo(_, _):
                            var202 = false;
                        case HealDrop(_):
                            var202 = false;
                        case MoneyGoldCombo(_):
                            var202 = false;
                        case MoneyGemCombo(_):
                            var202 = false;
                        case Heart(_):
                            var202 = false;
                    }
                    if (var202) {
                        var25.push(var30);
                    }
                }
                var goldInLoot: Array<LootType> = var25;
                for (g2 in goldInLoot) {
                    for(index in 0...cast(inf.props.count,Int)-1){
                        var v: Int;
                        switch (g2) {
                            case MoneyGold(enumParam2533):
                                v = enumParam2533;
                                var var31: LootType = LootType.MoneyGoldCombo(enumParam2533);
                                this.addToLoot(var31);
                            case MoneyGem(enumParam2534):
                                v = enumParam2534;
                                var var235: LootType = LootType.MoneyGemCombo(enumParam2534);
                                this.addToLoot(var235);
                            default:
                        }
                    }
                }
            }
        }
        if (!this._level.game.isTraining()) {
            var userUserStats: UserStats = this._level.game.user.userStats;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            userUserStats.mobKilled(this._infos.id, this.elite);
            this.dropLoot();
        }
        if (!this.onDieDone && this.cd.fastCheck.exists(190840832)) {
            var var254: pr.Level = this._level;
            var254.set_mobsLeftCount(var254.get_mobsLeftCount() - 1);
        }
        if (this._level.game.infection != null && this.cd.fastCheck.exists(109051904)) {
            this._level.game.infection.cancelGracePeriodFrom(this);
        }
        if (this._team == this._level.teamMob && (pr.Level.inlineL41(this._level.entitiesByClass, 63942) : Array<en.pet.SpeedRunner>).length > 0) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 63942) : Array<en.pet.SpeedRunner>)) {
                e.onMobDeath();
            }
        }
        var var298: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero2: en.Hero = this._level.game.hero;
            var298 = gameHero2.life > 0 && !gameHero2.destroyed;
        } else {
            var298 = false;
        }
        if (var298 && this._level.game.hero.inventory.hasItem("P_DeathShield") && this.cd.fastCheck.exists(570425344)) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_DeathShield");
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            var value = Const.scaleValueToTier(inf.props.prct, this._level.game.hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
            var pct:Float;        if (commonPropsScaledValueCap < value) {
                pct = commonPropsScaledValueCap;
            } else {
                pct = value;
            }
            this._level.game.hero.setAffectS(134, cast(inf.props.duration, Float), pct, null);
        }
        var var347: Bool;
        if (!this.cd.fastCheck.exists(668991488) && !this.isTrashMob() && this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero3: en.Hero = this._level.game.hero;
            var347 = gameHero3.life > 0 && !gameHero3.destroyed;
        } else {
            var347 = false;
        }
        var var57: Bool;
        if (var347) {
            var gameHero4: en.Hero = this._level.game.hero;
            var57 = gameHero4.life < gameHero4.maxLife;
        } else {
            var57 = false;
        }
        var var58: Bool;
        if (var57 && this._level.game.hero.inventory.hasItem("P_HealOnKill") && !this._level.game.hero.inventory.hasItem("P_Health")) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var58=(this._infos.genTags & ((cast 1:Int)<<2))==0;
        } else {
            var58 = false;
        }
        var var59: Bool;
        if (var58) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var59 = this._infos.group != 4;
        } else {
            var59 = false;
        }
        var var80: Float;
        if (var59) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_HealOnKill");
            var commonPropsScaledValueCap2: Float = cast(inf.commonProps.scaledValueCap, Float);
            var propsPrct: Dynamic = inf.props.prct; var healAmount:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(propsPrct==null) healAmount=0.0; else switch(Type.typeof(propsPrct)){ case TInt,TFloat:healAmount=cast(propsPrct,Float); case TBool:healAmount=cast(propsPrct,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = propsPrct; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)healAmount=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; healAmount=result; } }else if(fixed)healAmount=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; healAmount=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; healAmount=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: healAmount=cast(Std.parseInt("0x"+(propsPrct==null?null:Std.string(propsPrct)).substr(1,999)),Int); default:healAmount=0.0; } default:healAmount=0.0; } }
            var scaled:Float = Const.scaleHeroValueToTier(healAmount, this._level.game.hero.getRelevantPerkTier(inf.id));
            var pct:Float;        if (commonPropsScaledValueCap2 < scaled) {
                pct = commonPropsScaledValueCap2;
            } else {
                pct = scaled;
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var life2: Dynamic = this._infos.life; var lifeAmount:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(life2==null) lifeAmount=0.0; else switch(Type.typeof(life2)){ case TInt,TFloat:lifeAmount=cast(life2,Float); case TBool:lifeAmount=cast(life2,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = life2; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)lifeAmount=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; lifeAmount=result; } }else if(fixed)lifeAmount=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; lifeAmount=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; lifeAmount=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: lifeAmount=cast(Std.parseInt("0x"+(life2==null?null:Std.string(life2)).substr(1,999)),Int); default:lifeAmount=0.0; } default:lifeAmount=0.0; } }
            var adaptScaling: Float = pct * (lifeAmount / cast(inf.props.life, Int)) * (1.0 - this._level.game.hero.life / this._level.game.hero.maxLife);
            var var657: Float = this._level.game.hero.maxLife * adaptScaling;
            var heal: Int;
            if (var657 > 0.0) {
                var var659: Int = Std.int(var657 + 0.5);
                heal = (var659 < var657 ? var659 + 1 : var659);
            } else {
                if (var657 < 0.0) {
                    var var664: Int = Std.int(var657 - 0.5);
                    heal = (var664 < var657 ? var664 + 1 : var664);
                } else {
                    heal = 0;
                }
            }
            if (heal > 0) {
                new pow.Heal(this._level.game.hero, heal, cast 1, 0.2);
                var gameHero5: en.Hero = this._level.game.hero;
                var gameHero: en.Hero = this._level.game.hero;
                this._level.fx.lightningBoltWhip((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (gameHero5.cx + gameHero5.xr) * 24.0, (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5, 3.0 + Math.random() * 2.0, 3442629, 5286255, false);
            }
        }
        this.reduceHeroInfection();
        var var727: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero6: en.Hero = this._level.game.hero;
            var727 = gameHero6.life > 0 && !gameHero6.destroyed;
        } else {
            var727 = false;
        }
        if (var727 && this._level.game.hero.inventory.countItemKind("P_InvisibilityOnKill") > 0 && this.cd.fastCheck.exists(572522496)) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_InvisibilityOnKill");
            var propsDuration: Dynamic = inf.props.duration; var var748:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(propsDuration==null) var748=0.0; else switch(Type.typeof(propsDuration)){ case TInt,TFloat:var748=cast(propsDuration,Float); case TBool:var748=cast(propsDuration,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = propsDuration; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)var748=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; var748=result; } }else if(fixed)var748=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; var748=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; var748=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: var748=cast(Std.parseInt("0x"+(propsDuration==null?null:Std.string(propsDuration)).substr(1,999)),Int); default:var748=0.0; } default:var748=0.0; } }
            var durationScaled: Float = Const.scaleValueToTier(var748, this._level.game.hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
            durationScaled = Math.min(durationScaled,cast(inf.commonProps.scaledValueCap,Float));this._level.game.hero.cd._setF(218103808,durationScaled*0.25*this._level.game.hero.cd.baseFps,false);
            if (this._level.game.hero.affects[48].length <= 0) {
                var gameHero7: en.Hero = this._level.game.hero;
                var gameHero8: en.Hero = this._level.game.hero;
                this._level.fx.invisiblityStart((gameHero7.cx+gameHero7.xr)*24.0,(gameHero8.cy+gameHero8.yr)*24.0-gameHero8.hei*0.5,12175323);
            }
            this._level.game.hero.setAffectS(48, durationScaled);
        }
        var var937: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero9: en.Hero = this._level.game.hero;
            var937 = gameHero9.life > 0 && !gameHero9.destroyed;
        } else {
            var937 = false;
        }
        if (var937 && this.cd.fastCheck.exists(566231040)) {
            if (this._level.game.hero.inventory.hasItem("P_CDR_Kill") && this.cd.fastCheck.exists(570425344)) {
                var inf: Rows.ItemRow2 = Data.item.byId.get("P_CDR_Kill");
                var gameHero10: en.Hero = this._level.game.hero;
                var relevantPerkTier: Int = this._level.game.hero.getRelevantPerkTier(inf.id);
                var cap:Float=inf.commonProps.scaledValueCap==null?999.0:cast(inf.commonProps.scaledValueCap,Float);var amount:Float=cast(inf.commonProps.actcdr,Float)+(relevantPerkTier-1)*cast(inf.commonProps.actcdrIncPerTier,Float);gameHero10.reduceAllActiveCooldowns(amount<cap?amount:cap);
            }
            if (this._level.game.hero.inventory.hasItem("P_CDR_Distance") && !this.cd.fastCheck.exists(570425344)) {
                var inf: Rows.ItemRow2 = Data.item.byId.get("P_CDR_Distance");
                var gameHero11: en.Hero = this._level.game.hero;
                var relevantPerkTier2: Int = this._level.game.hero.getRelevantPerkTier(inf.id);
                var cap:Float=inf.commonProps.scaledValueCap==null?999.0:cast(inf.commonProps.scaledValueCap,Float);var amount:Float=cast(inf.commonProps.actcdr,Float)+(relevantPerkTier2-1)*cast(inf.commonProps.actcdrIncPerTier,Float);gameHero11.reduceAllActiveCooldowns(amount<cap?amount:cap);
            }
        }
        var var1024: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero12: en.Hero = this._level.game.hero;
            var1024 = gameHero12.life > 0 && !gameHero12.destroyed;
        } else {
            var1024 = false;
        }
        if (var1024 && this._level.game.hero.inventory.hasItem("ASP_Grenadier") && this.cd.fastCheck.exists(568328192)) {
            for(i in 0...this._level.game.hero.inventory.nbActives){var item=this._level.game.hero.inventory.getActiveOn(i);
                var var94: Bool;
                if (item != null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemKind: tool.InventItemKind = item.kind;
                    var var77:String;                switch (itemKind) {
                        case Weapon(enumParam2535):
                            var77 = enumParam2535;
                        case Active(enumParam2536):
                            var77 = enumParam2536;
                        case Talisman(enumParam2537):
                            var77 = enumParam2537;
                        case BagItem(enumParam2538):
                            var77 = enumParam2538;
                        case __D_Passive:
                            var77 = null;
                        case Consumable(enumParam2539):
                            var77 = enumParam2539;
                        case PreciousLoot(enumParam2540):
                            var77 = enumParam2540;
                        case Meta(enumParam2541):
                            var77 = enumParam2541;
                        case Perk(enumParam2542):
                            var77 = enumParam2542;
                        case Skin(enumParam2543):
                            var77 = enumParam2543;
                        case Head(enumParam2544):
                            var77 = enumParam2544;
                        case Aspect(enumParam2545):
                            var77 = enumParam2545;
                        case BossRushStatueUnlock(enumParam2546):
                            var77 = enumParam2546;
                    }
                    var94 = (cast dataItem.byId.get(var77) : Rows.ItemRow2).group == 1;
                } else {
                    var94 = false;
                }
                if (var94) {
                    this._level.game.hero.resetCooldownForItem(item);
                }
            }
        }
        var var1080: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero13: en.Hero = this._level.game.hero;
            var1080 = gameHero13.life > 0 && !gameHero13.destroyed;
        } else {
            var1080 = false;
        }
        var var1096: Bool;
        if (var1080 && this._level.game.hero.inventory.hasItem("P_DeathBomb") && this.lastAtkData != null) {
            var lastAtkData2: tool.atk.AttackData = this.lastAtkData;
            var1096 = !(lastAtkData2.hasTag(18) || lastAtkData2.source != null && lastAtkData2.carrier == null && !lastAtkData2.hasTag(14) && !lastAtkData2.hasTag(29));
        } else {
            var1096 = false;
        }
        if (var1096) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_DeathBomb");
            var g: en.Grenade = new en.Grenade(this, 3.0);
            g.init();
            var gSpr: HSprite = g.spr;
            gSpr.set(null, "alchemyGrenade");
            g.isMinorGrenade = true;
            g.throwFree(-this.dir * 0.05, -0.15);
            g.color = 13674063;
            g.cd._setF(369098752,cast(inf.props.duration,Float)*g.cd.baseFps,false);
            var membersCopy:Array<Entity>=cast this._team.members.copy();
            var tierForGrenade=this._level.game.hero.tacticTier;         g.onTrigger = function(): Void {
                this._level.fx.minorDeflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, cast(inf.props.range, Float) * 24.0, cast(g.color, Int), 0.3);
                var var118: Int = 0;
                while(var118<membersCopy.length){var e:Entity=membersCopy[var118];var118++;var eCanBeHitBy=e.canBeHitBy(g);
                    var var28: Bool;
                    if (eCanBeHitBy) {
                        var var131: Float;
                        if (e == null) {
                            var131 = 99999.0;
                        } else {
                            var var133: Float;
                            if (e == null) {
                                var133 = 99999.0;
                            } else {
                                var var135: en.Grenade;
                                var135 = g;
                                var cx2: Int;
                                cx2 = var135.cx;
                                var cx3: Float;
                                cx3 = var135.cx;
                                var var138: en.Grenade;
                                var138 = g;
                                var xr2: Float;
                                xr2 = var138.xr;
                                var var139: Float;
                                var139 = cx3 + var138.xr;
                                var eCx: Int;
                                eCx = e.cx;
                                var eCx2: Float;
                                eCx2 = e.cx;
                                var eXr: Float;
                                eXr = e.xr;
                                var var143: Float;
                                var143 = var139 - (eCx2 + e.xr);
                                var var144: en.Grenade;
                                var144 = g;
                                var cy2: Int;
                                cy2 = var144.cy;
                                var cy3: Float;
                                cy3 = var144.cy;
                                var var147: en.Grenade;
                                var147 = g;
                                var yr2: Float;
                                yr2 = var147.yr;
                                var var149: Float;
                                var149 = cy3 + var147.yr;
                                var var150: en.Grenade;
                                var150 = g;
                                var hei2: Float;
                                hei2 = var150.hei;
                                var var152: Float;
                                var152 = var149 - 0.020833333333333332 * var150.hei;
                                var eCy: Int;
                                eCy = e.cy;
                                var eCy2: Float;
                                eCy2 = e.cy;
                                var eYr: Float;
                                eYr = e.yr;
                                var var156: Float;
                                var156 = eCy2 + e.yr;
                                var eHei: Float;
                                eHei = e.hei;
                                var var158: Float;
                                var158 = var156 - 0.020833333333333332 * e.hei;
                                var133 = var143 * var143 + (var152 - var158) * (var152 - var158);
                            }
                            var131 = Math.sqrt(var133);
                        }
                        var28 = var131 <= cast(inf.props.range, Float);
                    } else {
                        var28 = false;
                    }
                    var var204: Bool;
                    if (var28) {
                        var tr0_rtFlag0:Bool = false; var tr0_rtLimit0:Null<Int> = null; var tr0_rtOwner0:Entity = g; var tr0_var13: Bool; if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) { var tr0_var9: level.LevelMap; if (g._level == null) { tr0_var9 = null; } else { tr0_var9 = g._level.map; } var tr0_eCx: Int = e.cx; var tr0_eCy: Int = e.cy; tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy); } else { tr0_var13 = false; }  if (tr0_var13) { var204 = g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>)); } else { var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0); var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0); var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0); var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0); if (tr0_rtLimit0 != null) { var tr0_var127: Int = tr0_var95; var tr0_var29: Int = tr0_var106; var tr0_var30: Int = tr0_var115; var tr0_var31: Int = tr0_var126; var tr0_var129: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var129 = null; } else { tr0_var129 = tr0_rtOwner0._level.map; } var tr0_var37: Bool; if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var16: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var16 = null; } else { tr0_var16 = tr0_rtOwner0._level.map; } if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) { if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) { if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) { var tr0_rtIndex = tr0_var106 - 1; tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0; } else { tr0_var37 = true; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = true; } var tr0_var40: Bool; if (!tr0_var37) { var tr0_var215: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var215 = null; } else { tr0_var215 = tr0_rtOwner0._level.map; } var tr0_var217: Int = cast(tr0_rtLimit0, Int); var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid; if (tr0_var220 >= tr0_var215.fastSpots.length) { tr0_var40 = false; } else { var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220]; if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; } } } else { tr0_var40 = true; } var tr0_var341: Bool; if (tr0_var40) { var tr0_var231: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var231 = null; } else { tr0_var231 = tr0_rtOwner0._level.map; } var tr0_var44: Bool; if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var35: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var35 = null; } else { tr0_var35 = tr0_rtOwner0._level.map; } if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) { if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) { if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) { var tr0_rtIndex = tr0_var126 - 1; tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0; } else { tr0_var44 = true; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = true; } var tr0_var45: Bool; if (!tr0_var44) { var tr0_var322: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var322 = null; } else { tr0_var322 = tr0_rtOwner0._level.map; } var tr0_var324: Int = cast(tr0_rtLimit0, Int); var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid; if (tr0_var327 >= tr0_var322.fastSpots.length) { tr0_var45 = false; } else { var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327]; if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; } } } else { tr0_var45 = true; } tr0_var341 = !tr0_var45; } else { tr0_var341 = true; } if (tr0_var341) { var204 = false; } else { var tr0_var344: Int = tr0_var126 - tr0_var106; var tr0_var345: Int = tr0_var115 - tr0_var95; var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344); var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345); var tr0_var350: Bool = tr0_var347 > tr0_var349; if (tr0_var350) { tr0_var127 = tr0_var106; tr0_var29 = tr0_var95; tr0_var30 = tr0_var126; tr0_var31 = tr0_var115; } if (tr0_var30 < tr0_var127) { var tr0_var351: Int = tr0_var127; tr0_var127 = tr0_var30; tr0_var30 = tr0_var351; var tr0_var352: Int = tr0_var29; tr0_var29 = tr0_var31; tr0_var31 = tr0_var352; } var tr0_var353: Int = tr0_var30 - tr0_var127; var tr0_var354: Int; var tr0_var354: Int = tr0_var31 - tr0_var29; var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354); var tr0_var356: Int = Math.floor(tr0_var356T); var tr0_var360: Int = Math.floor(tr0_var353 / 2.0); var tr0_var49: Int = tr0_var29; var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1); var tr0_var361: Bool = true; if (tr0_var350) { for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) { var tr0_var364: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var364 = null; } else { tr0_var364 = tr0_rtOwner0._level.map; } var tr0_var58: Bool; if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var397: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var397 = null; } else { tr0_var397 = tr0_rtOwner0._level.map; } if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) { if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) { if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) { var tr0_rtIndex = tr0_var362 - 1; tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0; } else { tr0_var58 = true; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = true; } var tr0_var60: Bool; if (!tr0_var58) { var tr0_var451: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var451 = null; } else { tr0_var451 = tr0_rtOwner0._level.map; } var tr0_var453: Int = cast(tr0_rtLimit0, Int); var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid; if (tr0_var456 >= tr0_var451.fastSpots.length) { tr0_var60 = false; } else { var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456]; if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; } } } else { tr0_var60 = true; } if (!tr0_var60) { tr0_var361 = false; break; } var tr0_var471: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var471; if (tr0_var471 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } else { for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) { var tr0_var480: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var480 = null; } else { tr0_var480 = tr0_rtOwner0._level.map; } var tr0_var571: Bool; if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var516: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var516 = null; } else { tr0_var516 = tr0_rtOwner0._level.map; } if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) { if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) { if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) { var tr0_rtIndex = tr0_var49 - 1; tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0; } else { tr0_var571 = true; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = true; } var tr0_var581: Bool; if (!tr0_var571) { var tr0_var573: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var573 = null; } else { tr0_var573 = tr0_rtOwner0._level.map; } var tr0_var575: Int = cast(tr0_rtLimit0, Int); var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid; if (tr0_var578 >= tr0_var573.fastSpots.length) { tr0_var581 = false; } else { var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578]; if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; } } } else { tr0_var581 = true; } if (!tr0_var581) { tr0_var361 = false; break; } var tr0_var594: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var594; if (tr0_var594 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } var204 = tr0_var361; } } else { var tr0_var598: Int = tr0_var95; var tr0_var599: Int = tr0_var106; var tr0_var600: Int = tr0_var115; var tr0_var601: Int = tr0_var126; var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty); if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) { var204 = false; } else { var tr0_var605: Int = tr0_var126 - tr0_var106; var tr0_var606: Int = tr0_var115 - tr0_var95; var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605); var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606); var tr0_var611: Bool = tr0_var608 > tr0_var610; if (tr0_var611) { tr0_var598 = tr0_var106; tr0_var599 = tr0_var95; tr0_var600 = tr0_var126; tr0_var601 = tr0_var115; } if (tr0_var600 < tr0_var598) { var tr0_var612: Int = tr0_var598; tr0_var598 = tr0_var600; tr0_var600 = tr0_var612; var tr0_var613: Int = tr0_var599; tr0_var599 = tr0_var601; tr0_var601 = tr0_var613; } var tr0_var614: Int = tr0_var600 - tr0_var598; var tr0_var615: Int; var tr0_var615: Int = tr0_var601 - tr0_var599; var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615); var tr0_var619: Int = Math.floor(tr0_var619T); var tr0_var623: Int = Math.floor(tr0_var614 / 2.0); var tr0_var624: Int = tr0_var599; var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1); var tr0_var626: Bool = true; if (tr0_var611) { for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var624, tr0_var630)) { tr0_var626 = false; break; } var tr0_var633: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var633; if (tr0_var633 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } else { for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var640, tr0_var624)) { tr0_var626 = false; break; } var tr0_var643: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var643; if (tr0_var643 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } var204 = tr0_var626; } } }
                    } else {
                        var204 = false;
                    }
                    if (var204) {
                        e.bump((e==null?g.dir:((g.cx+g.xr)*24.0>(e.cx+e.xr)*24.0?-1:1))*0.2,-0.1,null);tool.atk.AttackUtils.createFromHeroAndHit(g,inf.props.power,tierForGrenade,e);
                    }
                }
                var propsRange: Float = cast(inf.props.range, Float);
                var propsPower: Dynamic = inf.props.power;
                var var815:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(propsPower==null) var815=0.0; else switch(Type.typeof(propsPower)){ case TInt,TFloat:var815=cast(propsPower,Float); case TBool:var815=cast(propsPower,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = propsPower; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)var815=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; var815=result; } }else if(fixed)var815=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; var815=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; var815=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: var815=cast(Std.parseInt("0x"+(propsPower==null?null:Std.string(propsPower)).substr(1,999)),Int); default:var815=0.0; } default:var815=0.0; } }
                if (!(0.0 >= var815) && g._level != null) {
                    var var86: Null<Int> = 5;
                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
                    var var957: Bool;
                    if (null != null) {
                        var957 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var957 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (var86 != null) {
                                var957 = infosFlagsProps.gameplayFlags & 1 << cast(var86, Int) != 0;
                            } else {
                                if (null != null) {
                                    var957 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    var957 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (var957) {
                        for (var21 in g._level.listCurrentQuadElements) {
                            var var991: Float;
                            if (var21 == null) {
                                var991 = 99999.0;
                            } else {
                                var var993: Float;
                                if (var21 == null) {
                                    var993 = 99999.0;
                                } else {
                                    var var995: en.Grenade;
                                    var995 = g;
                                    var cx8: Int;
                                    cx8 = var995.cx;
                                    var cx9: Float;
                                    cx9 = var995.cx;
                                    var var998: en.Grenade;
                                    var998 = g;
                                    var xr5: Float;
                                    xr5 = var998.xr;
                                    var var1000: Float;
                                    var1000 = cx9 + var998.xr;
                                    var cx10: Int;
                                    cx10 = var21.cx;
                                    var cx11: Float;
                                    cx11 = var21.cx;
                                    var xr6: Float;
                                    xr6 = var21.xr;
                                    var var1005: Float;
                                    var1005 = var1000 - (cx11 + var21.xr);
                                    var var1006: en.Grenade;
                                    var1006 = g;
                                    var cy6: Int;
                                    cy6 = var1006.cy;
                                    var cy7: Float;
                                    cy7 = var1006.cy;
                                    var var1009: en.Grenade;
                                    var1009 = g;
                                    var yr4: Float;
                                    yr4 = var1009.yr;
                                    var var1011: Float;
                                    var1011 = cy7 + var1009.yr;
                                    var var1012: en.Grenade;
                                    var1012 = g;
                                    var hei3: Float;
                                    hei3 = var1012.hei;
                                    var var1014: Float;
                                    var1014 = var1011 - 0.020833333333333332 * var1012.hei;
                                    var cy8: Int;
                                    cy8 = var21.cy;
                                    var cy9: Float;
                                    cy9 = var21.cy;
                                    var yr5: Float;
                                    yr5 = var21.yr;
                                    var var1018: Float;
                                    var1018 = cy9 + var21.yr;
                                    var hei4: Float;
                                    hei4 = var21.hei;
                                    var var1020: Float;
                                    var1020 = var1018 - 0.020833333333333332 * var21.hei;
                                    var993 = var1005 * var1005 + (var1014 - var1020) * (var1014 - var1020);
                                }
                                var991 = Math.sqrt(var993);
                            }
                            if (var991 < propsRange) {
                                var var1026: en.Grenade;
                                var1026 = g;
                                var intensityFromDist: Float;
                                intensityFromDist = var1026.getIntensityFromDist(var21, propsRange);
                                var var1028: Float;
                                var1028 = var815 * intensityFromDist;
                                if (var815 * intensityFromDist <= 0.0) {
                                    continue;
                                }
                                var var1030: Bool;
                                var1030 = true;
                                var var1031: en.Grenade;
                                var1031 = g;
                                if (var1031.parent != null) {
                                    var var1033: en.Grenade;
                                    var1033 = g;
                                    var parent2: Entity;
                                    parent2 = var1033.parent;
                                    var1030 = Std.is(var1033.parent, en.Hero);
                                }
                                if (var1030) {
                                    tool.atk.AttackUtils.createFromHeroAndHit(g.parent, var1028, null, var21);
                                } else {
                                    tool.atk.AttackUtils.createFromMobAndHit(g.parent, var1028, null, var21);
                                }
                            }
                        }
                    }
                }
                membersCopy=null;
            };
        }
        if (this.affects[106].length > 0) {
            var inf2: Rows.ItemRow2 = Data.item.byId.get("MarkBow");
            this._level.fx.bloodNova((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,cast(inf2.props.distance,Float)*24.0);
            for (e32 in this._team.members) {
                var var1242:Float; if(e32==null) var1242=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } var1242=Math.sqrt(sq); }
                if (var1242<=cast(inf2.props.distance,Float)){
                    e32.setAffectS(106,cast(inf2.props.duration,Float),super.getHighestAffectValue(106),null);
                }
            }
        }
        var var114: LevelMap;
        if (this._level == null) {
            var114 = null;
        } else {
            var114 = this._level.map;
        }
        var gen:Null<Int>=null;var loot:Null<Int>=null;var var116:Null<Int>=3;var meta:Null<Int>=null;var visual:Null<Int>=null;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var114.infos.flagsProps;
        var var1281: Bool;
        if (gen != null) {
            var1281 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
        } else {
            if (loot != null) {
                var1281 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
            } else {
                if (var116 != null) {
                    var1281 = infosFlagsProps.gameplayFlags & 1 << cast(var116, Int) != 0;
                } else {
                    if (meta != null) {
                        var1281 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                    } else {
                        if(visual!=null)var1281=infosFlagsProps.visualFlags & 1 << cast(visual,Int)!=0;else var1281=true;
                    }
                }
            }
        }
        if ((var1281 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var114.infos.group != 3 && var114.infos.group != 1) && this.elite) {
            var var1317: pr.Level = this._level;
            var cx4: Int = this.cx;
            var var121: LevelMap;
            if (this._level == null) {
                var121 = null;
            } else {
                var121 = this._level.map;
            }
            var groundY: Int = var121.getGroundY(this.cx, this.cy);
            var var1325: Null<Float> = 8.0 + Math.random();
            var var1327: Null<Bool> = true;
            if (var1327 == null) {
                var1327 = false;
            }
            (new en.inter.DarknessRemover(var1317, cx4, groundY, var1325, var1327)).init();
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var127: Bool;
        if((this._infos.genTags & ((cast 1:Int)<<2))!=0){
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var127=(this._infos.genTags & ((cast 1:Int)<<6))==0;
        } else {
            var127 = false;
        }
        if (var127 && this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
            new tool.vote.Praise(GetText.inlineL113(Lang.t, "Le boss a été vaincu !", null));
        }
        var var135: Bool;
        if (this.affects[30].length <= 0) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var135 = this._infos.props.immortalityDuration != null;
        } else {
            var135 = false;
        }
        if (var135 && this.lastAtkData != null) {
            if (this.affects[88].length <= 0) {
                if (this.affects[23].length <= 0 && !this.elite) {
                    this.onTemporaryDeath();
                    this._level.fx.mobDeath(this);
                    return;
                }
            }
        }
        super.onDie();
        if (this.elite) {
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)) {
                var var1415: Int;
                if (this._level == null) {
                    var1415 = -1;
                } else {
                    var var1417: LevelMap;
                    if (this._level == null) {
                        var1417 = null;
                    } else {
                        var1417 = this._level.map;
                    }
                    var cx5: Int = this.cx;
                    var cy3: Int = this.cy;
                    var room=((cx5 >= 0 && cx5 < var1417.wid && cy3 >= 0 && cy3 < var1417.hei) ?
                    var1417.cellToRoom[cx5 + cy3 * var1417.wid] : -1);var1415=room;
                }
                var var1433: Int;
                if (e1._level == null) {
                    var1433 = -1;
                } else {
                    var var1435: LevelMap;
                    if (e1._level == null) {
                        var1435 = null;
                    } else {
                        var1435 = e1._level.map;
                    }
                    var e1Cx: Int = e1.cx;
                    var e1Cy: Int = e1.cy;
                    var room=((e1Cx >= 0 && e1Cx < var1435.wid && e1Cy >= 0 && e1Cy < var1435.hei) ?
                    var1435.cellToRoom[e1Cx + e1Cy * var1435.wid] : -1);var1433=room;
                }
                if (var1415 == var1433 && e1.markerCustomId == "elite") {
                    e1.openFast(e1==null?this.dir:((this.cx+this.xr)*24.0>(e1.cx+e1.xr)*24.0?-1:1),null);
                }
            }
        }
        this.notifyHeroOfDeath();
        var var1477: Bool;
        if (this._team == this._level.teamMob && !this.isTrashMob() && this._level.game.hasGameplayMod(GameplayMod.BloodThirst) && this._level.game.hero != null) {
            var gameHero14: en.Hero = this._level.game.hero;
            var1477 = gameHero14.life > 0 && !gameHero14.destroyed;
        } else {
            var1477 = false;
        }
        if (var1477) {
            var var1483: Float = this._level.game.hero.maxLife * this.modBloodthirstHealPercentage;
            var hp: Int = Std.int((var1483 > 0.0 ? var1483 + 0.5 : (var1483 < 0.0 ? var1483 - 0.5 : 0.0)));
            new pow.Heal(this._level.game.hero, hp, null, null);
            var gameHero15: en.Hero = this._level.game.hero;
            gameHero15.cd._setF(673185792,this.modBloodthirstHealSuspend*gameHero15.cd.baseFps,true);
        }
        var var1523: Bool;
        if (this.lastAtkData != null) {
            var lastAtkData3: tool.atk.AttackData = this.lastAtkData;
            var1523 = lastAtkData3.source != null && Std.is(lastAtkData3.source, en.Hero);
        } else {
            var1523 = false;
        }
        if (var1523) {
            (cast this.lastAtkData.source : en.Hero).reduceDarkness(this.darknessReductionOnKill);
        }
        if (this._team != this._level.teamHero) {
            var var1541: Bool;
            if (super.hasReceivedAffix("RunSpeedOnKill") && this._level.game.hero != null) {
                var gameHero16: en.Hero = this._level.game.hero;
                var1541 = gameHero16.life > 0 && !gameHero16.destroyed;
            } else {
                var1541 = false;
            }
            if (var1541) {
                var inf1: Rows.AffixRow = Data.affix.byId.get("RunSpeedOnKill");
                this._level.game.hero.setAffectS(70, cast(inf1.props.duration, Float));
            }
            if (super.hasReceivedAffix("HeavyDeathThaw")) {
                var inf1: Rows.AffixRow = Data.affix.byId.get("HeavyDeathThaw");
                for (e32 in this._team.members) {
                    var var148: Bool;
                    if (e32.life > 0 && !e32.destroyed && Std.is(e32, en.Mob)) {
                        var var1573:Float; if(e32==null) var1573=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } var1573=Math.sqrt(sq); }
                        var148 = var1573 <= cast(inf1.props.radius, Float);
                    } else {
                        var148 = false;
                    }
                    if (var148) {
                        e32.setAffectS(133, cast(inf1.props.duration, Float), cast 1, null);
                    }
                }
            }
            var var1621: Bool;
            if (super.hasReceivedAffix("DeathFire") && this._level.game.hero != null) {
                var gameHero17: en.Hero = this._level.game.hero;
                var1621 = gameHero17.life > 0 && !gameHero17.destroyed;
            } else {
                var1621 = false;
            }
            if (var1621) {
                var inf1: Rows.AffixRow = Data.affix.byId.get("DeathFire");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf1.props.radius, Float)), function(__lam0: Int, __lam1: Int): Void {
                    if (this.sightCheckCase(__lam0, __lam1, (null:Null<Int>))) {
                        var var10: pr.Level = this._level;
                        var var28: Float = 0.7 + Math.random() * 0.5;
                        var gameHero: en.Hero = this._level.game.hero;
                        var brutalityTier2: Int = gameHero.brutalityTier;
                        var survivalTier2: Int = gameHero.survivalTier;
                        var tacticTier2: Int = gameHero.tacticTier;
                        var var18: Int = (tacticTier2 < survivalTier2 ? survivalTier2 : tacticTier2);
                        var10.addAreaAffectS(__lam0,__lam1,var28*cast(inf1.props.aoeDuration,Float),88,cast(inf1.props.duration,Float),Const.scaleHeroValueToTier(inf1.props.dps,var18<brutalityTier2?brutalityTier2:var18),null);
                    }
                });
            }
            if (super.hasReceivedAffix("DeathFreeze")) {
                var inf11: Rows.AffixRow = Data.affix.byId.get("DeathFreeze");
                this._level.fx.frostNova((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,cast(inf11.props.radius,Float)*24.0,null);
                for (e32 in this._level.teamMob.members) {
                    var var151: Bool;
                    if (e32.life > 0 && !e32.destroyed) {
                        var var1670:Float; if(e32==null) var1670=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } var1670=Math.sqrt(sq); }
                        var151 = var1670 <= cast(inf11.props.radius,Float);
                    } else {
                        var151 = false;
                    }
                    if (var151 && e32.canBeHitBy(this)) {
                        e32.setAffectS(23, cast(inf11.props.duration, Float));
                    }
                }
            }
            if (this.affects[90].length > 0) {
                var maxDotValue: Float = 0.0;
                var passedDoT=this.affects[90];
                passedDoT.sort(__anon_21335);
                for (e32 in this._level.teamMob.members) {
                    var var1753: Bool;
                    if (e32.life > 0 && !e32.destroyed) {
                        var var1728:Float; if(e32==null) var1728=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } var1728=Math.sqrt(sq); }
                        var1753 = var1728 <= this.poisonPropagationRange;
                    } else {
                        var1753 = false;
                    }
                    if (var1753 && e32.canBeHitBy(this)) {
                        for (p in passedDoT) {
                            var countAffect2: Int = e32.countAffect(90);
                            if (countAffect2 >= this.poisonCountLimit) {
                                break;
                            }
                            var var1764:Float=p.val*this.poisonDamageRatio;maxDotValue=maxDotValue<var1764?var1764:maxDotValue;var minTime=this.poisonMinDuration;var len=p.t/60.0;var t:Float=len<minTime?minTime:len;e32.setAffectS(90,t,var1764,null);
                        }
                    }
                }
                if (maxDotValue > 0.0) {
                    var poisonPower=maxDotValue;                Bresenham.iterateDisc(this.cx, this.cy, this.poisonPropagationRange, function(__lam0: Int, __lam1: Int): Void {
                        if (this.sightCheckCase(__lam0, __lam1, (null:Null<Int>))) {
                            this._level.addAreaAffectS(__lam0, __lam1, this.poisonAOEDuration, 90, this.poisonAOEDotDuration, poisonPower, null);
                        }
                    });
                }
            }
            var var1812: Bool;
            if (super.hasReceivedAffix("GlobalShieldOnKill")) {
                var1812=!this._level.game.hero.cd._hasSetF(675282944,0.5*this._level.game.hero.cd.baseFps,false);
            } else {
                var1812 = false;
            }
            if (var1812) {
                this._level.game.hero.setAffectS(28, cast((cast Data.affix.byId.get("GlobalShieldOnKill") : Rows.AffixRow).props.duration, Float));
            }
            if (super.hasReceivedAffix("DeathRoot")) {
                var inf12: Rows.AffixRow = Data.affix.byId.get("DeathRoot");
                this._level.fx.rootNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf12.props.radius, Float) * 24.0, 5290069);
                for (e32 in this._level.teamMob.members) {
                    var var156:Bool;                if (e32.life > 0 && !e32.destroyed && Std.is(e32, en.Mob)) {
                        var var1867:Float; if(e32==null) var1867=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } var1867=Math.sqrt(sq); }
                        var156 = var1867 <= cast(inf12.props.radius, Float);
                    } else {
                        var156 = false;
                    }
                    if (var156 && e32.canBeHitBy(this)) {
                        e32.setAffectS(15, cast(inf12.props.duration, Float));
                        this._level.fx.roots(e32,cast(inf12.props.duration,Float),5290069);
                    }
                }
            }
            if (super.hasReceivedAffix("OilOnKill")) {
                var inf13: Rows.AffixRow = Data.affix.byId.get("OilOnKill");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf13.props.radius, Float)), (inf, x) -> this._level.addAreaAffectS(inf, x, cast(inf13.props.aoeDuration, Float), 94, cast(inf13.props.aoeDuration, Float), 0.0, null));
            }
        }
        if (!this.disableDeathSplatter) {
            if(this.elite && this.affects[35].length<=0){
                Boot.ME.slowMo(0.8, 0.3, true, true);
                var audioRecv1 = Audio.ME;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                var jingle: hxd.snd.Channel = audioRecv1.playJingle((cast loader1.loadCache("sfx/gpfeedback/jingle_elite_win.wav", hxd.res.Sound) : hxd.res.Sound));
                Audio.ME.stopOverrideMusic(jingle.duration);
                this._level.fx.heavyMobDeath(this, 6785688);
            } else {
                this._level.fx.mobDeath(this);
            }
        }
        var viewport2: Viewport = this._level.viewport;
        var var1960: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        var var1981: Bool;
        if((var1960<0.0?-var1960:var1960)<=((viewport2.wid>>1)+20:Float)){
            var var1973: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var1981 = (var1973 < 0.0 ? -var1973 : var1973) <= ((viewport2.hei >> 1) + 20 : Float);
        } else {
            var1981 = false;
        }
        var var1993: Bool;
        if (!var1981) {
            var viewport3: Viewport = this._level.viewport;
            var1993 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 >= viewport3.realY + viewport3.hei * 0.5;
        } else {
            var1993 = false;
        }
        if (var1993) {
            this._level.fx.outOfScreenDeath(this, 14688084);
        }
        this.onBodyPartCreated(this.createBodyPart());
        if (super.hasReceivedAffix("DeathWorm") && Math.random() < cast((cast Data.affix.byId.get("DeathWorm") : Rows.AffixRow).props.prct, Float)) {
            var mInf: Rows.MobRow = Data.mob.byId.get("S_HeroWorm");
            var aInf: Rows.AffixRow = Data.affix.byId.get("DeathWorm");
            this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
            var propsPower: Dynamic = aInf.props.power; var var2040:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(propsPower==null) var2040=0.0; else switch(Type.typeof(propsPower)){ case TInt,TFloat:var2040=cast(propsPower,Float); case TBool:var2040=cast(propsPower,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = propsPower; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)var2040=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; var2040=result; } }else if(fixed)var2040=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; var2040=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; var2040=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: var2040=cast(Std.parseInt("0x"+(propsPower==null?null:Std.string(propsPower)).substr(1,999)),Int); default:var2040=0.0; } default:var2040=0.0; } }
            var n: Int = Std.int((var2040 > 0.0 ? var2040 + 0.5 : (var2040 < 0.0 ? var2040 - 0.5 : 0.0)));
            for(index in 0...n){var tier:Float=(this.brutalityTier+this.survivalTier+this.tacticTier)/3.0;var createSideKick2=en.Mob.createSideKick(this._level.game.hero,mInf.id,this.cx,this.cy,Std.int(tier));
                var e2: en.mob.S_HeroWorm = (cast createSideKick2 : en.mob.S_HeroWorm);
                e2.bump(this.lastAtkData==null?0.0:this.lastAtkData.dirSourceToTarget()*0.1,-0.3,null);
                e2.setDurationS(cast(aInf.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
            }
        }
        var var2218: Bool;
        if (this.affects[89].length > 0 && super.hasReceivedAffix("BleedPropagation") && this._level.game.hero != null) {
            var gameHero18: en.Hero = this._level.game.hero;
            var2218 = gameHero18.life > 0 && !gameHero18.destroyed;
        } else {
            var2218 = false;
        }
        if (var2218) {
            var inf14: Rows.AffixRow = Data.affix.byId.get("BleedPropagation");
            this._level.fx.bloodNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf14.props.radius, Float) * 24.0);
            Splatter.explosion(this);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventOn((cast loader.loadCache("sfx/env/hit_blood_stack.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            FlashLight.create(this._level,(this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,11141120,60.0,2.5,1.5,null);
            for (e32 in this._team.members) {
                var var156:Bool;            if (e32.life > 0 && !e32.destroyed && Std.is(e32, en.Mob)) {
                    var var2279:Float; if(e32==null) var2279=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } var2279=Math.sqrt(sq); }
                    var156 = var2279 <= cast(inf14.props.radius, Float);
                } else {
                    var156 = false;
                }
                if (var156) {
                    this._level.fx.bleeding((e32.cx+e32.xr)*24.0,(e32.cy+e32.yr)*24.0-e32.hei*0.5,e32.dir);
                    var gameHero19: en.Hero = this._level.game.hero;
                    var brutalityTier2: Int = gameHero19.brutalityTier;
                    var survivalTier3: Int = gameHero19.survivalTier;
                    var tacticTier3: Int = gameHero19.tacticTier;
                    var var2332: Int;
                    if (tacticTier3 < survivalTier3) {
                        var2332 = survivalTier3;
                    } else {
                        var2332 = tacticTier3;
                    }
                    e32.setAffectS(89,cast(inf14.props.duration,Float),Const.scaleHeroValueToTier(inf14.props.dps,var2332<brutalityTier2?brutalityTier2:var2332),null);
                }
            }
        }
        var var156:Bool;    if (!this.isTrashMob()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var156=(this._infos.genTags & ((cast 1:Int)<<12))==0;
        } else {
            var156 = false;
        }
        if (var156) {
            for (e31 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (!e31.destroyed && e31._targetable && super.isOpponent(e31) && e31.curseCounter > 0) {
                    e31.reduceCurse(1);
                }
            }
        }
        if (this.affects[60].length > 0) {
            this._level.game.hero.inventory.removeAll("Pokecharge");
            var item = tool.InventItem.fromItem("Pokebomb", null);
            item.addAffix("QualityUp", true);
            item.addAffix("QualityUp", true);
            item.addAffix("QualityUp", true);
            item.addAffix("Legendary", true);
            for (d in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
                var itemKind2: tool.InventItemKind = d.item.kind;
                var var77:String;            switch (itemKind2) {
                    case Weapon(enumParam2547):
                        var77 = enumParam2547;
                    case Active(enumParam2548):
                        var77 = enumParam2548;
                    case Talisman(enumParam2549):
                        var77 = enumParam2549;
                    case BagItem(enumParam2550):
                        var77 = enumParam2550;
                    case __D_Passive:
                        var77 = null;
                    case Consumable(enumParam2551):
                        var77 = enumParam2551;
                    case PreciousLoot(enumParam2552):
                        var77 = enumParam2552;
                    case Meta(enumParam2553):
                        var77 = enumParam2553;
                    case Perk(enumParam2554):
                        var77 = enumParam2554;
                    case Skin(enumParam2555):
                        var77 = enumParam2555;
                    case Head(enumParam2556):
                        var77 = enumParam2556;
                    case Aspect(enumParam2557):
                        var77 = enumParam2557;
                    case BossRushStatueUnlock(enumParam2558):
                        var77 = enumParam2558;
                }
                if (var77 == "Pokecharge") {
                    d.destroy();
                }
            }
            var e3: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, item, false, false);
            e3.init();
            e3.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
            e3.dx = this.dir * 0.3;
            e3.dy = -0.4;
            HUD.ME.initItems(this._level.game.hero);
            this._level.game.hero.computeTiers();
        }
        if (this._team == this._level.teamMob && this._level.game.hasGameplayMod(GameplayMod.DeathBombs)) {
            var g1: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
            g1.init();
            g1.cd._setF(369098752,this.modDeathGrenadeTimer*g1.cd.baseFps,false);
            g1.dx = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            var speed=0.3+Math.random()*0.2;g1.dy=-speed;
            var heldFx=this._level.fx;         g1.onTrigger = function(): Void {
                heldFx.deflagration((g1.cx + g1.xr) * 24.0, (g1.cy + g1.yr) * 24.0 - g1.hei * 0.5, this.modDeathGrenadeRadius * 24.0, 16711680, 8401798);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var var93: tool.Team = this._team;
                    e = var93.opponentsIterator.reset(var93);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var var135: Bool;
                    if(e1.life>0 && !e1.destroyed && e1.canBeHitBy(this)){
                        var tr0_rtFlag0:Bool = false; var tr0_rtLimit0:Null<Int> = null; var tr0_rtOwner0:Entity = g1; var tr0_var13: Bool; if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) { var tr0_var9: level.LevelMap; if (g1._level == null) { tr0_var9 = null; } else { tr0_var9 = g1._level.map; } var tr0_eCx: Int = e1.cx; var tr0_eCy: Int = e1.cy; tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy); } else { tr0_var13 = false; }  if (tr0_var13) { var135 = g1.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g1.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>)); } else { var tr0_var95: Int = Std.int((g1.cx + g1.xr) * 24.0 / 24.0); var tr0_var106: Int = Std.int(((g1.cy + g1.yr) * 24.0 - g1.hei * 0.5) / 24.0); var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0); var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0); if (tr0_rtLimit0 != null) { var tr0_var127: Int = tr0_var95; var tr0_var29: Int = tr0_var106; var tr0_var30: Int = tr0_var115; var tr0_var31: Int = tr0_var126; var tr0_var129: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var129 = null; } else { tr0_var129 = tr0_rtOwner0._level.map; } var tr0_var37: Bool; if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var16: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var16 = null; } else { tr0_var16 = tr0_rtOwner0._level.map; } if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) { if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) { if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) { var tr0_rtIndex = tr0_var106 - 1; tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0; } else { tr0_var37 = true; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = true; } var tr0_var40: Bool; if (!tr0_var37) { var tr0_var215: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var215 = null; } else { tr0_var215 = tr0_rtOwner0._level.map; } var tr0_var217: Int = cast(tr0_rtLimit0, Int); var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid; if (tr0_var220 >= tr0_var215.fastSpots.length) { tr0_var40 = false; } else { var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220]; if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; } } } else { tr0_var40 = true; } var tr0_var341: Bool; if (tr0_var40) { var tr0_var231: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var231 = null; } else { tr0_var231 = tr0_rtOwner0._level.map; } var tr0_var44: Bool; if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var35: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var35 = null; } else { tr0_var35 = tr0_rtOwner0._level.map; } if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) { if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) { if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) { var tr0_rtIndex = tr0_var126 - 1; tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0; } else { tr0_var44 = true; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = true; } var tr0_var45: Bool; if (!tr0_var44) { var tr0_var322: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var322 = null; } else { tr0_var322 = tr0_rtOwner0._level.map; } var tr0_var324: Int = cast(tr0_rtLimit0, Int); var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid; if (tr0_var327 >= tr0_var322.fastSpots.length) { tr0_var45 = false; } else { var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327]; if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; } } } else { tr0_var45 = true; } tr0_var341 = !tr0_var45; } else { tr0_var341 = true; } if (tr0_var341) { var135 = false; } else { var tr0_var344: Int = tr0_var126 - tr0_var106; var tr0_var345: Int = tr0_var115 - tr0_var95; var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344); var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345); var tr0_var350: Bool = tr0_var347 > tr0_var349; if (tr0_var350) { tr0_var127 = tr0_var106; tr0_var29 = tr0_var95; tr0_var30 = tr0_var126; tr0_var31 = tr0_var115; } if (tr0_var30 < tr0_var127) { var tr0_var351: Int = tr0_var127; tr0_var127 = tr0_var30; tr0_var30 = tr0_var351; var tr0_var352: Int = tr0_var29; tr0_var29 = tr0_var31; tr0_var31 = tr0_var352; } var tr0_var353: Int = tr0_var30 - tr0_var127; var tr0_var354: Int; var tr0_var354: Int = tr0_var31 - tr0_var29; var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354); var tr0_var356: Int = Math.floor(tr0_var356T); var tr0_var360: Int = Math.floor(tr0_var353 / 2.0); var tr0_var49: Int = tr0_var29; var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1); var tr0_var361: Bool = true; if (tr0_var350) { for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) { var tr0_var364: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var364 = null; } else { tr0_var364 = tr0_rtOwner0._level.map; } var tr0_var58: Bool; if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var397: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var397 = null; } else { tr0_var397 = tr0_rtOwner0._level.map; } if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) { if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) { if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) { var tr0_rtIndex = tr0_var362 - 1; tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0; } else { tr0_var58 = true; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = true; } var tr0_var60: Bool; if (!tr0_var58) { var tr0_var451: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var451 = null; } else { tr0_var451 = tr0_rtOwner0._level.map; } var tr0_var453: Int = cast(tr0_rtLimit0, Int); var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid; if (tr0_var456 >= tr0_var451.fastSpots.length) { tr0_var60 = false; } else { var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456]; if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; } } } else { tr0_var60 = true; } if (!tr0_var60) { tr0_var361 = false; break; } var tr0_var471: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var471; if (tr0_var471 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } else { for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) { var tr0_var480: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var480 = null; } else { tr0_var480 = tr0_rtOwner0._level.map; } var tr0_var571: Bool; if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var516: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var516 = null; } else { tr0_var516 = tr0_rtOwner0._level.map; } if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) { if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) { if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) { var tr0_rtIndex = tr0_var49 - 1; tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0; } else { tr0_var571 = true; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = true; } var tr0_var581: Bool; if (!tr0_var571) { var tr0_var573: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var573 = null; } else { tr0_var573 = tr0_rtOwner0._level.map; } var tr0_var575: Int = cast(tr0_rtLimit0, Int); var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid; if (tr0_var578 >= tr0_var573.fastSpots.length) { tr0_var581 = false; } else { var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578]; if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; } } } else { tr0_var581 = true; } if (!tr0_var581) { tr0_var361 = false; break; } var tr0_var594: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var594; if (tr0_var594 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } var135 = tr0_var361; } } else { var tr0_var598: Int = tr0_var95; var tr0_var599: Int = tr0_var106; var tr0_var600: Int = tr0_var115; var tr0_var601: Int = tr0_var126; var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g1.isPositionEmptyWithoutOneWay : g1.isPositionEmpty); if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) { var135 = false; } else { var tr0_var605: Int = tr0_var126 - tr0_var106; var tr0_var606: Int = tr0_var115 - tr0_var95; var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605); var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606); var tr0_var611: Bool = tr0_var608 > tr0_var610; if (tr0_var611) { tr0_var598 = tr0_var106; tr0_var599 = tr0_var95; tr0_var600 = tr0_var126; tr0_var601 = tr0_var115; } if (tr0_var600 < tr0_var598) { var tr0_var612: Int = tr0_var598; tr0_var598 = tr0_var600; tr0_var600 = tr0_var612; var tr0_var613: Int = tr0_var599; tr0_var599 = tr0_var601; tr0_var601 = tr0_var613; } var tr0_var614: Int = tr0_var600 - tr0_var598; var tr0_var615: Int; var tr0_var615: Int = tr0_var601 - tr0_var599; var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615); var tr0_var619: Int = Math.floor(tr0_var619T); var tr0_var623: Int = Math.floor(tr0_var614 / 2.0); var tr0_var624: Int = tr0_var599; var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1); var tr0_var626: Bool = true; if (tr0_var611) { for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var624, tr0_var630)) { tr0_var626 = false; break; } var tr0_var633: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var633; if (tr0_var633 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } else { for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var640, tr0_var624)) { tr0_var626 = false; break; } var tr0_var643: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var643; if (tr0_var643 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } var135 = tr0_var626; } } }
                    } else {
                        var135 = false;
                    }
                    var var744: Bool;
                    if (var135) {
                        var var707: Float;
                        if (e1 == null) {
                            var707 = 99999.0;
                        } else {
                            var var709: Float;
                            if (e1 == null) {
                                var709 = 99999.0;
                            } else {
                                var var711: en.gr.EnemyGrenade;
                                var711 = g1;
                                var cx4: Int;
                                cx4 = var711.cx;
                                var cx5: Float;
                                cx5 = var711.cx;
                                var var714: en.gr.EnemyGrenade;
                                var714 = g1;
                                var xr3: Float;
                                xr3 = var714.xr;
                                var var716: Float;
                                var716 = cx5 + var714.xr;
                                var e1Cx6: Int;
                                e1Cx6 = e1.cx;
                                var e1Cx7: Float;
                                e1Cx7 = e1.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e1.xr;
                                var var721: Float;
                                var721 = var716 - (e1Cx7 + e1.xr);
                                var var722: en.gr.EnemyGrenade;
                                var722 = g1;
                                var cy4: Int;
                                cy4 = var722.cy;
                                var cy5: Float;
                                cy5 = var722.cy;
                                var var725: en.gr.EnemyGrenade;
                                var725 = g1;
                                var yr3: Float;
                                yr3 = var725.yr;
                                var var727: Float;
                                var727 = cy5 + var725.yr;
                                var var728: en.gr.EnemyGrenade;
                                var728 = g1;
                                var hei2: Float;
                                hei2 = var728.hei;
                                var var730: Float;
                                var730 = var727 - 0.020833333333333332 * var728.hei;
                                var e1Cy6: Int;
                                e1Cy6 = e1.cy;
                                var e1Cy7: Float;
                                e1Cy7 = e1.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e1.yr;
                                var var734: Float;
                                var734 = e1Cy7 + e1.yr;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var737: Float;
                                var737 = var730 - (var734 - 0.020833333333333332 * e1.hei);
                                var709 = var721 * var721 + var737 * var737;
                            }
                            var707 = Math.sqrt(var709);
                        }
                        var744 = var707 <= this.modDeathGrenadeRadius;
                    } else {
                        var744 = false;
                    }
                    if (var744) {
                        var var745: en.gr.EnemyGrenade = g1;
                        var var746: en.Mob = this;
                        var modDeathGrenadeDamage2: Float = var746.modDeathGrenadeDamage;
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(var745, var746.modDeathGrenadeDamage, null);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            };
        }
        if (this.canBeNecromanced()) {
            this.createNecromancySpot();
        }
    }

    public function notifyHeroOfDeath(): Void {
        if (this._team == this._level.teamMob) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e.life > 0 && !e.destroyed) {
                    e.onMobDeath(this);
                }
            }
        }
    }

    public function createBodyPart(): Array<en.BodyPart> {
        var var12: Bool;
        var flesh12: Null<Int>;
        var var17: hl.Bytes;
        var brightnessInt2: Int;
        var flesh13: Null<Int>;
        var var90: hl.Bytes;
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this.useBodyParts && (!this.disableDeathSplatter || this.forceBodyPart)) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var12 = this._infos.flesh1 != null;
        } else {
            var12 = false;
        }
        if (var12) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            if (this._infos.flesh2 == null) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                flesh12 = this._infos.flesh1;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var17 = new hl.Bytes(8);
                var17.setI32(0 << 2, cast(flesh12, Int));
                brightnessInt2 = Color.brightnessInt(cast(this._infos.flesh1, Int), -0.3);
                var17.setI32(0 + 1 << 2, brightnessInt2);
                bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(var17, 2), (this.sprScaleX + this.sprScaleY) * 0.5, null, null, null, null, null, null);
            } else {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                flesh13 = this._infos.flesh1;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var90 = new hl.Bytes(8);
                var90.setI32(0 << 2, cast(flesh13, Int));
                var90.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
                bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(var90, 2), (this.sprScaleX + this.sprScaleY) * 0.5, null, null, null, null, null, null);
            }
        }
        return bodyPartArray;
    }

    public function canBeNecromanced(): Bool {
        var var20: Bool;
        if (this._team == this._level.teamMob) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var20 = !cast(this._infos.props.cannotBeNecromanced, Bool);
        } else {
            var20 = false;
        }
        if (var20) {
            if (this.affects[79].length <= 0) {
                return (pr.Level.inlineL41(this._level.entitiesByClass, 47958) : Array<Entity>).length > 0;
            }
        }
        return false;
    }

    public function createNecromancySpot(): Void {
        var var1: pr.Level = this._level;
        var lastStablePtCx: Int = this.lastStablePt.cx;
        var lastStablePtCy: Int = this.lastStablePt.cy;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        (new en.NecromancySpot(var1, lastStablePtCx, lastStablePtCy, this._infos.id)).init();
    }

    public function reduceHeroInfection(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        if (!var3.br_hasInfection()) {
            return;
        }
        var var31: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var31 = !(gameHero.life > 0 && !gameHero.destroyed);
        } else {
            var31 = true;
        }
        if (var31 || this.isTrashMob()) {
            return;
        }
        var infectionToRemove: Float = 0.0;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.genTags & ((cast 1 : Int) << 2) != 0) {
            infectionToRemove = this.infectionReductionOnBossKill;
        } else {
            if (this.elite) {
                infectionToRemove = this.infectionReductionOnEliteKill;
            } else {
                infectionToRemove = this.infectionReductionOnMobKill;
            }
        }
        this._level.game.hero.removeInfection(infectionToRemove, false, true);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        this.setAffectS(49, 0.8);
        var var53: Bool;
        if (a.hitResult == HitResult.Block) {
            if (this.affects[28].length > 0) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var31: Float;
                var31 = 0.1 * this.cd.baseFps;
                var var18: Bool;
                if (cd2.fastCheck.exists(513802240)) {
                    var18 = true;
                } else {
                    cd2._setF(513802240, var31, false);
                    var18 = false;
                }
                var53 = !var18;
            } else {
                var53 = false;
            }
        } else {
            var53 = false;
        }
        if (var53) {
            this._level.fx.globalShieldHit(this, 14436179);
        }
    }

    public override function beforeTryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Void {
        super.beforeTryToPreventDeath(a, prevLife);
        this.checkForExecute(a);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        if (this.cd.fastCheck.exists(713031680)) {
            this.life = 1;
            return true;
        }
        if (a.source != null && Std.is(a.source, en.Hero) && a.sourceWeapon != null && a.sourceWeapon.wInfos.item == "HeavyBow") {
            var var20: Entity = (a.carrier != null ? a.carrier : a.source);
            if (var20 != null) {
                var var22: Entity = (a.carrier != null ? a.carrier : a.source);
                if (Std.is(var22, en.Bullet)) {
                    this.life = 1;
                    return true;
                }
            }
        }
        return false;
    }

    public function checkForExecute(a: tool.atk.AttackData): Void {
        var hasExecuteLowHealth: Bool = pr.Game.ME.hero.inventory.hasItem("P_Execute_LowHealth");
        var hasAssassin: Bool = pr.Game.ME.hero.inventory.hasItem("ASP_Assassin");
        if (this.life > 0 && pr.Game.ME.hero != null && (hasExecuteLowHealth || hasAssassin)) {
            var hero: en.Hero = pr.Game.ME.hero;
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_Execute_LowHealth");
            var propsPrct: Null<Float> = inf.props.prct;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var ratio: Float = cast(propsPrct, Float) * (this._infos.genTags & 1 << 2 != 0 ? 0.5 : 1.0);
            if (hasExecuteLowHealth && ratio >= super.getLifeRatio() || hasAssassin && hero.cd.fastCheck.exists(220200960)) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                if (this._infos.genTags & 1 << 2 != 0) {
                    if (hasAssassin) {
                        return;
                    }
                    FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 12255232, 120.0, cast 5, cast 3, null);
                    Boot.ME.slowMo(1.0, 0.3, null, null);
                    super.popText(GetText.inlineL113(Lang.t, "BOSS EXECUTÉ !", null), 12255232);
                    if (Main.ME != null && Main.ME.options.noBlood == false) {
                        this._level.fx.playAnimOld((Std.random(2) == 0 ? "fx_bloodA/bloodA" : "fxBloodB/bloodB"), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 1, 0.75 + Math.random() * 0.25, null, false);
                        this._level.fx.playAnimOld((Std.random(2) == 0 ? "fx_bloodA/bloodA" : "fxBloodB/bloodB"), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -1, 1.75, 0.5, false);
                    }
                } else {
                    FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 11141120, 60.0, 2.5, 1.5, null);
                    super.popText(GetText.inlineL113(Lang.t, "EXECUTED!", null), 12255232);
                }
                this.life = 0;
                a.inflictedDmg = 99999;
                this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 1);
                this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -1);
                if (!this.disableSplatter) {
                    Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + (5.0 + Math.random() * 5.0), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (5.0 + Math.random() * 5.0), -(0.3 + Math.random() * 0.8999999999999999), 100.0 + Math.random() * 50.0);
                    Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + (5.0 + Math.random() * 5.0), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (5.0 + Math.random() * 5.0), -(1.7 + Math.random() * 1.3), 100.0 + Math.random() * 50.0);
                    Splatter.explosion(this);
                }
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var43: String;
        var var354: Float;
        var var356: Float;
        var var364: Float;
        var var377: Float;
        var var383: Float;
        var var385: Float;
        var var395: Float;
        var var409: Float;
        var var414: Bool;
        var var429: Int;
        var ang: Float;
        var var571: Bool;
        var var584: Bool;
        var var611: Bool;
        var var626: Bool;
        var var710: Bool;
        var var720: Entity;
        var var741: Entity;
        var f: Float;
        var var98: User;
        super.onDamage(a);
        var var127: Bool;
        if (this.affects[60].length > 0) {
            var lifeRatio: Float = super.getLifeRatio();
            var propsPrct: Float = cast((cast Data.item.byId.get("Pokecharge") : Rows.ItemRow2).props.prct, Float);
            if (propsPrct >= lifeRatio) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var105: Float;
                var105 = 99999.0 * this.cd.baseFps;
                var var21: Bool;
                if (cd2.fastCheck.exists(564133888)) {
                    var21 = true;
                } else {
                    cd2._setF(564133888, var105, false);
                    var21 = false;
                }
                var127 = !var21;
            } else {
                var127 = false;
            }
        } else {
            var127 = false;
        }
        if (var127) {
            var i: tool.InventItem = tool.InventItem.fromItem("Pokecharge", null);
            Boot.ME.slowMo(1.5, 0.33, null, null);
            var gameLog: LogManager = this._level.game.log;
            var langT: GetText = Lang.t;
            var rtNeutral5468: Bool = false;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    var43 = "";
                case Consumable(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = i.getOnlyName(rtNeutral5468);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    var43 = (rtName : LocaleString).add(rtSuffix);
            }
            var var238: String = GetText.inlineL113(langT, "Utilisez ::name:: !", { _name: var43 });
            var iKind2: tool.InventItemKind = i.kind;
            var var60: h2d.Tile = switch (iKind2) {
                case Weapon(enumParam821):
                    Assets.getItem(enumParam821);
                case Active(enumParam822):
                    Assets.getItem(enumParam822);
                case Talisman(enumParam823):
                    Assets.getItem(enumParam823);
                case BagItem(enumParam824):
                    Assets.getItem(enumParam824);
                case __D_Passive:
                    null;
                case Consumable(enumParam825):
                    Assets.getItem(enumParam825);
                case PreciousLoot(enumParam826):
                    Assets.getItem(enumParam826);
                case Meta(enumParam827):
                    Assets.getItem(enumParam827);
                case Perk(enumParam828):
                    Assets.getItem(enumParam828);
                case Skin(enumParam829):
                    Assets.getItem(enumParam829);
                case Head(enumParam830):
                    Assets.getItem(enumParam830);
                case Aspect(enumParam831):
                    Assets.getItem(enumParam831);
                case BossRushStatueUnlock(enumParam832):
                    Assets.getItem(enumParam832);
            };
            gameLog.text(var238, 16777088, var60, null);
        }
        if (a.hasTag(17)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(566231040, 1.5 * this.cd.baseFps, false);
        }
        if (a.hasTag(24)) {
            var cd4: tool.Cooldown = this.cd;
            cd4._setF(568328192, 0.05 * this.cd.baseFps, false);
        }
        if (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
            this.onDirectHitFromHero(a);
        }
        this.setAffectS(49, 2.0);
        var closestHero: Entity = null;
        for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            if (h.life > 0 && !h.destroyed) {
                if (closestHero != null) {
                    if (h == null) {
                        var354 = 99999.0;
                    } else {
                        if (h == null) {
                            var356 = 99999.0;
                        } else {
                            var364 = this.cx + this.xr - (h.cx + h.xr);
                            var377 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                            var356 = var364 * var364 + var377 * var377;
                        }
                        var354 = Math.sqrt(var356);
                    }
                    if (closestHero == null) {
                        var383 = 99999.0;
                    } else {
                        if (closestHero == null) {
                            var385 = 99999.0;
                        } else {
                            var395 = this.cx + this.xr - (closestHero.cx + closestHero.xr);
                            var409 = this.cy + this.yr - 0.020833333333333332 * this.hei - (closestHero.cy + closestHero.yr - 0.020833333333333332 * closestHero.hei);
                            var385 = var395 * var395 + var409 * var409;
                        }
                        var383 = Math.sqrt(var385);
                    }
                    var414 = var354 < var383;
                } else {
                    var414 = true;
                }
            } else {
                var414 = false;
            }
            if (var414) {
                closestHero = h;
            }
        }
        if (closestHero != null) {
            this.eliteWakeUp(closestHero);
        }
        if (this.hidden) {
            this.reveal();
        }
        if (this.life <= 0) {
            var game2: pr.Game = this._level.game;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            game2.addScore(this, this._infos.score * (this.elite ? this.scoreModeEliteValue : 1));
        }
        if (a.hitResult == HitResult.Critical && this._level.game.hero != null) {
            ang = (a.dirSourceToTarget() == -1 ? 0.0 : 3.14) + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
            if (!this.disableSplatter) {
                Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + Math.random() * 5.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(ang) * 10.0, ang, 60.0 + Math.random() * 40.0);
            }
            var g: Rows.SkinRow = this._level.game.hero.getSkinInfo();
            if (g.consoleCmdId == "sklaus") {
                var audioRecv1 = this._level.lAudio;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playEventAt((cast loader1.loadCache("sfx/weapon/xmas_crit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
            } else {
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
            }
        }
        if (!this.disableSplatter) {
            var aRawFinalDmg: Float = a.rawFinalDmg;
            if (Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) >= 30) {
                Splatter.singleHeavy(this);
            } else {
                Splatter.singleLight(this);
            }
        }
        if (a.hitResult != HitResult.Critical) {
            if (a.dmgType == DamageType.Physical) {
                this._level.fx.bloodHit(a, this);
            }
            if (a.dmgType == DamageType.Bleed || a.dmgType == DamageType.BleedExplosion) {
                this._level.fx.bleed(a, this);
            }
        }
        if (this.allowHitOverlapAnims && a.hitResult == HitResult.Critical) {
            var sprLib: SpriteLib = this.spr.lib;
            var571 = 0 >= 0 && sprLib.groups.exists("breach") && (sprLib.groups.get("breach") : LibGroup).frames.length > 0;
        } else {
            var571 = false;
        }
        if (var571) {
            var anim: AnimManager = this.spr.get_anim();
            var584 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "breach");
        } else {
            var584 = false;
        }
        if (var584 && !this.cd.fastCheck.exists(580911104)) {
            this.spr.get_anim().playOverlap("breach", 1.5);
        }
        if (this.allowHitOverlapAnims && a.dmgType == DamageType.Physical && a.hitResult != HitResult.Critical) {
            var sprLib2: SpriteLib = this.spr.lib;
            var611 = 0 >= 0 && sprLib2.groups.exists("hit") && (sprLib2.groups.get("hit") : LibGroup).frames.length > 0;
        } else {
            var611 = false;
        }
        if (var611) {
            var anim2: AnimManager = this.spr.get_anim();
            var626 = !(!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "hit");
        } else {
            var626 = false;
        }
        if (var626 && !this.cd.fastCheck.exists(171966464) && !this.cd.fastCheck.exists(580911104)) {
            var cd5: tool.Cooldown = this.cd;
            var ctlRate = this.cd;
            cd5._setF(171966464, (0.2 + Math.random() * 0.09999999999999998) * ctlRate.baseFps, false);
            this.spr.get_anim().playOverlap("hit", 1.5);
        }
        if (a.source != null) {
            var aRawFinalDmg2: Float = a.rawFinalDmg;
            this.addThreat(a.source, Std.int((aRawFinalDmg2 > 0.0 ? aRawFinalDmg2 + 0.5 : (aRawFinalDmg2 < 0.0 ? aRawFinalDmg2 - 0.5 : 0.0))));
        }
        if (!a.hasTag(5)) {
            var var693: Float = Math.random() * 0.1 * this.getDiminishingFactor(8, 5, 10, null);
            this.setAffectS(9, var693);
        }
        if (a.dmgType != DamageType.Physical && a.dmgType != DamageType.PhysicalAffect) {
            var710 = false;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var710 = this._infos.props.noHitDistort != true;
        }
        if (var710) {
            this.hitDistort = 1.0;
        }
        this.checkForBreach(a);
        this._level.game.trackDmg(this.type, a.finalDmg);
        if (this.life > 0) {
            if (a.carrier != null) {
                var720 = a.carrier;
            } else {
                var720 = a.source;
            }
            if (var720 != null) {
                if (this.affects[133].length <= 0) {
                    if (this.affects[24].length <= 0 && !this.aiLocked() && !a.hasTag(4)) {
                        if (a.carrier != null) {
                            var741 = a.carrier;
                        } else {
                            var741 = a.source;
                        }
                        ang = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((var741.cy + var741.yr) * 24.0 - var741.hei * 0.5), (this.cx + this.xr) * 24.0 - (var741.cx + var741.xr) * 24.0);
                        f = this.getDiminishingFactor(65, 3, 7, null);
                        this.bdx += Math.cos(ang) * (0.03 + Math.random() * 0.010000000000000002) * f;
                    }
                }
            }
        }
        if (this.life > 0 && !this.destroyed && this.elite) {
            if (this.affects[34].length <= 0) {
                if (this.affects[35].length <= 0) {
                    if (this._level == null) {
                        var98 = null;
                    } else {
                        var98 = this._level.game.user;
                    }
                    if (var98.br_getDifficulty() >= 1) {
                        this.eliteAnger();
                    }
                }
            }
        }
        this.playDamageSounds(a);
    }

    public function canBeBreach(a: tool.atk.AttackData): Bool {
        if (this.hasSkillCharging()) {
            if (this.affects[42].length <= 0 && a.dmgType == DamageType.Physical) {
                return true;
            }
        }
        return false;
    }

    public function checkForBreach(a: tool.atk.AttackData): Void {
        if (this.canBeBreach(a)) {
            var breachResistance: Float = 0.0;
            var foundSkill: Bool = false;
            var s: OldSkill = this.getChargingOldSkill();
            if (s != null) {
                var skillInfos: Rows.MobSkillRow;
                skillInfos = this.getOldSkillInfos(s.id);
                if (skillInfos != null) {
                    breachResistance = skillInfos.breachResistance;
                }
                foundSkill = true;
            }
            var s1: tool.skill.Skill = this.getChargingNewSkill();
            if (s1 != null) {
                var skillInfos1: { var area: Array<Rows.MobRowNewSkillArea>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<Rows.MobRowNewSkillCommonEffects>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<Rows.MobNewSkillFxRow>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Rows.MobRowNewSkillProjectile>; var props: Rows.MobSkillRowProps; var sfx: Array<Rows.MobRowNewSkillSfx>; var triggerFlags: Int; };
                skillInfos1 = this.getSkillInfos(s1.id);
                if (skillInfos1 != null) {
                    breachResistance = skillInfos1.breachResistance;
                }
                foundSkill = true;
            }
            if (!foundSkill) {
                tool.log.LogUtils.logError("Cant get charging skill", cast { fileName: "src/en/Mob.hx", lineNumber: 2588, className: "en.Mob", methodName: "checkForBreach" });
                return;
            }
            var m: Mob = this;
            var breachDamage2: Float = m.breachDamage;
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var var32: Int = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0)));
            var var35: Float = 1.0 + a.breachBonus;
            m.breachDamage = breachDamage2 + var32 * (var35 < 0.0 ? 0.0 : (var35 > 10.0 ? 10.0 : var35)) * (this.elite ? 0.08 : 1.0 - breachResistance);
            if (this.breachDamage >= this.breachDamageThreshold) {
                this.breachDamage -= this.breachDamageThreshold;
                this.onBreach(a);
            }
        }
    }

    public function playDamageSounds(a: tool.atk.AttackData): Void {
        if (this.life <= 0) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_zmb_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            var dotCd: Float = 0.25;
            var var44: Int = Type.enumIndex(a.dmgType);
            var snd: hxd.res.Sound;
            switch (var44) {
                case 2, 11:
                    if (!this.cd._hasSetF(583008256, dotCd * this.cd.baseFps, false)) {
                        snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_blood.wav", hxd.res.Sound); }) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                case 3:
                    if (!this.cd._hasSetF(585105408, dotCd * this.cd.baseFps, false)) {
                        snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_poison.wav", hxd.res.Sound); }) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                case 5:
                    if (!this.cd._hasSetF(587202560, dotCd * this.cd.baseFps, false)) {
                        snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/hit_fire.wav", hxd.res.Sound); }) : hxd.res.Sound);
                    } else {
                        snd = null;
                    }
                default:
                    snd = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_zmb_dmg.wav", hxd.res.Sound); }) : hxd.res.Sound);
            }
            if (snd != null) {
                this._level.lAudio.playEventAt(snd, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
            }
        }
    }

    public function onDirectHitFromHero(a: tool.atk.AttackData): Void {
        this.cd._setF(570425344,1.5*this.cd.baseFps,false); if(!a.hasTag(13)) this.cd._setF(572522496,1.5*this.cd.baseFps,false);
        var hero: en.Hero = (cast a.source : en.Hero);
        if (hero == null || hero.life <= 0 || hero.destroyed) {
            return;
        }
        var inf: Rows.ItemRow2;
        if (hero.inventory.hasItem("P_AmmoOnHit")) {
            inf = Data.item.byId.get("P_AmmoOnHit");
            var n: Null<Int> = inf.props.count;
            while (cast(n,Int)>0 && en.loot.Ammo.dropFromEntity(this,1,false)) {
                var a1: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(null, Const.scaleHeroValueToTier(inf.props.power, hero.getRelevantPerkTier(inf.id)), null);
                a1.dmgType = DamageType.ExtraDamage;
                tool.atk.AttackUtils.hit(a1, this);
                n--;
            }
        }
        if (!hero.inventory.hasItem("P_Health")) {
            if (hero.life < hero.maxLife && hero.inventory.hasItem("P_DodgeHeal")) {
                if (hero.affects[41].length > 0) {
                    inf = Data.item.byId.get("P_DodgeHeal");
                    var propsPrct: Null<Float> = inf.props.prct;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    var var203: Float;
                    if (propsPrct == null) {
                        var203 = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(propsPrct);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                var203 = cast(propsPrct, Float);
                            case TBool:
                                var203 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = cast cast propsPrct;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        var203 = trR1_var15[0];
                                    } else {
                                        var trR1_var41: Float = trR1_var15[0];
                                        var trR1_var19: Float;
                                        if (trR1_var2 == null) {
                                            trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var51;
                                            trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR1_var63: Float = trR1_var41 * trR1_var19;
                                        var203 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        var203 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            var203 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            var203 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                var203 = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                            default:
                                var203 = 0.0;
                        }
                    }
                    var pct = Const.scaleValueToTier(var203, hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                    var aBaseDmg: Dynamic = a.baseDmg;
                    var rpUnused1:libs.Rand = null;
                    var var303:Float;
                    if(aBaseDmg==null) var303=0.; else switch(Type.typeof(aBaseDmg)){
                        case TInt,TFloat: var303 = cast(aBaseDmg,Float);
                        case TBool: var303 = cast(aBaseDmg,Bool) == true ? 1.0:0.0;
                        case TClass(Array):
                            var vals:Array<Float>=aBaseDmg;
                            var303= vals.length==1 ? vals[0] : (vals[0]+vals[1])*0.5;
                        case TClass(String):
                            var303=cast(Std.parseInt("0x"+(aBaseDmg==null?null:Std.string(aBaseDmg)).substr(1,999)),Int);
                        default: var303=0.;
                    }
                    var dmg=var303*(a.hitResult==HitResult.Critical?a.critMul:1.0);
                    var cap=cast(inf.commonProps.scaledValueCap,Float);
                    var var342= cap < pct ? cap : pct;
                    pct = var342 * dmg;
                    var var346: Float = this._level.game.hero.maxLife * pct;
                    var var351: Int;
                    if (var346 > 0.0) {
                        var var349: Int = Std.int(var346 + 0.5);
                        var351 = (var349 < var346 ? var349 + 1 : var349);
                    } else {
                        if (var346 < 0.0) {
                            var var355: Int = Std.int(var346 - 0.5);
                            var351 = (var355 < var346 ? var355 + 1 : var355);
                        } else {
                            var351 = 0;
                        }
                    }
                    new pow.Heal(hero, var351, cast 1, 0.2);
                }
            }
            if (hero.life < hero.maxLife && hero.inventory.hasItem("P_SpeedHeal") && hero.hasAnySpeedBuff()) {
                inf = Data.item.byId.get("P_SpeedHeal");
                var propsPrct2: Null<Float> = inf.props.prct;
                var trR1_var2: libs.Rand = null;
                var trR1_var3: Bool = false;
                var var379: Float;
                if (propsPrct2 == null) {
                    var379 = 0.0;
                } else {
                    var trR1_typeof2: Type.ValueType = Type.typeof(propsPrct2);
                    switch (trR1_typeof2) {
                        case TInt, TFloat:
                            var379 = cast(propsPrct2, Float);
                        case TBool:
                            var379 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR1_var15: Array<Float> = cast cast propsPrct2;
                            if (trR1_var15.length == 1) {
                                if (trR1_var3 || Cdb.NO_RANDOM) {
                                    var379 = trR1_var15[0];
                                } else {
                                    var trR1_var41: Float = trR1_var15[0];
                                    var trR1_var19: Float;
                                    if (trR1_var2 == null) {
                                        trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var51;
                                        trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR1_var63: Float = trR1_var41 * trR1_var19;
                                    var379 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                }
                            } else {
                                if (trR1_var3) {
                                    var379 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                } else {
                                    if (trR1_var2 == null) {
                                        var trR1_var94: Float = trR1_var15[0];
                                        var trR1_var100: Float = trR1_var15[1];
                                        var379 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                    } else {
                                        var trR1_var110: Float = trR1_var15[0];
                                        var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var118;
                                        var379 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            var379 = cast(Std.parseInt("0x" + (propsPrct2 == null ? null : Std.string(propsPrct2)).substr(1, 999)), Int);
                        default:
                            var379 = 0.0;
                    }
                }
                var pct = Const.scaleValueToTier(var379, hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                var aBaseDmg2: Dynamic = a.baseDmg;
                var rpUnused2:libs.Rand = null;
                var var498:Float;
                if(aBaseDmg2==null) var498=0.; else switch(Type.typeof(aBaseDmg2)){
                    case TInt,TFloat: var498 = cast(aBaseDmg2,Float);
                    case TBool: var498 = cast(aBaseDmg2,Bool) == true ? 1.0:0.0;
                    case TClass(Array):
                        var vals:Array<Float>=aBaseDmg2;
                        var498= vals.length==1 ? vals[0] : (vals[0]+vals[1])*0.5;
                    case TClass(String):
                        var498=cast(Std.parseInt("0x"+(aBaseDmg2==null?null:Std.string(aBaseDmg2)).substr(1,999)),Int);
                    default: var498=0.;
                }
                var dmg=var498*(a.hitResult==HitResult.Critical?a.critMul:1.0);
                var cap=cast(inf.commonProps.scaledValueCap,Float);
                var var539= cap < pct ? cap : pct;
                pct = var539 * dmg;
                var var546: Float = this._level.game.hero.maxLife * pct;
                var var554: Int;
                if (var546 > 0.0) {
                    var var550: Int = Std.int(var546 + 0.5);
                    var554 = (var550 < var546 ? var550 + 1 : var550);
                } else {
                    if (var546 < 0.0) {
                        var var558: Int = Std.int(var546 - 0.5);
                        var554 = (var558 < var546 ? var558 + 1 : var558);
                    } else {
                        var554 = 0;
                    }
                }
                new pow.Heal(hero, var554, cast 1, 0.2);
            }
            if (hero.life < hero.maxLife && hero.inventory.hasItem("ASP_BloodDrinker")) {
                if (this.affects[89].length > 0) {
                    inf = Data.item.byId.get("ASP_BloodDrinker");
                    var propsPrct3: Null<Float> = inf.props.prct;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    var pct:Float;
                    if (propsPrct3 == null) {
                        pct = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(propsPrct3);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                pct = cast(propsPrct3, Float);
                            case TBool:
                                pct = (cast(propsPrct3, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = cast cast propsPrct3;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        pct = trR1_var15[0];
                                    } else {
                                        var trR1_var41: Float = trR1_var15[0];
                                        var trR1_var19: Float;
                                        if (trR1_var2 == null) {
                                            trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var51;
                                            trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR1_var63: Float = trR1_var41 * trR1_var19;
                                        pct = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        pct = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            pct = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            pct = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                pct = cast(Std.parseInt("0x" + (propsPrct3 == null ? null : Std.string(propsPrct3)).substr(1, 999)), Int);
                            default:
                                pct = 0.0;
                        }
                    }
                    var                 var5 = this._level.game.hero.maxLife * pct;
                    var var713: Int;
                    if (var5 > 0.0) {
                        var var709: Int = Std.int(var5 + 0.5);
                        var713 = (var709 < var5 ? var709 + 1 : var709);
                    } else {
                        if (var5 < 0.0) {
                            var var717: Int = Std.int(var5 - 0.5);
                            var713 = (var717 < var5 ? var717 + 1 : var717);
                        } else {
                            var713 = 0;
                        }
                    }
                    new pow.Heal(hero, var713, 0.1, 0.1);
                }
            }
        }
        if (hero.inventory.hasItem("P_ManyMobsAround")) {
            inf = Data.item.byId.get("P_ManyMobsAround");
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            var         var5 = Const.scaleHeroValueToTier(inf.props.duration, this._level.game.hero.getRelevantPerkTier(inf.id));
            var d: Float = (commonPropsScaledValueCap < var5 ? commonPropsScaledValueCap : var5);
            d = d * (0.2 + 0.8*this.getDiminishingFactor(10,2,15,null)); this.setAffectS(133,d,inf.props.count,null);
        }
        if (this._team == this._level.teamMob && hero.life > 0 && !hero.destroyed && hero.inventory.hasItem("P_DmgKill")) {
            inf = Data.item.byId.get("P_DmgKill");
            this._level.game.hero.setAffectS(132, cast(inf.props.duration, Float), cast 1, null);
            this._level.game.hero.resetAllAffectToTime(132, cast(inf.props.duration, Float));
            var count: Int = this._level.game.hero.countAffect(132);
            inf = Data.item.byId.get("P_DmgKill");
            var var810: Float = (cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * this._level.game.hero.getRelevantPerkTier("P_DmgKill")) * count;
            var gameHud: HUD = this._level.game.hud;
            if (count == 0) {
                gameHud.comboCount.reset();
            } else {
                gameHud.comboCount.setValue(count, 1.0 + var810);
            }
            if (count % 10 == 0) {
                var lAudio2: LevelAudio = this._level.lAudio;
                var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/perk_combo_hit10.wav", hxd.res.Sound); }) : hxd.res.Sound);
                var gameHero2: en.Hero = this._level.game.hero;
                var gameHero: en.Hero = this._level.game.hero;
                lAudio2.playEventAt(loadCache2, (gameHero2.cx + gameHero2.xr) * 24.0, (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5, null, null, null);
            } else {
                var lAudio3: LevelAudio = this._level.lAudio;
                var loadCache3: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/perk_combo_hit.wav", hxd.res.Sound); }) : hxd.res.Sound);
                var gameHero3: en.Hero = this._level.game.hero;
                var gameHero4: en.Hero = this._level.game.hero;
                var var864: Float = (count - 1) * 0.5;
                lAudio3.playEventAt(loadCache3, (gameHero3.cx + gameHero3.xr) * 24.0, (gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5, 1.0, 1.0 + (var864 < 0.0 ? 0.0 : (var864 > 12.0 ? 12.0 : var864)), null);
            }
        }
        if ((this.life <= 0 || this.destroyed) && !this.isTrashMob() && this.cd.fastCheck.exists(574619648) && a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.BaseballBat) && !this._level.game.user.itemMeta.hasRevealedItem("HotlineMiamiChicken") && !this._level.game.hero.hasBlueprint("HotlineMiamiChicken")) {
            this._level.game.user.itemMeta.unlockItem("HotlineMiamiChicken");
            this._level.game.log.blueprint("HotlineMiamiChicken", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
            var gameHero5: en.Hero = this._level.game.hero;
            var gameHero6: en.Hero = this._level.game.hero;
            this._level.fx.dust((gameHero5.cx + gameHero5.xr) * 24.0, (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5, 48.0, 60, 10027008);
            var var956: Null<Float> = 0.3;
            var var958: Null<Float> = 1.5;
            if (var958 == null) {
                var958 = 0.1;
            }
            if (var956 == null) {
                var956 = 0.35;
            }
            this._level.fx.customMask(10027008, cast(var956, Float), 0.04, cast(var958, Float), cast(var958, Float) * 1.5, null);
            var var972: pr.Level = this._level;
            var var976: Float = (this.cx + this.xr)*24.0;
            var var981: Float = Math.random() * 10.0;
            var var991: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var996: Float = -10.0 + Math.random() * 20.0;
            var var999: Float = Math.PI * 2.0;
            Splatter.directionalLarge(var972, var976 + var981, var991 + var996, Math.random() * var999, 150.0 + Math.random() * 100.0);
            var var88: pr.Level = this._level;
            var var1008: Float = (this.cx + this.xr)*24.0;
            var var1013: Float = Math.random() * 10.0;
            var var1023: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var1028: Float = -10.0 + Math.random() * 20.0;
            var var1032: Float = Math.PI * 2.0;
            Splatter.directionalLarge(var88, var1008 + var1013, var1023 + var1028, Math.random() * var1032, 150.0 + Math.random() * 100.0);
            var var93: pr.Level = this._level;
            var var1040: Float = (this.cx + this.xr)*24.0;
            var var1045: Float = Math.random() * 10.0;
            var var1055: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var1060: Float = -10.0 + Math.random() * 20.0;
            var var1064: Float = Math.PI * 2.0;
            Splatter.directionalLarge(var93, var1040 + var1045, var1055 + var1060, Math.random() * var1064, 150.0 + Math.random() * 100.0);
            var var99: pr.Level = this._level;
            var var1072: Float = (this.cx + this.xr)*24.0;
            var var1077: Float = Math.random() * 10.0;
            var var1087: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var1092: Float = -10.0 + Math.random() * 20.0;
            var var1096: Float = Math.PI * 2.0;
            Splatter.directionalLarge(var99, var1072 + var1077, var1087 + var1092, Math.random() * var1096, 150.0 + Math.random() * 100.0);
            var var105: pr.Level = this._level;
            var var1104: Float = (this.cx + this.xr)*24.0;
            var var1109: Float = Math.random() * 10.0;
            var var1119: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var1124: Float = -10.0 + Math.random() * 20.0;
            var var1128: Float = Math.PI * 2.0;
            Splatter.directionalLarge(var105, var1104 + var1109, var1119 + var1124, Math.random() * var1128, 150.0 + Math.random() * 100.0);
            var var111: pr.Level = this._level;
            var var1136: Float = (this.cx + this.xr)*24.0;
            var var1141: Float = Math.random() * 10.0;
            var var1151: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var1156: Float = -10.0 + Math.random() * 20.0;
            var var1160: Float = Math.PI * 2.0;
            Splatter.directionalLarge(var111, var1136 + var1141, var1151 + var1156, Math.random() * var1160, 150.0 + Math.random() * 100.0);
            Splatter.explosion(this);
        }
    }

    public function onBreach(a: tool.atk.AttackData): Void {
        this.interruptSkills();
        this.bump(0.0, -0.2, null);
        this.spr.get_anim().stopWithStateAnims();
        this.setAffectS(8, this.breachStunDuration);
        this._level.fx.breach(a);
        var sprLib: SpriteLib = this.spr.lib;
        if (0 >= 0 && sprLib.groups.exists("breach") && (sprLib.groups.get("breach") : LibGroup).frames.length > 0) {
            var play2: AnimManager = this.spr.get_anim().play("breach", null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = 1.25;
            }
        }
        Boot.ME.slowMo(0.05, 0.3, null, null);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (!this.isUnconscious() && Std.is(e, en.Hero) && e.life > 0 && !e.destroyed && e._targetable && super.isOpponent(e)) {
            if (e.affects[48].length <= 0 && e.hasRepelling) {
                var var112: Bool;
                if (!this.cd.fastCheck.exists(591396864) && !e.cd.fastCheck.exists(69206016) && !this.cd.fastCheck.exists(69206016)) {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var112 = this._infos.props.noContactAttack != true;
                } else {
                    var112 = false;
                }
                if (var112 && !this._level.game.hasCinematic() && e.get_weight() * e.getAdjustedWeightFactor(this) < 99999.0) {
                    this.cd._setS(591396864, (0.6 + Math.random() * 0.20000000000000007), false);
                    this.contactAttack(e);
                    this.attackeds.set(e.__uid, true);
                    this.addThreat(e, this.threatTouchIncrementStep, this.threatTouchMaxScore);
                }
            }
        }
        var atk: tool.atk.AttackData;
        if (this.cd.fastCheck.exists(593494016) && Math.abs(this.bdx) > 0.1 && !e.cd._hasSetF(593494016, 0.5 * e.cd.baseFps, false)) {
            if (this.bdx * (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) > 0.0 && Std.is(e, en.Mob)) {
                atk = tool.atk.AttackUtils.createFromHero(null, super.getHighestAffectValue(104), null);
                atk.addTag(2);
                atk.critMul = 1.0;
                tool.atk.AttackUtils.hit(atk, this);
                e.setAffectS(74, 0.1);
                e.setAffectS(104, 0.66, super.getHighestAffectValue(104), null);
                e.bump(this.bdx, -0.2, null);
            }
        }
        if (this.affects[105].length > 0 && Math.abs(this.bdx) > 0.1) {
            if (this.bdx * (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) > 0.0 && Std.is(e, en.Mob)) {
                var bumpDir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                atk = tool.atk.AttackUtils.createFromHero(null, super.getHighestAffectValue(105), null);
                atk.addTag(2);
                atk.critMul = 1.0;
                for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    var var301: Bool;
                    if (m != this && m != e && !m.isOutOfGame) {
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var268: Float;
                        var268 = (eCx2 + e.xr) * 24.0;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var274: Float;
                        var274 = (eCy2 + e.yr) * 24.0;
                        var eHei: Float;
                        eHei = e.hei;
                        var var278: Float;
                        var278 = var274 - e.hei * 0.5;
                        var mCx: Int;
                        mCx = m.cx;
                        var mCx2: Float;
                        mCx2 = m.cx;
                        var mXr: Float;
                        mXr = m.xr;
                        var var284: Float;
                        var284 = (mCx2 + m.xr) * 24.0;
                        var mCy: Int;
                        mCy = m.cy;
                        var mCy2: Float;
                        mCy2 = m.cy;
                        var mYr: Float;
                        mYr = m.yr;
                        var var289: Float;
                        var289 = (mCy2 + m.yr) * 24.0;
                        var mHei: Float;
                        mHei = m.hei;
                        var var291: Float;
                        var291 = m.hei * 0.5;
                        var301 = Math.sqrt((var268 - var284) * (var268 - var284) + (var278 - (var289 - var291)) * (var278 - (var289 - var291))) < 48.0;
                    } else {
                        var301 = false;
                    }
                    var var333: Bool;
                    if (var301) {
                        var var49: Bool;
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = e;
                        var tr0_var13: Bool;
                        if (Std.is(m, en.inter.Door) || Std.is(m, en.active.EtheralDoorSocle)) {
                            if (e._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = e._level.map;
                            }
                            var tr0_eCx: Int = m.cx;
                            var tr0_eCy: Int = m.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            var333 = e.sightCheckCase(m.cx - 1, m.cy, (null : Null<Int>)) || e.sightCheckCase(m.cx + 1, m.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((m.cx + m.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((m.cy + m.yr) * 24.0 - m.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if ((e : Entity)._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = (e : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((e : Entity)._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = (e : Entity)._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    if ((e : Entity)._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = (e : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((e : Entity)._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = (e : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((e : Entity)._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = (e : Entity)._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        if ((e : Entity)._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = (e : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    var333 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    var333 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? e.isPositionEmptyWithoutOneWay : e.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    var333 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    var333 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        var333 = false;
                    }
                    if (var333) {
                        tool.atk.AttackUtils.hit(atk, m);
                        m.bump(bumpDir * 0.2, 0.0, null);
                        m.setAffectS(8, 0.2);
                    }
                }
                tool.atk.AttackUtils.hit(atk, e);
                tool.atk.AttackUtils.hit(atk, this);
                e.bump(bumpDir * 0.4, 0.0, null);
                e.setAffectS(8, 0.2);
                super.cancelVelocities();
                this.bump(bumpDir * 0.2, 0.0, null);
                this.setAffectS(8, 0.3);
                super.removeAllAffects(105);
            }
        }
    }

    public function getThawDiminishingFactor(): Float {
        return this.getDiminishingFactor(66, this.thawMinDiminushingFactor, this.thawMaxDiminushingFactor, null);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (isActive && x == 35) {
            super.removeAllAffects(33);
        }
        if (isActive && (x == 8 || x == 15 || x == 23 || x == 46)) {
            this.eliteWakeUp(null);
        }
        if (isActive && (x == 8 || x == 15 || x == 23 || x == 46)) {
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.move.stop();
            if (this.get_mvWalk() != null) {
                this.get_mvWalk().cancelJump();
            }
        }
        if (x == 8 && isActive && !pr.Game.ME.hasCinematic()) {
            this.spr.get_anim().stopWithStateAnims();
        }
        if (x == 23) {
            if (isActive) {
                if (this.delayedVolte != null) {
                    this.onDelayedVolteCancel();
                    this.delayedVolte = null;
                }
            } else {
                if (this.life > 0) {
                    var f = this.getThawDiminishingFactor();
                    if (f <= 0.0 || this.getAffectResist(133) >= 1.0) {
                        super.popText(GetText.inlineL113(Lang.t, "Résiste", null), 2651298);
                    } else {
                        super.popText(GetText.inlineL113(Lang.t, "Ralenti", null), 6860505);
                    }
                    this.setAffectS(133, f * 1.2 * cast(super.hasReceivedAffix("LongThaw") ? (cast Data.affix.byId.get("LongThaw") : Rows.AffixRow).props.power : 1, Int), cast 1, null);
                    this.setAffectS(8, f * 0.6);
                    var var102: Bool;
                    if (super.hasReceivedAffix("IceBleed") && this._level.game.hero != null) {
                        var gameHero: en.Hero;
                        gameHero = this._level.game.hero;
                        var102 = gameHero.life > 0 && !gameHero.destroyed;
                    } else {
                        var102 = false;
                    }
                    if (var102) {
                        var inf: Rows.AffixRow;
                        inf = Data.affix.byId.get("IceBleed");
                        var gameHero2: en.Hero;
                        gameHero2 = this._level.game.hero;
                        var brutalityTier2: Int;
                        brutalityTier2 = gameHero2.brutalityTier;
                        var survivalTier2: Int;
                        survivalTier2 = gameHero2.survivalTier;
                        var tacticTier2: Int;
                        tacticTier2 = gameHero2.tacticTier;
                        var var36: Int = (tacticTier2 < survivalTier2 ? survivalTier2 : tacticTier2);
                        this.setAffectS(89, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (var36 < brutalityTier2 ? brutalityTier2 : var36)), null);
                    }
                }
            }
        }
        if (x == 133 && isActive && super.hasReceivedAffix("ThawArea")) {
            var r: Null<Float> = (cast Data.affix.byId.get("ThawArea") : Rows.AffixRow).props.radius;
            this._level.fx.frostNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(r, Float) * 24.0, null);
            for (e in this._team.members) {
                var var176: Bool;
                if (e != this && Std.is(e, en.Mob) && e.canBeHitBy(this) && e.life > 0 && !e.destroyed) {
                    var var151: Float;
                    if (e == null) {
                        var151 = 99999.0;
                    } else {
                        var var152: Float;
                        if (e == null) {
                            var152 = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var var159: Float;
                            var159 = this.cx + this.xr - (e.cx + e.xr);
                            var var172: Float;
                            var172 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                            var152 = var159 * var159 + var172 * var172;
                        }
                        var151 = Math.sqrt(var152);
                    }
                    var176 = var151 <= cast(r, Float);
                } else {
                    var176 = false;
                }
                if (var176) {
                    var f = this.getThawDiminishingFactor();
                    if (f <= 0.0 || this.getAffectResist(133) >= 1.0) {
                        e.popText(GetText.inlineL113(Lang.t, "Résiste", null), 2651298);
                    } else {
                        e.popText(GetText.inlineL113(Lang.t, "Ralenti", null), 6860505);
                    }
                    e.setAffectS(133, f * 1.7 * cast(super.hasReceivedAffix("LongThaw") ? (cast Data.affix.byId.get("LongThaw") : Rows.AffixRow).props.power : 1, Int), cast 1, null);
                }
            }
        }
    }


    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (super.hasReceivedAffix("DoubleStack") && (x == 90 || x == 88 || x == 89 || x == 128 || x == 119)) {
            super.removeAllReceivedAffix("DoubleStack");
            this.setAffectS(x, sec, val, ignoreResist);
        }
        var f: Float;
        if (x == 133) {
            if (this.affects[23].length <= 0 && val > 0.0 && sec > 0.0) {
                sec *= this.getThawDiminishingFactor();
            }
        }
        if (x == 46 && sec > 0.0 && !cast(ignoreResist, Bool) && this.life > 0) {
            f = this.getDiminishingFactor(75, 1, 4, this.diminishingReturnFallOff * 1.3);
            if (0.0 >= f || this.getAffectResist(46) >= 1.0) {
                super.popText(GetText.inlineL113(Lang.t, "Résiste", null), 10066329);
            }
            sec *= f;
        }
        super.setAffectS(x, sec, val, ignoreResist);
        if (x != 90 && x != 88 && x != 89 && x != 91) {
            if (x == 119) {
                if ((this.getAffectResist(90) >= 1.0 || this.getAffectResist(89) >= 1.0) && !this.cd._hasSetF(16777216, this.cd.baseFps, false)) {
                    super.popText(GetText.inlineL113(Lang.t, "Résiste", null), 2651298);
                }
            }
        } else {
            if (this.getAffectResist(x) >= 1.0 && !this.cd._hasSetF(16777216, this.cd.baseFps, false)) {
                super.popText(GetText.inlineL113(Lang.t, "Résiste", null), 2651298);
            }
        }
        if (x == 137) {
            if (this.affects[88].length > 0) {
                this._level.fx.fireWatered(this);
                super.removeAllAffects(88);
            }
        }
        if (x == 131 && super.countAffect(131) >= 5) {
            Achievements.setAchievement(EAchievement.FEAT_BIBLE_MULTI_HIT);
        }
        if (x == 89 && super.countAffect(89) >= this.bleedMaxStack) {
            this.bleedStackExplosion();
        }
        if (x == 133 && super.countAffect(133) >= this.thawMaxStacks) {
            this.thawStackExplosion();
        }
    }

    public function thawStackExplosion(): Void {
        super.removeAllAffects(133);
        var range: Float = cast 4;
        Bresenham.iterateDisc(this.cx, this.cy, Std.int(range), function(x: Int, y: Int) {
        var var10: LevelMap;
        var var51: Bool;
        var var4: LevelMap = (this._level == null ? null : this._level.map);
        if (var4.hasColl(x, y + 1)) {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var51 = !(var10.hasColl(x, y));
        } else {
            var51 = false;
        }
        if (var51 && this.sightCheckCase(x, y, (null : Null<Bool>), null)) {
            this._level.addTickAreaAffectS(x, y, 92, cast 1, 0.0);
        }
    });
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 8747717);
        this.setAffectS(23, (cast 1) * this.getDiminishingFactor(76, 1, 3, null));
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, range * 24.0 * 1.3, cast 1, 1.5, null);
        this._level.viewport.shakeS(0.2, 0.2, 0.2);
        Boot.ME.slowMo(0.05, 0.3, null, null);
    }

    public function bleedStackExplosion(): Void {
        var totalDamage: Float = 0.0;
        for (p in (cast this.affects[89] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
            totalDamage += p.val * (p.t / 60.0);
        }
        var atk: tool.atk.AttackData = (this._team == this._level.teamMob ? tool.atk.AttackUtils.createFromHero(null, totalDamage, null) : tool.atk.AttackUtils.createFromMob(null, totalDamage, null));
        atk.addTag(7);
        atk.addTag(8);
        atk.addTag(9);
        atk.removeTag(5);
        atk.breachBonus = -1.0;
        atk.dmgType = DamageType.BleedExplosion;
        tool.atk.AttackUtils.hit(atk, this);
        super.removeAllAffects(89);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 11141120, 60.0, 2.5, 1.5, null);
        this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 1);
        this._level.fx.bloodHitFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -1);
        if (!this.disableSplatter) {
            Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + (5.0 + Math.random() * 5.0), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (5.0 + Math.random() * 5.0), -(0.3 + Math.random() * 0.8999999999999999), 100.0 + Math.random() * 50.0);
            Splatter.directionalThin(this._level, (this.cx + this.xr) * 24.0 + (5.0 + Math.random() * 5.0), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (5.0 + Math.random() * 5.0), -(1.7 + Math.random() * 1.3), 100.0 + Math.random() * 50.0);
            Splatter.explosion(this);
        }
        this._level.fx.bloodNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius * 1.2);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventOn((cast loader.loadCache("sfx/enm/hit_blood_stack.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
    }

    public function interruptRunningEliteSkills(): Void {
        if (this.eSpecialAtkInterrupt != null) {
            this.eSpecialAtkInterrupt();
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(62914560, this.cd.baseFps, false);

    }

    public function interruptSkills(): Void {
        ui.Console.ME.flags.exists("aggTel");
        for (s in this.oldSkills) {
            s.interrupt();
        }
        for (s1 in this.skills) {
            s1.interrupt();
        }
    }

    public function contactAttack(e: Entity): Void {
        var adjustedWeightFactor: Float = this.getAdjustedWeightFactor(e);
        var pow_: Float = (adjustedWeightFactor > 1.0 ? 1.0 : adjustedWeightFactor);
        var eCd: tool.Cooldown = e.cd;
        eCd._setF(69206016, 0.3 * e.cd.baseFps, false);
        var var55: Float = (0.3 + Math.random() * 0.04999999999999999) * ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) * pow_;
        e.bump(var55, 0.0, null);
    }

    public function getAnimSpeed(): Float {
        var oldSkill: OldSkill = this.getChargingOldSkill();
        if (oldSkill != null) {
            return 0.5 * oldSkill.getCastSpeed();
        }
        var newSkill: tool.skill.Skill = this.getChargingNewSkill();
        if (newSkill != null) {
            return 0.5 * newSkill.getCastSpeed();
        }
        var var17: Float = 0.5;
        var var21: Float;
        if (!this.spr.get_anim().hasOverlapAnim()) {
            if (this.affects[133].length > 0) {
                var21 = this.get_slowFactor();
            } else {
                var21 = 1.0;
            }
        } else {
            var21 = 1.0;
        }
        return var17 * var21 * (this.affects[24].length > 0 ? 0.05 : 1.0);
    }

    public override function postUpdate(): Void {
        if (this.affects[48].length > 0 && !this.invisibilitySuspended()) {
            var var8: Float = (pr.Game.ME.hero != null && pr.Game.ME.hero.inventory.hasEquipedAffix("SeeInvisible") ? 0.5 : 0.0);
            @:bypassAccessor this.invisibilityAlpha = (var8 < 0.0 ? 0.0 : (var8 > 1.0 ? 1.0 : var8));
        } else {
            @:bypassAccessor this.invisibilityAlpha = 1.0;
        }
        if (this.affects[48].length > 0 && this.invisibilitySuspended()) {
            @:bypassAccessor this.invisibilityAlpha = 0.68;
        }
        super.postUpdate();
        this.spr.get_anim().genSpeed = this.getAnimSpeed();
        var slowed: Bool = (this.affects[133].length > 0 || this.affects[24].length > 0) && !this.cd._hasSetS(497025024, 0.1, false);
        if (slowed) {
            this._level.fx.slowedDown(this, 16511628);
        }
        var caged: Bool = this.affects[33].length > 0 && !this.cd._hasSetS(499122176, 0.06, false);
        if (caged) {
            this._level.fx.eliteCage(this, null);
        }
        var var286: Bool = this.elite && this.affects[33].length <= 0 && !this.cd._hasSetS(501219328, 0.06, false);
        if (var286) {
            if (this.affects[48].length <= 0) {
                this._level.fx.elite(this, this.affects[34].length > 0);
            }
        }
        var var30: Bool;
        if (this.parent != null) {
            var parent4: Entity = this.parent;
            var30 = parent4.life > 0 && !parent4.destroyed;
        } else {
            var30 = false;
        }
        var var350: Bool = var30 && Std.is(this.parent, en.mob.Necromant) && this.affects[79].length > 0 && !this.cd._hasSetS(503316480, 0.4, false);
        if (var350) {
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
            var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
            var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
            var rad: ((Float) -> Float) = MLib.toRad;
            var rtParticlePow = Math.pow;
            var mod: ((Float, Float) -> Float) = MLib.sMod;
            var min: ((Float, Float) -> Float) = MLib.fmin;
            var max: ((Float, Float) -> Float) = MLib.fmax;
            var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
            var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
            var isNaN: ((Float) -> Bool) = Math.isNaN;
            var isEven: ((Int) -> Bool) = MLib.isEven;
            var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
            var int: ((Int) -> Int) = (v) -> v;
            var imin: ((Int, Int) -> Int) = MLib.min;
            var floor: ((Float) -> Int) = MLib.floor;
            var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
            var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
            var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
            var deg: ((Float) -> Float) = MLib.toDeg;
            var cos: ((Float) -> Float) = Math.cos;
            var fx2: Fx = this._level.fx;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var parent2: en.mob.Necromant = (cast this.parent : en.mob.Necromant);
            if (parent2._infos == null) {
                parent2._infos = Data.mob.byId.get(parent2.type);
            }
            var glowOuterColor2: Null<Int> = parent2._infos.glowOuterColor;
            var parent3: en.mob.Necromant = (cast this.parent : en.mob.Necromant);
            if (parent3._infos == null) {
                parent3._infos = Data.mob.byId.get(parent3.type);
            }
            var glowInnerColor2: Null<Int> = parent3._infos.glowInnerColor;
            var necromant: Entity = this.parent;
            var ftime: Float = pr.Game.ME.ftime;
            var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
            var ceil: ((Float) -> Int) = MLib.ceil;
            var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
            var atan2: ((Float, Float) -> Float) = Math.atan2;
            var abs: ((Float) -> Float) = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            var fx: Fx = fx2;
            var _assetsTile: tool.FxTileCache = assetsFxTile;
            var colorStart: Null<Int> = glowOuterColor2;
            var colorEnd: Null<Int> = glowInnerColor2;
            var offset: Int = (necromant.dir > 0 ? 48 : -48);
            var fromX: Float = (necromant.cx + necromant.xr) * 24.0 + offset;
            var fromY: Float = (necromant.cy + necromant.yr) * 24.0 - necromant.hei * 0.5;
            var target: en.Mob = this;
            var targetX: Float = (target.cx + target.xr) * 24.0;
            var targetY: Float = (target.cy + target.yr) * 24.0 - target.hei * 0.5;
            var ConstGRID: Int = 24;
            var a: Float = atan2(targetY - fromY, targetX - fromX);
            fromX += cos(a) * 25.0;
            fromY += sin(a) * 25.0;
            var d: Float = sqrt(dist(targetX - fromX, targetY - fromY));
            var var408: Float = rnd(1.0, 3.0);
            var step: Float = ConstGRID * var408;
            var lx: Float = fromX;
            var ly: Float = fromY;
            var n: Int = ceil(d / step);
            for (i in 0...n) {
                var offX: Float = (i != 0 && i != n - 1 ? rnd(2.0, 4.0, true) : 0.0);
                var offY: Float = (i != 0 && i != n - 1 ? rnd(2.0, 4.0, true) : 0.0);
                var x: Float = fromX + cos(a) * d * ((1 + i) / n) + offX;
                var y: Float = fromY + sin(a) * d * ((1 + i) / n) + offY;
                for (j in 0...5) {
                    var ang: Float = atan2(ly - y, lx - x);
                    var p: HParticle = fx.allocTop(_assetsTile._fxLongLine[Std.random(_assetsTile._fxLongLine.length)], x + rnd(0.0, 1.0, true), y + rnd(0.0, 1.0, true), (null : { var __alloc: Int; }));
                    var c: Int = lerpColor(cast(colorStart, Int), cast(colorEnd, Int), clamp(i / n + 0.5, 0.0, 1.0));
                    p.colorize(c);
                    p.setFadeS(rnd(0.6, 0.8) * (1.0 - i / n), 0.1 * j, 0.2 + 0.1 * j);
                    var pT: h2d.Tile = p.t;
                    pT.dx = -Std.int(0.08 * pT.width);
                    pT.dy = -Std.int(0.5 * pT.height);
                    p.animXr = 0.08;
                    p.animYr = 0.5;
                    var var557: Float = sqrt(dist(x - lx, ly - y)) + step * 0.5 + rnd(0.0, 4.0);
                    p.scaleX = var557 / p.t.width;
                    p.scaleY = rnd(1.0, 1.5, true);
                    p.rotation = ang + rnd(0.0, 0.02, true);
                    p.set_lifeS(rnd(0.2, 0.3));
                    var var582: Float = j * (0.2 * i / n);
                    p.set_delayS(var582);
                }
                lx = x;
                ly = y;
            }
        }
        var rising: Bool = this.cd.fastCheck.exists(505413632) && !this.cd._hasSetS(507510784, 0.06, false);
        if (rising) {
            this._level.fx.riseFromGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cd._getRatio(505413632), null);
        }
        if (this.lifeBar != null && this.lifeBar.visible) {
            if (this.affects[48].length > 0 && !this.invisibilitySuspended() || this.cd != null && this.cd.fastCheck.exists(46137344)) {
                var lifeBar2: LifeBar = this.lifeBar;
                lifeBar2.visible = false;
                lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
                for (var669 in lifeBar2.lines) {
                    var669.visible = lifeBar2.visible;
                }
            }
        }
        var smoking: Bool = this.cd != null && this.cd.fastCheck.exists(46137344) && !this.cd._hasSetS(509607936, 0.1, false);
        if (smoking) {
            this._level.fx.smellSmoke(this, 8650752, null);
        }
        if (this.cd.fastCheck.exists(262144000)) {
            this.preRevealAnim(1.0 - this.cd._getRatio(262144000));
        }
    }

    public override function refreshIcons(): Void {
        super.refreshIcons();
        if (this.icons == null) {
            return;
        }
        super.postUpdateIcons();
    }

    public function preRevealAnim(r: Float): Void {
        this.spr.alpha = 0.2 + 0.8 * r;
        var spr2: HSprite = this.spr;
        spr2.scaleX = this.sprScaleX * (0.4 + 0.6 * r);
        var spr3: HSprite = this.spr;
        spr3.scaleY = this.sprScaleY * (0.2 + 0.8 * r);
    }

    public function onHorizontalStep(): Void {
        var cd2: tool.Cooldown = this.cd;
        var cooldown = this.cd;
        var var20: Float = Math.ffloor(this.moveWalkPause * this.getMovePauseMul() * cooldown.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1686110208);
        if (get2 != null && var20 < get2.frames && false) {} else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(1686110208, var20);
                    cd2.fastCheck.set(1686110208, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function fallSplashDamage(dmg: Float, radius: Float): Void {
        var pickFlag0: Bool = false;
        var pickLimit: Null<Int> = null;
        if (this._team != this._level.teamMob) {
            return;
        }
        if (dmg <= 0.0) {
            return;
        }
        var members2: Array<Entity> = cast this._team.members;
        for (e in members2) {
            var var24: Bool;
            if (e != this) {
                var var8: Float;
                if (e == null) {
                    var8 = 99999.0;
                } else {
                    var cx2: Int;
                    cx2 = this.cx;
                    var cx3: Float;
                    cx3 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var var82: Float;
                    var82 = (cx3 + this.xr) * 24.0;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cy3: Float;
                    cy3 = this.cy;
                    var yr2: Float;
                    yr2 = this.yr;
                    var var87: Float;
                    var87 = (cy3 + this.yr) * 24.0;
                    var hei2: Float;
                    hei2 = this.hei;
                    var var90: Float;
                    var90 = var87 - this.hei * 0.5;
                    var eCx: Int;
                    eCx = e.cx;
                    var eCx2: Float;
                    eCx2 = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var var96: Float;
                    var96 = (eCx2 + e.xr) * 24.0;
                    var eCy: Int;
                    eCy = e.cy;
                    var eCy2: Float;
                    eCy2 = e.cy;
                    var eYr: Float;
                    eYr = e.yr;
                    var var101: Float;
                    var101 = (eCy2 + e.yr) * 24.0;
                    var eHei: Float;
                    eHei = e.hei;
                    var var104: Float;
                    var104 = var101 - e.hei * 0.5;
                    var8 = (var82 - var96) * (var82 - var96) + (var90 - var104) * (var90 - var104);
                }
                var24 = var8 <= radius * radius;
            } else {
                var24 = false;
            }
            var var141: Bool;
            if (var24) {
                var var30: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var30 = false;
                } else {
                    var var29: LevelMap = (this._level == null ? null : this._level.map);
                    var eCx3: Int;
                    eCx3 = e.cx;
                    var eCy3: Int;
                    eCy3 = e.cy;
                    if (eCx3 >= 0 && eCx3 < var29.wid && eCy3 >= 0 && eCy3 < var29.hei) {
                        var wid2: Int;
                        wid2 = var29.wid;
                        var30 = var29.collisions[eCx3 + eCy3 * var29.wid] & 1 != 0;
                    } else {
                        var30 = true;
                    }
                }
                if (var30) {
                    var eCx4: Int;
                    eCx4 = e.cx;
                    var var131: Int;
                    var131 = e.cx - 1;
                    var eCy4: Int;
                    eCy4 = e.cy;
                    var141 = this.sightCheckCase(var131, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var var150: Int;
                    var150 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var var156: Float;
                    var156 = (cy5 + this.yr) * 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var var163: Int;
                    var163 = Std.int((var156 - this.hei * 0.5) / 24.0);
                    var eCx5: Int;
                    eCx5 = e.cx;
                    var eCx6: Float;
                    eCx6 = e.cx;
                    var eXr2: Float;
                    eXr2 = e.xr;
                    var var172: Int;
                    var172 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                    var eCy5: Int;
                    eCy5 = e.cy;
                    var eCy6: Float;
                    eCy6 = e.cy;
                    var eYr2: Float;
                    eYr2 = e.yr;
                    var var178: Float;
                    var178 = (eCy6 + e.yr) * 24.0;
                    var eHei2: Float;
                    eHei2 = e.hei;
                    var var185: Int;
                    var185 = Std.int((var178 - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var var186: Int;
                        var186 = var150;
                        var var40: Int;
                        var40 = var163;
                        var var41: Int;
                        var41 = var172;
                        var var42: Int;
                        var42 = var185;
                        var var188: LevelMap = (this._level == null ? null : this._level.map);
                        var var33: LevelMap;
                        var var48: Bool;
                        if (var150 >= 0 && var150 < var188.wid && var163 >= 0 && var163 < var188.hei) {
                            var var207: Bool;
                            if (var150 >= 0 && var150 < var188.wid && var163 >= 0 && var163 < var188.hei) {
                                var wid3: Int;
                                wid3 = var188.wid;
                                var207 = var188.collisions[var150 + var163 * var188.wid] & 1 != 0;
                            } else {
                                var207 = true;
                            }
                            if (var207) {
                                var wid5: Int;
                                wid5 = var188.wid;
                                if (var188.collisions[var150 + var163 * var188.wid] & 4 == 0) {
                                    if (pickFlag0) {
                                        if (this._level == null) {
                                            var33 = null;
                                        } else {
                                            var33 = this._level.map;
                                        }
                                        if ((var150 >= 0 && var150 < var33.wid && var163 >= 0 && var163 < var33.hei) && (var33.collisions[var150 + var163 * var33.wid] & 8 != 0)) {
                                            if (var33.hasColl(var150, var163 + 1)) {
                                                var48 = ({ var probeY: Int = var163 - 1; var150 >= 0 && var150 < var33.wid && probeY >= 0 && probeY < var33.hei && var33.collisions[var150 + probeY * var33.wid] & 512 != 0; });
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
                                    var48 = true;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (pickFlag0) {
                                if (this._level == null) {
                                    var33 = null;
                                } else {
                                    var33 = this._level.map;
                                }
                                if ((var150 >= 0 && var150 < var33.wid && var163 >= 0 && var163 < var33.hei) && (var33.collisions[var150 + var163 * var33.wid] & 8 != 0)) {
                                    if (var33.hasColl(var150, var163 + 1)) {
                                        var48 = ({ var probeY: Int = var163 - 1; var150 >= 0 && var150 < var33.wid && probeY >= 0 && probeY < var33.hei && var33.collisions[var150 + probeY * var33.wid] & 512 != 0; });
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        var var50: Bool;
                        if (!var48) {
                            var var274: LevelMap = (this._level == null ? null : this._level.map);
                            var var276: Int;
                            var276 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = var274.wid;
                            var var279: Int;
                            var279 = var150 + var163 * var274.wid;
                            if (var279 >= var274.fastSpots.length) {
                                var50 = false;
                            } else {
                                var var51: SpotFlags;
                                var51 = var274.fastSpots[var279];
                                if (var51 != null && (var276 > 31 ? var51.high : var51.low) & 1 << var276 != 0) { var50 = true; } else { var50 = false; }
                            }
                        } else {
                            var50 = true;
                        }
                        var var402: Bool;
                        if (var50) {
                            var var292: LevelMap = (this._level == null ? null : this._level.map);
                            var var46: LevelMap;
                            var var52: Bool;
                            if (var172 >= 0 && var172 < var292.wid && var185 >= 0 && var185 < var292.hei) {
                                var var314: Bool;
                                if (var172 >= 0 && var172 < var292.wid && var185 >= 0 && var185 < var292.hei) {
                                    var wid7: Int;
                                    wid7 = var292.wid;
                                    var314 = var292.collisions[var172 + var185 * var292.wid] & 1 != 0;
                                } else {
                                    var314 = true;
                                }
                                if (var314) {
                                    var wid8: Int;
                                    wid8 = var292.wid;
                                    if (var292.collisions[var172 + var185 * var292.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = this._level.map;
                                            }
                                            if ((var172 >= 0 && var172 < var46.wid && var185 >= 0 && var185 < var46.hei) && (var46.collisions[var172 + var185 * var46.wid] & 8 != 0)) {
                                                if (var46.hasColl(var172, var185 + 1)) {
                                                    var52 = ({ var probeY: Int = var185 - 1; var172 >= 0 && var172 < var46.wid && probeY >= 0 && probeY < var46.hei && var46.collisions[var172 + probeY * var46.wid] & 512 != 0; });
                                                } else {
                                                    var52 = true;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    var52 = true;
                                }
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        var46 = null;
                                    } else {
                                        var46 = this._level.map;
                                    }
                                    if ((var172 >= 0 && var172 < var46.wid && var185 >= 0 && var185 < var46.hei) && (var46.collisions[var172 + var185 * var46.wid] & 8 != 0)) {
                                        if (var46.hasColl(var172, var185 + 1)) {
                                            var52 = ({ var probeY: Int = var185 - 1; var172 >= 0 && var172 < var46.wid && probeY >= 0 && probeY < var46.hei && var46.collisions[var172 + probeY * var46.wid] & 512 != 0; });
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                } else {
                                    var52 = false;
                                }
                            }
                            var var53: Bool;
                            if (!var52) {
                                var var383: LevelMap = (this._level == null ? null : this._level.map);
                                var var385: Int;
                                var385 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = var383.wid;
                                var var388: Int;
                                var388 = var172 + var185 * var383.wid;
                                if (var388 >= var383.fastSpots.length) {
                                    var53 = false;
                                } else {
                                    var var393: SpotFlags;
                                    var393 = var383.fastSpots[var388];
                                    if (var393 != null && (var385 > 31 ? var393.high : var393.low) & 1 << var385 != 0) { var53 = true; } else { var53 = false; }
                                }
                            } else {
                                var53 = true;
                            }
                            var402 = !var53;
                        } else {
                            var402 = true;
                        }
                        if (var402) {
                            var141 = false;
                        } else {
                            var var405: Int;
                            var405 = var185 - var163;
                            var var406: Int;
                            var406 = var172 - var150;
                            var var408: Int;
                            var408 = (var405 < 0 ? -var405 : var405);
                            var var410: Int;
                            var410 = (var406 < 0 ? -var406 : var406);
                            var var411: Bool;
                            var411 = var408 > var410;
                            if (var411) {
                                var186 = var163;
                                var40 = var150;
                                var41 = var185;
                                var42 = var172;
                            }
                            if (var41 < var186) {
                                var var412: Int;
                                var412 = var186;
                                var186 = var41;
                                var41 = var412;
                                var var413: Int;
                                var413 = var40;
                                var40 = var42;
                                var42 = var413;
                            }
                            var var414: Int;
                            var414 = var41 - var186;
                            var var415: Int;
                            var415 = var42 - var40;
                            var var417: Int;
                            var var417T: Int = (var415 < 0 ? -var415 : var415);
                            var417 = Math.floor(var417T);
                            var var421: Int;
                            var421 = Math.floor(var414 / 2.0);
                            var var57: Int;
                            var57 = var40;
                            var var58: Int;
                            var58 = (var40 < var42 ? 1 : -1);
                            var var422: Bool;
                            var422 = true;
                            if (var411) {
                                var var60: Int;
                                var60 = var41 + 1;
                                for (var423 in var186...var60) {
                                    var var425: LevelMap = (this._level == null ? null : this._level.map);
                                    var var458: LevelMap;
                                    var var66: Bool;
                                    if (var57 >= 0 && var57 < var425.wid && var423 >= 0 && var423 < var425.hei) {
                                        var var444: Bool;
                                        if (var57 >= 0 && var57 < var425.wid && var423 >= 0 && var423 < var425.hei) {
                                            var wid4: Int;
                                            wid4 = var425.wid;
                                            var444 = var425.collisions[var57 + var423 * var425.wid] & 1 != 0;
                                        } else {
                                            var444 = true;
                                        }
                                        if (var444) {
                                            var wid10: Int;
                                            wid10 = var425.wid;
                                            if (var425.collisions[var57 + var423 * var425.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        var458 = null;
                                                    } else {
                                                        var458 = this._level.map;
                                                    }
                                                    if ((var57 >= 0 && var57 < var458.wid && var423 >= 0 && var423 < var458.hei) && (var458.collisions[var57 + var423 * var458.wid] & 8 != 0)) {
                                                        if (var458.hasColl(var57, var423 + 1)) {
                                                            var66 = ({ var probeY: Int = var423 - 1; var57 >= 0 && var57 < var458.wid && probeY >= 0 && probeY < var458.hei && var458.collisions[var57 + probeY * var458.wid] & 512 != 0; });
                                                        } else {
                                                            var66 = true;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                var458 = null;
                                            } else {
                                                var458 = this._level.map;
                                            }
                                            if ((var57 >= 0 && var57 < var458.wid && var423 >= 0 && var423 < var458.hei) && (var458.collisions[var57 + var423 * var458.wid] & 8 != 0)) {
                                                if (var458.hasColl(var57, var423 + 1)) {
                                                    var66 = ({ var probeY: Int = var423 - 1; var57 >= 0 && var57 < var458.wid && probeY >= 0 && probeY < var458.hei && var458.collisions[var57 + probeY * var458.wid] & 512 != 0; });
                                                } else {
                                                    var66 = true;
                                                }
                                            } else {
                                                var66 = false;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                    var var68: Bool;
                                    if (!var66) {
                                        var var512: LevelMap = (this._level == null ? null : this._level.map);
                                        var var514: Int;
                                        var514 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = var512.wid;
                                        var var517: Int;
                                        var517 = var57 + var423 * var512.wid;
                                        if (var517 >= var512.fastSpots.length) {
                                            var68 = false;
                                        } else {
                                            var var522: SpotFlags;
                                            var522 = var512.fastSpots[var517];
                                            if (var522 != null && (var514 > 31 ? var522.high : var522.low) & 1 << var514 != 0) { var68 = true; } else { var68 = false; }
                                        }
                                    } else {
                                        var68 = true;
                                    }
                                    if (!var68) {
                                        var422 = false;
                                        break;
                                    }
                                    var var532: Int;
                                    var532 = var421 - var417;
                                    var421 = var532;
                                    if (var532 < 0) {
                                        var57 += var58;
                                        var421 += var414;
                                    }
                                }
                            } else {
                                var var538: Int;
                                var538 = var41 + 1;
                                for (var539 in var186...var538) {
                                    var var541: LevelMap = (this._level == null ? null : this._level.map);
                                    var var577: LevelMap;
                                    var var632: Bool;
                                    if (var539 >= 0 && var539 < var541.wid && var57 >= 0 && var57 < var541.hei) {
                                        var var563: Bool;
                                        if (var539 >= 0 && var539 < var541.wid && var57 >= 0 && var57 < var541.hei) {
                                            var wid12: Int;
                                            wid12 = var541.wid;
                                            var563 = var541.collisions[var539 + var57 * var541.wid] & 1 != 0;
                                        } else {
                                            var563 = true;
                                        }
                                        if (var563) {
                                            var wid13: Int;
                                            wid13 = var541.wid;
                                            if (var541.collisions[var539 + var57 * var541.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        var577 = null;
                                                    } else {
                                                        var577 = this._level.map;
                                                    }
                                                    if ((var539 >= 0 && var539 < var577.wid && var57 >= 0 && var57 < var577.hei) && (var577.collisions[var539 + var57 * var577.wid] & 8 != 0)) {
                                                        if (var577.hasColl(var539, var57 + 1)) {
                                                            var632 = ({ var probeY: Int = var57 - 1; var539 >= 0 && var539 < var577.wid && probeY >= 0 && probeY < var577.hei && var577.collisions[var539 + probeY * var577.wid] & 512 != 0; });
                                                        } else {
                                                            var632 = true;
                                                        }
                                                    } else {
                                                        var632 = false;
                                                    }
                                                } else {
                                                    var632 = false;
                                                }
                                            } else {
                                                var632 = true;
                                            }
                                        } else {
                                            var632 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                var577 = null;
                                            } else {
                                                var577 = this._level.map;
                                            }
                                            if ((var539 >= 0 && var539 < var577.wid && var57 >= 0 && var57 < var577.hei) && (var577.collisions[var539 + var57 * var577.wid] & 8 != 0)) {
                                                if (var577.hasColl(var539, var57 + 1)) {
                                                    var632 = ({ var probeY: Int = var57 - 1; var539 >= 0 && var539 < var577.wid && probeY >= 0 && probeY < var577.hei && var577.collisions[var539 + probeY * var577.wid] & 512 != 0; });
                                                } else {
                                                    var632 = true;
                                                }
                                            } else {
                                                var632 = false;
                                            }
                                        } else {
                                            var632 = false;
                                        }
                                    }
                                    var var642: Bool;
                                    if (!var632) {
                                        var var634: LevelMap = (this._level == null ? null : this._level.map);
                                        var var636: Int;
                                        var636 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = var634.wid;
                                        var var639: Int;
                                        var639 = var539 + var57 * var634.wid;
                                        if (var639 >= var634.fastSpots.length) {
                                            var642 = false;
                                        } else {
                                            var var645: SpotFlags;
                                            var645 = var634.fastSpots[var639];
                                            if (var645 != null && (var636 > 31 ? var645.high : var645.low) & 1 << var636 != 0) { var642 = true; } else { var642 = false; }
                                        }
                                    } else {
                                        var642 = true;
                                    }
                                    if (!var642) {
                                        var422 = false;
                                        break;
                                    }
                                    var var655: Int;
                                    var655 = var421 - var417;
                                    var421 = var655;
                                    if (var655 < 0) {
                                        var57 += var58;
                                        var421 += var414;
                                    }
                                }
                            }
                            var141 = var422;
                        }
                    } else {
                        var var659: Int;
                        var659 = var150;
                        var var660: Int;
                        var660 = var163;
                        var var661: Int;
                        var661 = var172;
                        var var662: Int;
                        var662 = var185;
                        var var69: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (var69(var150, var163) && var69(var172, var185)) {
                            var var666: Int;
                            var666 = var185 - var163;
                            var var667: Int;
                            var667 = var172 - var150;
                            var var669: Int;
                            var669 = (var666 < 0 ? -var666 : var666);
                            var var671: Int;
                            var671 = (var667 < 0 ? -var667 : var667);
                            var var672: Bool;
                            var672 = var669 > var671;
                            if (var672) {
                                var659 = var163;
                                var660 = var150;
                                var661 = var185;
                                var662 = var172;
                            }
                            if (var661 < var659) {
                                var var673: Int;
                                var673 = var659;
                                var659 = var661;
                                var661 = var673;
                                var var674: Int;
                                var674 = var660;
                                var660 = var662;
                                var662 = var674;
                            }
                            var var675: Int;
                            var675 = var661 - var659;
                            var var676: Int;
                            var676 = var662 - var660;
                            var var680: Int;
                            var var680T: Int = (var676 < 0 ? -var676 : var676);
                            var680 = Math.floor(var680T);
                            var var684: Int;
                            var684 = Math.floor(var675 / 2.0);
                            var var685: Int;
                            var685 = var660;
                            var var686: Int;
                            var686 = (var660 < var662 ? 1 : -1);
                            var var687: Bool;
                            var687 = true;
                            if (var672) {
                                var var690: Int;
                                var690 = var661 + 1;
                                for (var691 in var659...var690) {
                                    if (!var69(var685, var691)) {
                                        var687 = false;
                                        break;
                                    }
                                    var var694: Int;
                                    var694 = var684 - var680;
                                    var684 = var694;
                                    if (var694 < 0) {
                                        var685 += var686;
                                        var684 += var675;
                                    }
                                }
                            } else {
                                var var700: Int;
                                var700 = var661 + 1;
                                for (var701 in var659...var700) {
                                    if (!var69(var701, var685)) {
                                        var687 = false;
                                        break;
                                    }
                                    var var704: Int;
                                    var704 = var684 - var680;
                                    var684 = var704;
                                    if (var704 < 0) {
                                        var685 += var686;
                                        var684 += var675;
                                    }
                                }
                            }
                            var141 = var687;
                        } else {
                            var141 = false;
                        }
                    }
                }
            } else {
                var141 = false;
            }
            if (var141) {
                tool.atk.AttackUtils.createFromHeroAndHit(this, dmg, null, e);
                var eCd: tool.Cooldown;
                eCd = e.cd;
                var eCd2: tool.Cooldown;
                eCd2 = e.cd;
                var var718: Float;
                var718 = Math.ffloor(0.1 * e.cd.baseFps * 1000.0) / 1000.0;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                fastCheck2 = eCd.fastCheck;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = eCd.fastCheck.get(65011712);
                if (get2 != null && var718 < get2.frames && false) {
                    continue;
                }
                if (var718 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        var cdList2: Array<tool.Cooldown.ToolCdInst>;
                        cdList2 = cast eCd.cdList;
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var718;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(65011712, var718);
                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                        fastCheck3 = eCd.fastCheck;
                        eCd.fastCheck.set(65011712, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.get_mvWalk() != null) {
            this.get_mvWalk().cancelJump();
        }
        if (this.affects[104].length > 0) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(null, super.getHighestAffectValue(104), null);
            if (this.cd.fastCheck.exists(593494016)) {
                atk.addTag(2);
                atk.critMul = 1.0;
            }
            tool.atk.AttackUtils.hit(atk, this);
            super.cancelVelocities();
            this.bump(-wDir * 0.2, 0.0, null);
            var diminishingFactor: Float = this.getDiminishingFactor(11, 1, 5, null);
            this.setAffectS(8, diminishingFactor);
            super.removeAllAffects(104);
        }
    }

    public override function onLand(floors: Float): Void {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.props.fallResistance != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            floors *= 1.0 - cast(this._infos.props.fallResistance, Float);
        }
        if (this.affects[64].length > 0) {
            floors = 0.0;
        }
        if (this.affects[63].length > 0) {
            super.removeAllAffects(63);
            super.removeAllAffects(65);
            floors = 0.0;
        }
        super.onLand(floors);
        if (this.affects[17].length > 0) {
            super.removeAllAffects(17);
            if (floors >= 0.5) {
                this.setAffectS(8, (1.5 + Math.random() * 0.5));
                this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
                floors += 1.0;
            }
        }
        if (floors >= 0.3) {
            this.invalidateMove(null);
        }
        for (s in (cast pr.Level.inlineL41(this._level.entitiesByClass, 44837) : Array<en.active.GroundSaw>)) {
            if (s.checkFallHit(this, floors)) {
                break;
            }
        }
        var stomperDmgMult: Float;
        if (this._level.game.hero.inventory.hasItem("ASP_Stomper")) {
            var prct: Float = Cdb.toFloat((cast Data.item.byId.get("ASP_Stomper") : Rows.ItemRow2).props.prct);
            stomperDmgMult = prct;
        } else {
            stomperDmgMult = 1.0;
        }
        var totalMult: Float = stomperDmgMult * ((this.affects[46].length > 0 ? this.petrificationFallDamageFactor : 1.0));
        var a: tool.atk.AttackData;
        if (floors >= 2.0) {
            super.removeAllAffects(65);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
            var dmg: Float = this.fallMobHighDamage * totalMult;
            if (floors >= 3.0) {
                dmg *= 2.0;
            }
            a = tool.atk.AttackUtils.createFromHero(null, dmg, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
            tool.atk.AttackUtils.hit(a, this);
            this.fallSplashDamage(a.finalDmg * this.fallSplashDamageFactor, 24.0 * this.fallSplashDamageRange);
            this.cd._setF(65011712, 1.5 * this.cd.baseFps, false);
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(65011712);
            this.lockAiS(((get3 == null ? 0.0 : get3.frames)) / this.cd.baseFps + 0.5);
        } else {
            if (floors >= 0.75) {
                super.removeAllAffects(65);
                this.cd._setF(65011712, 0.3 * this.cd.baseFps, false);
                var get5: tool.Cooldown.ToolCdInst;
                get5 = this.cd.fastCheck.get(65011712);
                this.lockAiS(((get5 == null ? 0.0 : get5.frames)) / this.cd.baseFps + 0.5);
                a = tool.atk.AttackUtils.createFromHero(null, this.fallMobLowDamage * totalMult, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                a.dmgType = DamageType.Fall;
                tool.atk.AttackUtils.hit(a, this);
                this.fallSplashDamage(a.finalDmg * this.fallSplashDamageFactor, 24.0 * this.fallSplashDamageRange);
            } else {
                if (this.affects[65].length > 0 || this.affects[46].length > 0) {
                    super.removeAllAffects(65);
                    this.cd._setF(65011712, 0.3 * this.cd.baseFps, false);
                    var var462: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(65011712);
                    this.lockAiS(((var462 == null ? 0.0 : var462.frames)) / this.cd.baseFps + 0.5);
                    a = tool.atk.AttackUtils.createFromHero(null, this.fallMobForceDamage * totalMult, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                    a.dmgType = DamageType.Fall;
                    tool.atk.AttackUtils.hit(a, this);
                    this.fallSplashDamage(this.fallMobForceSplashDamage * totalMult, 24.0 * this.fallSplashDamageRange);
                }
            }
        }
        if (this.affects[46].length > 0 && this.life <= 0) {
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_MedusaHead_Body_Destroyed.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
        super.removeAllAffects(46);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(266338304, 0.2 * this.cd.baseFps, false);
    }

    public override function onFatalFallDamage(): Void {
        super.onFatalFallDamage();
        this._level.viewport.shakeS(0.5, 1.0, 0.5);
        this.kill();
    }

    public function aiLocked(): Bool {
        if (this.life > 0) {
            return this.cd.fastCheck.exists(54525952);
        }
        return true;
    }

    public function getAiLockS(): Float {
        if (this.life <= 0 || this.destroyed) {
            return 0.0;
        }
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(54525952);
        var var11: Float = (get2 == null ? 0.0 : get2.frames);
        return var11 / this.cd.baseFps;
    }

    public function lockAiF(frames: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var var15: Float = Math.ffloor(frames * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
        if (get2 != null && var15 < get2.frames) {
            return;
        }
        if (var15 <= 0.0 && get2 != null) {
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        } else {
            if (get2 != null) {
                get2.frames = var15;
            } else {
                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(54525952, var15);
                cd2.fastCheck.set(54525952, cdInst);
                cd2.cdList.push(cdInst);
            }
        }
    }

    public function lockAiS(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
        if (get2 != null && var18 < get2.frames) {
            return;
        }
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
                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(54525952, var18);
                cd2.fastCheck.set(54525952, cdInst);
                cd2.cdList.push(cdInst);
            }
        }
    }

    public function unlockAi(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(54525952);
    }

    public function getSkillSpeedMul(): Float {
        return (this.elite ? 2 : 1) * (this.diffLayer >= 1 ? 1.5 : 1.0);
    }

    public function getMoveSpeedMul(): Float {
        var baseMoveSpeedMul2: Float = this.baseMoveSpeedMul;
        var var2: Float = (this.affects[133].length > 0 ? this.get_slowFactor() : 1.0);
        var var8: Float = (this.affects[24].length > 0 ? this.timeDistorsionFactor : 1.0);
        var var41: Bool = this.elite && this.affects[34].length > 0;
        var var10: Float = (this._level.game.infection.mobsSpeedMultiplier.isActive && !this.elite ? this._level.game.infection.mobsSpeedMultiplier.value : 1.0);
        var var16: Float = (this.cd.fastCheck.exists(58720256) ? pow.Taunt.SPEEDMULTIPLIER : 1.0);
        return baseMoveSpeedMul2 * var2 * var8 * (var41 ? 1.8 : 1.0) * var10 * var16;
    }

    public function getAttackDamageGlobalMul(): Float {
        return (this.cd != null && this.cd.fastCheck.exists(18874368) ? 0.0 : 1.0);
    }

    public function getMovePauseMul(): Float {
        var var10: Float = this.baseMovePauseMul * (this.elite ? 0.6 : 1.0);
        var var15: Float = (this.affects[133].length > 0 ? 1.0 / this.get_slowFactor() : 0.0);
        return var10 * var15;
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        if (Std.is(e, en.Hero) && this._team == e._team) {
            return false;
        }
        if (Std.is(e, en.Mob)) {
            var var9: Float;
            if (super.get_pf() == null) {
                var9 = 0.0;
            } else {
                var var33: Float;
                var33 = this.cx + this.xr - super.get_pf().left;
                var9 = (var33 < 0.0 ? -var33 : var33);
            }
            var var17: Bool;
            if (!(1.0 >= var9)) {
                var var38: Float;
                if (super.get_pf() == null) {
                    var38 = 0.0;
                } else {
                    var var42: Float;
                    var42 = this.cx + this.xr;
                    var pf: Platform;
                    pf = super.get_pf();
                    var var50: Float;
                    var50 = var42 - (pf.left + pf.wid - 1 + 1);
                    var38 = (var50 < 0.0 ? -var50 : var50);
                }
                var17 = var38 <= 1.0;
            } else {
                var17 = true;
            }
            if (var17) {
                return false;
            }
            var e1: en.Mob = (cast e : en.Mob);
            if (this.dir != e1.dir || !e1.move.hasTarget() || !this.move.hasTarget() || e1.delayedVolte != null || this.delayedVolte != null || this.hasSkillCharging() || e1.hasSkillCharging()) {
                return false;
            }
        }
        if (this.affects[23].length <= 0) {
            if (e.affects[23].length <= 0) {
                if (!this.cd.fastCheck.exists(1709178880 | (e.__uid & 2097151)) && !e.cd.fastCheck.exists(1709178880 | (this.__uid & 2097151))) {
                    return super.canHaveRepellingWith(e);
                }
                return false;
            }
        }
        return false;
    }

    public override function getBumpResistanceFactor(): Float {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.genTags & ((cast 1 : Int) << 2) == 0) {
            if (!this.elite && this.affects[104].length > 0) {
                return 0.33 * super.getBumpResistanceFactor();
            }
        }
        return super.getBumpResistanceFactor();
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by) && !this.hidden) {
            return !this.cd.fastCheck.exists(260046848);
        }
        return false;
    }

    public function invalidateMove(immediate: Null<Bool> = true): Void {
        this.move.stop();
        if (cast(immediate, Bool)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(314572800);
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(314572800, Math.random() * 0.3 * cd3.baseFps, false);
        }
    }

    public function canUpdateMove(): Bool {
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var var18: Float = (6.5 + Math.random() * 3.5) * cd3.baseFps;
        if (cd2.fastCheck.exists(314572800)) {
            return true;
        }
        cd2._setF(314572800, var18, false);
        return false;
    }

    public function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            this.setAttackTarget(this.nemesisTarget);
            this.move.goto(this.nemesisTarget.cx, this.cy);
            return;
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var var21: Bool;
            if (this._level != null) {
                var var8: LevelMap;
                if (this._level == null) {
                    var8 = null;
                } else {
                    var8 = this._level.map;
                }
                if (var8 != null) {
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
                    var var62: LevelMap;
                    var var64: Int;
                    var var65: Int;
                    if ((var35.hasColl(cx2, var39)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var62 = null;
                            } else {
                                var62 = this._level.map;
                            }
                            var64 = this.cx;
                            var65 = this.cy;
                            var21 = var64 >= 0 && var64 < var62.wid && var65 >= 0 && var65 < var62.hei && var62.collisions[var64 + var65 * var62.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
            var var26: Bool;
            if (var21) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                if (aTarget2._level != null) {
                    var var83: LevelMap;
                    if (aTarget2._level == null) {
                        var83 = null;
                    } else {
                        var83 = aTarget2._level.map;
                    }
                    if (var83 != null) {
                        var var86: LevelMap;
                        if (aTarget2._level == null) {
                            var86 = null;
                        } else {
                            var86 = aTarget2._level.map;
                        }
                        var cx3: Int;
                        cx3 = aTarget2.cx;
                        var var91: Int;
                        var91 = aTarget2.cy + 1;
                        var var123: LevelMap;
                        var var125: Int;
                        var var126: Int;
                        if ((var86.hasColl(cx3, var91)) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0) {
                            var26 = true;
                        } else {
                            if (!aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1) {
                                if (aTarget2._level == null) {
                                    var123 = null;
                                } else {
                                    var123 = aTarget2._level.map;
                                }
                                var125 = aTarget2.cx;
                                var126 = aTarget2.cy;
                                var26 = var125 >= 0 && var125 < var123.wid && var126 >= 0 && var126 < var123.hei && var123.collisions[var125 + var126 * var123.wid] & 512 != 0;
                            } else {
                                var26 = false;
                            }
                        }
                    } else {
                        var26 = false;
                    }
                } else {
                    var26 = false;
                }
            } else {
                var26 = false;
            }
            if (var26 && (!this.move.hasTarget() || this.canUpdateMove()) && !this.move.goto(this.aTarget.cx, this.aTarget.cy)) {
                this.behaviour_platformPatrol();
            }
        } else {
            this.behaviour_platformPatrol();
        }
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.isOnScreen) {
            this.onScreenRecent = 10.0 * this.cd.baseFps;
            if (super.get_pf() != null && !this.cd._hasSetF(1742733312, this.cd.baseFps, false)) {
                for (e in this._team.asMobs) {
                    if (e != this && e.get_pf() == super.get_pf() && e.isOutOfGame) {
                        e.onScreenRecent = this.onScreenRecent;
                    }
                }
            }
        }
    }

    public function behaviour_platformPatrol(): Void {
        if (super.get_pf() == null) {
            var var8: Bool;
            if (this._level != null) {
                var var4: LevelMap = (this._level == null ? null : this._level.map);
                if (var4 != null && !this.ignoreSlopes) {
                    var var59: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var8 = cx2 >= 0 && cx2 < var59.wid && cy2 >= 0 && cy2 < var59.hei && var59.collisions[cx2 + cy2 * var59.wid] & 512 != 0;
                } else {
                    var8 = false;
                }
            } else {
                var8 = false;
            }
            var var198: Bool;
            if (var8) {
                var var151: Bool;
                if (this.yr == 1.0) {
                    var var73: LevelMap = (this._level == null ? null : this._level.map);
                    var var77: Int;
                    var77 = this.cx + this.dir;
                    var cy3: Int;
                    cy3 = this.cy;
                    if (var77 >= 0 && var77 < var73.wid && cy3 >= 0 && cy3 < var73.hei) {
                        if (var73.hasCollEq(var77, cy3, 225, 1)) {
                            var var18: Bool;
                            if (var77 >= 0 && var77 < var73.wid && cy3 >= 0 && cy3 < var73.hei) {
                                if (var73.collisions[var77 + cy3 * var73.wid] & 8 != 0) {
                                    if (var73.hasColl(var77, cy3 + 1)) {
                                        var18 = var77 >= 0 && var77 < var73.wid && cy3 - 1 >= 0 && cy3 - 1 < var73.hei && var73.collisions[var77 + (cy3 - 1) * var73.wid] & 512 != 0;
                                    } else {
                                        var18 = true;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = false;
                            }
                            var151 = !var18;
                        } else {
                            var151 = false;
                        }
                    } else {
                        var151 = false;
                    }
                } else {
                    var151 = true;
                }
                var var178: Bool;
                if (!var151) {
                    var var156: LevelMap = (this._level == null ? null : this._level.map);
                    var var160: Int;
                    var160 = this.cx + this.dir;
                    var cy4: Int;
                    cy4 = this.cy;
                    var178 = var160 >= 0 && var160 < var156.wid && cy4 >= 0 && cy4 < var156.hei && var156.collisions[var160 + cy4 * var156.wid] & 32 != 0;
                } else {
                    var178 = true;
                }
                if (!var178) {
                    var var180: LevelMap = (this._level == null ? null : this._level.map);
                    var198 = var180.collisions[this.cx + (this.cy + 1) * var180.wid] & 128 != 0;
                } else {
                    var198 = true;
                }
            } else {
                var198 = false;
            }
            if (var198) {
                this.dx = this.moveWalkSpeed * this.getMoveSpeedMul() * this.dir;
            }
            return;
        }
        if (this.delayedVolte == null) {
            if (!this.move.hasTarget()) {
                if (this.dir == -1) {
                    var cx3: Int;
                    cx3 = this.cx;
                    var left2: Int;
                    left2 = super.get_pf().left;
                    if (left2 + this.pfEndMinDist >= cx3 || this.isNearSpikes()) {
                        this.setDirDelayed(-this.dir);
                    }
                }
                var var229: Bool;
                if (this.dir == 1) {
                    var cx4: Int;
                    cx4 = this.cx;
                    var pf2: Platform;
                    pf2 = super.get_pf();
                    var229 = cx4 >= pf2.left + pf2.wid - 1 - this.pfEndMinDist || this.isNearSpikes();
                } else {
                    var229 = false;
                }
                if (var229) {
                    this.setDirDelayed(-this.dir);
                }
            }
            var move2: tool.AutoMove = this.move;
            var var239: Int;
            if (this.dir == -1) {
                var239 = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf3: Platform;
                pf3 = super.get_pf();
                var239 = pf3.left + pf3.wid - 1 - this.pfEndMinDist;
            }
            move2.goto(var239, super.get_pf().walkY);
            var wid2: Int = super.get_pf().wid;
            if (this.minPfSize >= wid2) {
                var pf4: Platform;
                pf4 = super.get_pf();
                var lMap3: LevelMap;
                lMap3 = pf4.lMap;
                var var257: Int;
                var257 = pf4.left - 1;
                var walkY2: Int;
                walkY2 = pf4.walkY;
                var var298: Bool;
                if (!(lMap3.hasColl(var257, walkY2))) {
                    var lMap2: LevelMap;
                    lMap2 = pf4.lMap;
                    var var278: Int;
                    var278 = pf4.left - 1;
                    var var281: Int;
                    var281 = pf4.walkY + 1;
                    var298 = !(lMap2.hasColl(var278, var281));
                } else {
                    var298 = false;
                }
                var var359: Bool;
                if (var298) {
                    var cx5: Int;
                    cx5 = this.cx;
                    var left3: Int;
                    left3 = super.get_pf().left;
                    if (left3 + this.pfEndMinDist >= cx5) {
                        if (this._level != null) {
                            var var305: LevelMap = (this._level == null ? null : this._level.map);
                            if (var305 != null) {
                                var var308: LevelMap = (this._level == null ? null : this._level.map);
                                var cx6: Int;
                                cx6 = this.cx;
                                var var313: Int;
                                var313 = this.cy + 1;
                                var var341: LevelMap;
                                var var343: Int;
                                var var344: Int;
                                if ((var308.hasColl(cx6, var313)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                                    var359 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var341 = null;
                                        } else {
                                            var341 = this._level.map;
                                        }
                                        var343 = this.cx;
                                        var344 = this.cy;
                                        var359 = var343 >= 0 && var343 < var341.wid && var344 >= 0 && var344 < var341.hei && var341.collisions[var343 + var344 * var341.wid] & 512 != 0;
                                    } else {
                                        var359 = false;
                                    }
                                }
                            } else {
                                var359 = false;
                            }
                        } else {
                            var359 = false;
                        }
                    } else {
                        var359 = false;
                    }
                } else {
                    var359 = false;
                }
                if (var359 && this.setDirDelayed(-1)) {
                    this.move.stop();
                    this.bump(-0.4, -0.2, null);
                    this.lockAiS(0.7);
                    if (!this.cd._hasSetF(316669952, 3.0 * this.cd.baseFps, false)) {
                        super.popError(GetText.inlineL113(Lang.t, "Yolo!", null), 11187413);
                    }
                }
                var pf5: Platform;
                pf5 = super.get_pf();
                var lMap4: LevelMap;
                lMap4 = pf5.lMap;
                var var399: Int;
                var399 = pf5.left + pf5.wid - 1 + 1;
                var walkY3: Int;
                walkY3 = pf5.walkY;
                var var446: Bool;
                if (!(lMap4.hasColl(var399, walkY3))) {
                    var lMap5: LevelMap;
                    lMap5 = pf5.lMap;
                    var var425: Int;
                    var425 = pf5.left + pf5.wid - 1 + 1;
                    var var428: Int;
                    var428 = pf5.walkY + 1;
                    var446 = !(lMap5.hasColl(var425, var428));
                } else {
                    var446 = false;
                }
                var var455: Bool;
                if (var446) {
                    var cx7: Int;
                    cx7 = this.cx;
                    var pf: Platform;
                    pf = super.get_pf();
                    var455 = cx7 >= pf.left + pf.wid - 1 - this.pfEndMinDist;
                } else {
                    var455 = false;
                }
                var var50: Bool;
                if (var455) {
                    if (this._level != null) {
                        var var458: LevelMap = (this._level == null ? null : this._level.map);
                        if (var458 != null) {
                            var var461: LevelMap = (this._level == null ? null : this._level.map);
                            var cx8: Int;
                            cx8 = this.cx;
                            var var466: Int;
                            var466 = this.cy + 1;
                            var var499: LevelMap;
                            var var501: Int;
                            var var502: Int;
                            if ((var461.hasColl(cx8, var466)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                                var50 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var499 = null;
                                    } else {
                                        var499 = this._level.map;
                                    }
                                    var501 = this.cx;
                                    var502 = this.cy;
                                    var50 = var501 >= 0 && var501 < var499.wid && var502 >= 0 && var502 < var499.hei && var499.collisions[var501 + var502 * var499.wid] & 512 != 0;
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
                if (var50 && this.setDirDelayed(1)) {
                    this.move.stop();
                    this.bump(0.4, -0.2, null);
                    this.lockAiS(0.7);
                    if (!this.cd._hasSetF(316669952, 3.0 * this.cd.baseFps, false)) {
                        super.popError(GetText.inlineL113(Lang.t, "Yolo!", null), 11187413);
                    }
                }
            }
        }
        if (this.isNearSpikes()) {
            this.move.stop();
        }
    }

    public function isNearSpikes(): Bool {
        var var26: Int;
        var var11: LevelMap;
        var var35: Int;
        var var18: Bool;
        var var19: SpotFlags;
        var var40: Int;
        var var23: Int = Std.int(this.radius / 24.0) + 1;
        for (i in 0...var23) {
            var26 = Std.int(this.hei / 24.0) + 1;
            for (j in 0...var26) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var35 = this.cx + (i + 1) * this.dir + (this.cy - j) * var11.wid;
                if (var35 >= var11.fastSpots.length) {
                    var18 = false;
                } else {
                    var19 = var11.fastSpots[var35];
                    var spotK2: Int = 17;
                    if (var19 != null && (spotK2 > 31 ? var19.high : var19.low) & 1 << spotK2 != 0) { var18 = true; } else { var18 = false; }
                }
                if (var18) {
                    return true;
                }
            }
        }
        return false;
    }

    public function aggressiveTeleportAi(): Void {
        if (super.get_pf() == null || this.aTarget == null || this.aTarget.get_pf() == null) {
            return;
        }
        var var23: Bool;
        if (this.canTeleportNow() && !this.get_flying()) {
            var23 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var23 = false;
        }
        var var34: Bool;
        if (var23 && !this.aiLocked() && !this.moveBlocked() && this.aTarget.canBeDetected() && super.get_pf() != this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var var133: Float;
            if (aTarget3 == null) {
                var133 = 99999.0;
            } else {
                var var134: Float;
                if (aTarget3 == null) {
                    var134 = 99999.0;
                } else {
                    var var141: Float;
                    var141 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var var154: Float;
                    var154 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    var134 = var141 * var141 + var154 * var154;
                }
                var133 = Math.sqrt(var134);
            }
            var34 = var133 <= 30.0;
        } else {
            var34 = false;
        }
        if (var34 && this.aggrTeleport.isReady() && !this.cd._hasSetF(318767104, 0.45 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(320864256)) {
            var aTarget4: Entity = this.aTarget;
            var var44: Room;
            if (aTarget4._level == null) {
                var44 = null;
            } else {
                var var195: LevelMap;
                var195 = (aTarget4._level == null ? null : aTarget4._level.map);
                var44 = var195.getRoomAt(aTarget4.cx, aTarget4.cy);
            }
            var var206: Bool;
            if (var44 != null) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var var200: Room;
                if (aTarget2._level == null) {
                    var200 = null;
                } else {
                    var var202: LevelMap;
                    var202 = (aTarget2._level == null ? null : aTarget2._level.map);
                    var200 = var202.getRoomAt(aTarget2.cx, aTarget2.cy);
                }
                var206 = var200.rType == "SpecialPauseGameTime";
            } else {
                var206 = false;
            }
            if (var206) {
                return;
            }
            var pfCells: Array<Int> = ([] : Array<Int>);
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                var x2: Int;
                x2 = x.next();
                pfCells.push(x2);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var225 in 0...dhElementsCount) {
                if (!dh.all[var225].out) {
                    var var232: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var232 = dh.all[var225];
                    var score2: Float;
                    score2 = var232.score;
                    var gameCd: Cooldown;
                    gameCd = (this : Mob)._level.game.cd;
                    var var238: LevelMap;
                    var238 = ((this : Mob)._level == null ? null : (this : Mob)._level.map);
                    var var255: Int;
                    var255 = 83886080 | (cast(dh.all[var225].item, Int) + (this : Mob).aTarget.get_pf().walkY * var238.wid & 4194303);
                    var232.score = score2 + (gameCd.fastCheck.exists(var255) ? -20.0 : 0.0);
                }
            }
            for (var262 in 0...dh.elementsCount) {
                if (!dh.all[var262].out) {
                    var var271: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var271 = dh.all[var262];
                    var271.score += (cast(dh.all[var262].item, Int) == (this : Mob).aTarget.cx ? -10.0 : 0.0);
                }
            }
            for (var288 in 0...dh.elementsCount) {
                if (!dh.all[var288].out) {
                    var var304: Int;
                    var304 = (cast(dh.all[var288].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var var307: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var307 = dh.all[var288];
                    var307.score += ((var304 < 0 ? -var304 : var304) < 3 ? -5.0 : 0.0);
                }
            }
            for (var318 in 0...dh.elementsCount) {
                if (!dh.all[var318].out) {
                    var item2: Int;
                    item2 = cast(dh.all[var318].item, Int);
                    var var334: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var334 = dh.all[var318];
                    var334.score += ((this : Mob).aTarget.dir == -1 && (this : Mob).aTarget.cx < item2 || (this : Mob).aTarget.dir == 1 && item2 < (this : Mob).aTarget.cx ? 3.0 : 0.0);
                }
            }
            for (var352 in 0...dh.elementsCount) {
                if (!dh.all[var352].out) {
                    var var368: Int;
                    var368 = (cast(dh.all[var352].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var var371: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var371 = dh.all[var352];
                    var371.score += -(var368 < 0 ? -var368 : var368);
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                if (this.btTarget == null) {
                    this.btTarget = new tool.CPoint(0, 0);
                }
                var btTarget2: tool.CPoint;
                btTarget2 = this.btTarget;
                var walkY2: Int;
                walkY2 = this.aTarget.get_pf().walkY;
                btTarget2.cx = cast(x1, Int);
                btTarget2.cy = walkY2;
                var inf: Rows.MobSkillRow;
                inf = this.getEliteSkillInfos("aggressiveTeleport");
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + -2 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + -1 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + 1 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + 2 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    var var72: Bool;
                    if (!this.cd.fastCheck.exists(322961408) && e != this && e.life > 0 && !e.destroyed && e.aTarget == null && this._level.game.infection.mobTpWithNeighbourRange.isActive) {
                        var var742: Float;
                        if (e == null) {
                            var742 = 99999.0;
                        } else {
                            var var744: Float;
                            if (e == null) {
                                var744 = 99999.0;
                            } else {
                                var var754: Float;
                                var754 = this.cx + this.xr - (e.cx + e.xr);
                                var var769: Float;
                                var769 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                var744 = var754 * var754 + var769 * var769;
                            }
                            var742 = Math.sqrt(var744);
                        }
                        var72 = var742 < this._level.game.infection.mobTpWithNeighbourRange.value;
                    } else {
                        var72 = false;
                    }
                    if (var72) {
                        e.aTarget = this.aTarget;
                        if (e.canUseAggressiveTeleport()) {
                            this.aggressiveTeleportAi();
                        }
                    } else {
                        if (e != this && e.life > 0 && !e.destroyed && e._team == this._team && e.canUseAggressiveTeleport()) {
                            var ctlRate = e.cd;
                            e.cd._setF(320864256, cast(inf.props.lock, Float) * (0.8 + Math.random() * 0.3999999999999999) * ctlRate.baseFps, false);
                        }
                    }
                }
                this.aggrTeleport.prepare(null);
            }
        }
    }

    public function onEliteTeleport(r: Float): Void {
        this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.etTarget.cx + 0.5) * 24.0, (this.etTarget.cy + 0.5) * 24.0, 9711313);
        var var52: Int;
        if (this.etTarget.cx > this.cx) {
            var52 = 1;
        } else {
            if (this.cx > this.etTarget.cx) {
                var52 = -1;
            } else {
                var52 = this.dir;
            }
        }
        var var57: Int = (var52 < 0 ? -1 : 1);
        if (this.onDirChange != null && this.dir != var57) {
            this.onDirChange(var57);
        }
        @:bypassAccessor this.dir = var57;
        this.setPosCase(this.etTarget.cx, this.etTarget.cy, null, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_tp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.interruptRunningEliteSkills();
    }

    public function eliteTeleportAi(): Void {
        var var1: en.Mob = this;
        if (super.get_pf() == null || this.aTarget == null || this.aTarget.get_pf() == null) {
            return;
        }
        var var17: Bool;
        if (this.canTeleportNow() && !this.get_flying() && super.get_pf() != this.aTarget.get_pf()) {
            var aTarget2: Entity = this.aTarget;
            var var8: Float;
            if (aTarget2 == null) {
                var8 = 99999.0;
            } else {
                var var50: Float;
                if (aTarget2 == null) {
                    var50 = 99999.0;
                } else {
                    var var56: Float;
                    var56 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var var69: Float;
                    var69 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var50 = var56 * var56 + var69 * var69;
                }
                var8 = Math.sqrt(var50);
            }
            var17 = var8 <= 40.0;
        } else {
            var17 = false;
        }
        if (var17 && this.eTeleport.isReady() && !this.cd._hasSetF(325058560, 0.3 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(111149056)) {
            var pfCells: Array<Int> = ([] : Array<Int>);
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                var x2: Int;
                x2 = x.next();
                pfCells.push(x2);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
            for (var122 in 0...dh.elementsCount) {
                if (!dh.all[var122].out) {
                    var var128: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var128 = dh.all[var122];
                    var128.score += (cast(dh.all[var122].item, Int) == var1.aTarget.cx ? -10.0 : 0.0);
                }
            }
            for (var143 in 0...dh.elementsCount) {
                if (!dh.all[var143].out) {
                    var var159: Int;
                    var159 = (cast(dh.all[var143].item, Int) : Int) - var1.aTarget.cx;
                    var var161: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var161 = dh.all[var143];
                    var161.score += ((var159 < 0 ? -var159 : var159) < 3 ? -5.0 : 0.0);
                }
            }
            for (var172 in 0...dh.elementsCount) {
                if (!dh.all[var172].out) {
                    var item2: Int;
                    item2 = cast(dh.all[var172].item, Int);
                    var var188: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var188 = dh.all[var172];
                    var188.score += (var1.aTarget.dir == -1 && var1.aTarget.cx < item2 || var1.aTarget.dir == 1 && item2 < var1.aTarget.cx ? 3.0 : 0.0);
                }
            }
            for (var206 in 0...dh.elementsCount) {
                if (!dh.all[var206].out) {
                    var var222: Int;
                    var222 = (cast(dh.all[var206].item, Int) : Int) - var1.aTarget.cx;
                    var var225: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var225 = dh.all[var206];
                    var225.score += -(var222 < 0 ? -var222 : var222);
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                if (this.etTarget == null) {
                    this.etTarget = new tool.CPoint(0, 0);
                }
                var etTarget2: tool.CPoint;
                etTarget2 = this.etTarget;
                var walkY2: Int;
                walkY2 = this.aTarget.get_pf().walkY;
                etTarget2.cx = cast(x1, Int);
                etTarget2.cy = walkY2;
                this.eTeleport.prepare(null);
            }
        }
    }

    public function necromancedTeleportAi(): Void {
        if (this._level.game.hero == null) {
            return;
        }
        if (this.aTarget == null) {
            this.setAttackTarget(this._level.game.hero);
        }
        if (!(super.get_pf() != null && this.aTarget.get_pf() != null) || this._level.game.user.br_hasAggressiveMobs()) {
            return;
        }
        var var26: Bool;
        if (this.canTeleportNow() && !this.get_flying()) {
            var26 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var26 = false;
        }
        var var36: Bool;
        if (var26 && !this.aiLocked() && !this.moveBlocked() && this.aTarget.canBeDetected() && super.get_pf() != this.aTarget.get_pf()) {
            var aTarget2: Entity = this.aTarget;
            var var137: Float;
            if (aTarget2 == null) {
                var137 = 99999.0;
            } else {
                var var138: Float;
                if (aTarget2 == null) {
                    var138 = 99999.0;
                } else {
                    var var145: Float;
                    var145 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var var158: Float;
                    var158 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                    var138 = var145 * var145 + var158 * var158;
                }
                var137 = Math.sqrt(var138);
            }
            var36 = var137 <= 30.0;
        } else {
            var36 = false;
        }
        if (var36 && this.aggrTeleport.isReady() && !this.cd._hasSetF(318767104, 0.45 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(320864256)) {
            var pfCells: Array<Int> = ([] : Array<Int>);
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                var x2: Int;
                x2 = x.next();
                pfCells.push(x2);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var214 in 0...dhElementsCount) {
                if (!dh.all[var214].out) {
                    var var221: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var221 = dh.all[var214];
                    var score2: Float;
                    score2 = var221.score;
                    var gameCd: Cooldown;
                    gameCd = (this : Mob)._level.game.cd;
                    var var228: LevelMap;
                    var228 = ((this : Mob)._level == null ? null : (this : Mob)._level.map);
                    var var245: Int;
                    var245 = 83886080 | (cast(dh.all[var214].item, Int) + (this : Mob).aTarget.get_pf().walkY * var228.wid & 4194303);
                    var221.score = score2 + (gameCd.fastCheck.exists(var245) ? -20.0 : 0.0);
                }
            }
            for (var252 in 0...dh.elementsCount) {
                if (!dh.all[var252].out) {
                    var var261: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var261 = dh.all[var252];
                    var261.score += (cast(dh.all[var252].item, Int) == (this : Mob).aTarget.cx ? -10.0 : 0.0);
                }
            }
            for (var278 in 0...dh.elementsCount) {
                if (!dh.all[var278].out) {
                    var var294: Int;
                    var294 = (cast(dh.all[var278].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var var297: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var297 = dh.all[var278];
                    var297.score += ((var294 < 0 ? -var294 : var294) < 3 ? -5.0 : 0.0);
                }
            }
            for (var308 in 0...dh.elementsCount) {
                if (!dh.all[var308].out) {
                    var item2: Int;
                    item2 = cast(dh.all[var308].item, Int);
                    var var324: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var324 = dh.all[var308];
                    var324.score += ((this : Mob).aTarget.dir == -1 && (this : Mob).aTarget.cx < item2 || (this : Mob).aTarget.dir == 1 && item2 < (this : Mob).aTarget.cx ? 3.0 : 0.0);
                }
            }
            for (var342 in 0...dh.elementsCount) {
                if (!dh.all[var342].out) {
                    var var358: Int;
                    var358 = (cast(dh.all[var342].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var var361: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var361 = dh.all[var342];
                    var361.score += -(var358 < 0 ? -var358 : var358);
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                if (this.btTarget == null) {
                    this.btTarget = new tool.CPoint(0, 0);
                }
                var btTarget2: tool.CPoint;
                btTarget2 = this.btTarget;
                var walkY2: Int;
                walkY2 = this.aTarget.get_pf().walkY;
                btTarget2.cx = cast(x1, Int);
                btTarget2.cy = walkY2;
                var inf: Rows.MobSkillRow;
                inf = this.getEliteSkillInfos("necromancedTeleport");
                if (inf != null) {
                    this._level.game.cd._setCd(83886080 | (this.btTarget.cx + -2 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                    this._level.game.cd._setCd(83886080 | (this.btTarget.cx + -1 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                    this._level.game.cd._setCd(83886080 | (this.btTarget.cx + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                    this._level.game.cd._setCd(83886080 | (this.btTarget.cx + 1 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                    this._level.game.cd._setCd(83886080 | (this.btTarget.cx + 2 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                    for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                        if (e != this && e.life > 0 && !e.destroyed && e._team == this._team && e.canUseAggressiveTeleport()) {
                            var ctlRate = e.cd;
                            e.cd._setF(320864256, cast(inf.props.lock, Float) * (0.8 + Math.random() * 0.3999999999999999) * ctlRate.baseFps, false);
                        }
                    }
                    this.necroTeleport.prepare(null);
                }
            }
        }
    }

    public function eliteWakeUp(by: Entity): Void {
        if (this.affects[33].length <= 0) {
            return;
        }
        this.onEliteWakeUp();
        super.removeAllAffects(33);
        this._level.fx.eliteWakeUp((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null);
        this._level.viewport.shakeS(0.8, 0.8, 1.0);
        var var41: Null<Float> = 0.2;
        var var43: Null<Float> = 0.8;
        if (var43 == null) {
            var43 = 0.1;
        }
        if (var41 == null) {
            var41 = 0.35;
        }
        this._level.fx.customMask(7379394, cast(var41, Float), 0.04, cast(var43, Float), cast(var43, Float) * 1.5, null);
        this.setNemesisTarget(by);
        if (by != null) {
            this.lookAt(by);
        }
    }

    public function onEliteWakeUp(): Void {
    }

    public function eliteAnger(enableBump: Bool = false): Void {
        if (this.affects[35].length > 0) {
            return;
        }
        Boot.ME.slowMo(0.4, 0.2, null, null);
        var var41: Float = ((this : en.Mob).sprScaleX + (this : en.Mob).sprScaleY) * 0.5;
        (this : en.Mob).sprScaleX = (this : en.Mob).sprScaleY = var41 + 0.25;
        this._level.fx.eliteAnger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.setAffectS(34, 99999.0);
        this.setAffectS(8, 1.0);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/enm/enm_elite_phase.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        if (enableBump) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var67: tool.Team;
                var67 = this._team;
                e = var67.opponentsIterator.reset(var67);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                e1.setAffectS(8, 0.35);
                e1.bumpAwayFrom(this, 1.6, null);
            }
        }
    }

    public function getNearestEtheralDoor(): en.active.EtheralDoorSocle {
        var nearestDoor: en.active.EtheralDoorSocle = null;
        for (door in (cast pr.Level.inlineL41(this._level.entitiesByClass, 58953) : Array<en.active.EtheralDoorSocle>)) {
            var var20: Bool;
            if (nearestDoor != null) {
                var var11: Float;
                if (door == null) {
                    var11 = 99999.0;
                } else {
                    var var27: Float;
                    var27 = (this.cx + this.xr) * 24.0;
                    var var35: Float;
                    var35 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var41: Float;
                    var41 = (door.cx + door.xr) * 24.0;
                    var var49: Float;
                    var49 = (door.cy + door.yr) * 24.0 - door.hei * 0.5;
                    var11 = Math.sqrt((var27 - var41) * (var27 - var41) + (var35 - var49) * (var35 - var49));
                }
                var var58: Float;
                if (nearestDoor == null) {
                    var58 = 99999.0;
                } else {
                    var var64: Float;
                    var64 = (this.cx + this.xr) * 24.0;
                    var var74: Float;
                    var74 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var80: Float;
                    var80 = (nearestDoor.cx + nearestDoor.xr) * 24.0;
                    var var90: Float;
                    var90 = (nearestDoor.cy + nearestDoor.yr) * 24.0 - nearestDoor.hei * 0.5;
                    var58 = Math.sqrt((var64 - var80) * (var64 - var80) + (var74 - var90) * (var74 - var90));
                }
                var20 = var11 < var58;
            } else {
                var20 = true;
            }
            if (var20) {
                nearestDoor = door;
            }
        }
        return nearestDoor;
    }

    public function canBeBackStabbed(): Bool {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (!cast(this._infos.props.cannotBeBackstabbed, Bool)) {
            return this.affects[43].length <= 0;
        } else {
            return false;
        }
    }

    public override function canUpdate(): Bool {
        return super.canUpdate() || this.aTarget != null;
    }

    public function inDetectArea(e: Entity): Bool {
        var d: Float = (this._level.game.user.br_hasAggressiveMobs() || this.isFacing(e) ? this.detectRangeFacing : this.detectRangeBehind);
        if (this.affects[33].length > 0) {
            d = 4.0;
        }
        var var22: Bool;
        if (e.cy >= this.cy - 2 && e.cy <= this.cy + 1) {
            var var78: Float;
            if (e == null) {
                var78 = 99999.0;
            } else {
                var var79: Float;
                if (e == null) {
                    var79 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var86: Float;
                    var86 = this.cx + this.xr - (e.cx + e.xr);
                    var var99: Float;
                    var99 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    var79 = var86 * var86 + var99 * var99;
                }
                var78 = Math.sqrt(var79);
            }
            var22 = var78 <= d;
        } else {
            var22 = false;
        }
        var var134: Bool;
        if (var22) {
            var seeThroughOneWays2: Bool = this.seeThroughOneWays(e);
            var var28: Bool;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var var27: LevelMap;
                if (this._level == null) {
                    var27 = null;
                } else {
                    var27 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var28 = var27.hasColl(eCx, eCy);
            } else {
                var28 = false;
            }
            if (var28) {
                var134 = this.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var var143: Int;
                var143 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var156: Int;
                var156 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var165: Int;
                var165 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var var178: Int;
                var178 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var179: Int;
                    var179 = var143;
                    var var37: Int;
                    var37 = var156;
                    var var38: Int;
                    var38 = var165;
                    var var39: Int;
                    var39 = var178;
                    var var181: LevelMap;
                    if ((this : Entity)._level == null) {
                        var181 = null;
                    } else {
                        var181 = (this : Entity)._level.map;
                    }
                    var var30: LevelMap;
                    var var45: Bool;
                    if (!(var143 >= 0 && var143 < var181.wid && var156 >= 0 && var156 < var181.hei) || var181.hasColl(var143, var156) && var181.collisions[var143 + var156 * var181.wid] & 4 == 0) {
                        if (seeThroughOneWays2) {
                            if ((this : Entity)._level == null) {
                                var30 = null;
                            } else {
                                var30 = (this : Entity)._level.map;
                            }
                            if (var143 >= 0 && var143 < var30.wid && var156 >= 0 && var156 < var30.hei) {
                                if (var30.collisions[var143 + var156 * var30.wid] & 8 != 0) {
                                    if (var30.hasColl(var143, var156 + 1)) {
                                        var rtIndex = var156 - 1;
                                        var45 = var143 >= 0 && var143 < var30.wid && rtIndex >= 0 && rtIndex < var30.hei && var30.collisions[var143 + (rtIndex) * var30.wid] & 512 != 0;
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
                    var var47: Bool;
                    if (!var45) {
                        var var267: LevelMap;
                        if ((this : Entity)._level == null) {
                            var267 = null;
                        } else {
                            var267 = (this : Entity)._level.map;
                        }
                        var var269: Int;
                        var269 = cast(rtLimit0, Int);
                        var var272: Int;
                        var272 = var143 + var156 * var267.wid;
                        if (var272 >= var267.fastSpots.length) {
                            var47 = false;
                        } else {
                            var var48: SpotFlags;
                            var48 = var267.fastSpots[var272];
                            if (var48 != null && (var269 > 31 ? var48.high : var48.low) & 1 << var269 != 0) { var47 = true; } else { var47 = false; }
                        }
                    } else {
                        var47 = true;
                    }
                    var var396: Bool;
                    if (var47) {
                        var var286: LevelMap;
                        if ((this : Entity)._level == null) {
                            var286 = null;
                        } else {
                            var286 = (this : Entity)._level.map;
                        }
                        var var43: LevelMap;
                        var var49: Bool;
                        if (!(var165 >= 0 && var165 < var286.wid && var178 >= 0 && var178 < var286.hei) || var286.hasColl(var165, var178) && var286.collisions[var165 + var178 * var286.wid] & 4 == 0) {
                            if (seeThroughOneWays2) {
                                if ((this : Entity)._level == null) {
                                    var43 = null;
                                } else {
                                    var43 = (this : Entity)._level.map;
                                }
                                if (var165 >= 0 && var165 < var43.wid && var178 >= 0 && var178 < var43.hei) {
                                    if (var43.collisions[var165 + var178 * var43.wid] & 8 != 0) {
                                        if (var43.hasColl(var165, var178 + 1)) {
                                            var rtIndex = var178 - 1;
                                            var49 = var165 >= 0 && var165 < var43.wid && rtIndex >= 0 && rtIndex < var43.hei && var43.collisions[var165 + (rtIndex) * var43.wid] & 512 != 0;
                                        } else {
                                            var49 = true;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = false;
                            }
                        } else {
                            var49 = true;
                        }
                        var var50: Bool;
                        if (!var49) {
                            var var377: LevelMap;
                            if ((this : Entity)._level == null) {
                                var377 = null;
                            } else {
                                var377 = (this : Entity)._level.map;
                            }
                            var var379: Int;
                            var379 = cast(rtLimit0, Int);
                            var var382: Int;
                            var382 = var165 + var178 * var377.wid;
                            if (var382 >= var377.fastSpots.length) {
                                var50 = false;
                            } else {
                                var var387: SpotFlags;
                                var387 = var377.fastSpots[var382];
                                if (var387 != null && (var379 > 31 ? var387.high : var387.low) & 1 << var379 != 0) { var50 = true; } else { var50 = false; }
                            }
                        } else {
                            var50 = true;
                        }
                        var396 = !var50;
                    } else {
                        var396 = true;
                    }
                    if (var396) {
                        var134 = false;
                    } else {
                        var var399: Int;
                        var399 = var178 - var156;
                        var var400: Int;
                        var400 = var165 - var143;
                        var var402: Int;
                        var402 = (var399 < 0 ? -var399 : var399);
                        var var404: Int;
                        var404 = (var400 < 0 ? -var400 : var400);
                        var var405: Bool;
                        var405 = var402 > var404;
                        if (var405) {
                            var179 = var156;
                            var37 = var143;
                            var38 = var178;
                            var39 = var165;
                        }
                        if (var38 < var179) {
                            var var406: Int;
                            var406 = var179;
                            var179 = var38;
                            var38 = var406;
                            var var407: Int;
                            var407 = var37;
                            var37 = var39;
                            var39 = var407;
                        }
                        var var408: Int;
                        var408 = var38 - var179;
                        var var409: Int;
                        var409 = var39 - var37;
                        var var411: Int;
                        var var411T: Int = (var409 < 0 ? -var409 : var409);
                        var411 = Math.floor(var411T);
                        var var415: Int;
                        var415 = Math.floor(var408 / 2.0);
                        var var54: Int;
                        var54 = var37;
                        var var55: Int;
                        var55 = (var37 < var39 ? 1 : -1);
                        var var416: Bool;
                        var416 = true;
                        if (var405) {
                            var var57: Int;
                            for (var417 in var179...(var38 + 1)) {
                                var var419: LevelMap;
                                if (rtOwner0._level == null) {
                                    var419 = null;
                                } else {
                                    var419 = rtOwner0._level.map;
                                }
                                var var452: LevelMap;
                                var var63: Bool;
                                if (!(var54 >= 0 && var54 < var419.wid && var417 >= 0 && var417 < var419.hei) || (var54 >= 0 && var54 < var419.wid && var417 >= 0 && var417 < var419.hei ? var419.collisions[var54 + var417 * var419.wid] & 1 != 0 : true) && var419.collisions[var54 + var417 * var419.wid] & 4 == 0) {
                                    if (seeThroughOneWays2) {
                                        if (rtOwner0._level == null) {
                                            var452 = null;
                                        } else {
                                            var452 = rtOwner0._level.map;
                                        }
                                        if (var54 >= 0 && var54 < var452.wid && var417 >= 0 && var417 < var452.hei) {
                                            if (var452.collisions[var54 + var417 * var452.wid] & 8 != 0) {
                                                if (var452.hasColl(var54, var417 + 1)) {
                                                    var rtIndex = var417 - 1;
                                                    var63 = var54 >= 0 && var54 < var452.wid && rtIndex >= 0 && rtIndex < var452.hei && var452.collisions[var54 + (rtIndex) * var452.wid] & 512 != 0;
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
                                        var63 = false;
                                    }
                                } else {
                                    var63 = true;
                                }
                                var var65: Bool;
                                if (!var63) {
                                    var var506: LevelMap;
                                    if (rtOwner0._level == null) {
                                        var506 = null;
                                    } else {
                                        var506 = rtOwner0._level.map;
                                    }
                                    var var508: Int;
                                    var508 = cast(rtLimit0, Int);
                                    var wid4: Int;
                                    var var511: Int;
                                    var511 = var54 + var417 * var506.wid;
                                    if (var511 >= var506.fastSpots.length) {
                                        var65 = false;
                                    } else {
                                        var var516: SpotFlags;
                                        var516 = var506.fastSpots[var511];
                                        if (var516 != null && (var508 > 31 ? var516.high : var516.low) & 1 << var508 != 0) { var65 = true; } else { var65 = false; }
                                    }
                                } else {
                                    var65 = true;
                                }
                                if (!var65) {
                                    var416 = false;
                                    break;
                                }
                                var var526: Int;
                                var526 = var415 - var411;
                                var415 = var526;
                                if (var526 < 0) {
                                    var54 += var55;
                                    var415 += var408;
                                }
                            }
                        } else {
                            var var532: Int;
                            for (var533 in var179...(var38 + 1)) {
                                var var535: LevelMap;
                                if (rtOwner0._level == null) {
                                    var535 = null;
                                } else {
                                    var535 = rtOwner0._level.map;
                                }
                                var var571: LevelMap;
                                var var626: Bool;
                                if (!(var533 >= 0 && var533 < var535.wid && var54 >= 0 && var54 < var535.hei) || (var533 >= 0 && var533 < var535.wid && var54 >= 0 && var54 < var535.hei ? var535.collisions[var533 + var54 * var535.wid] & 1 != 0 : true) && var535.collisions[var533 + var54 * var535.wid] & 4 == 0) {
                                    if (seeThroughOneWays2) {
                                        if (rtOwner0._level == null) {
                                            var571 = null;
                                        } else {
                                            var571 = rtOwner0._level.map;
                                        }
                                        if (var533 >= 0 && var533 < var571.wid && var54 >= 0 && var54 < var571.hei) {
                                            if (var571.collisions[var533 + var54 * var571.wid] & 8 != 0) {
                                                if (var571.hasColl(var533, var54 + 1)) {
                                                    var rtIndex = var54 - 1;
                                                    var626 = var533 >= 0 && var533 < var571.wid && rtIndex >= 0 && rtIndex < var571.hei && var571.collisions[var533 + (rtIndex) * var571.wid] & 512 != 0;
                                                } else {
                                                    var626 = true;
                                                }
                                            } else {
                                                var626 = false;
                                            }
                                        } else {
                                            var626 = false;
                                        }
                                    } else {
                                        var626 = false;
                                    }
                                } else {
                                    var626 = true;
                                }
                                var var636: Bool;
                                if (!var626) {
                                    var var628: LevelMap;
                                    if (rtOwner0._level == null) {
                                        var628 = null;
                                    } else {
                                        var628 = rtOwner0._level.map;
                                    }
                                    var var630: Int;
                                    var630 = cast(rtLimit0, Int);
                                    var wid7: Int;
                                    var var633: Int;
                                    var633 = var533 + var54 * var628.wid;
                                    if (var633 >= var628.fastSpots.length) {
                                        var636 = false;
                                    } else {
                                        var var639: SpotFlags;
                                        var639 = var628.fastSpots[var633];
                                        if (var639 != null && (var630 > 31 ? var639.high : var639.low) & 1 << var630 != 0) { var636 = true; } else { var636 = false; }
                                    }
                                } else {
                                    var636 = true;
                                }
                                if (!var636) {
                                    var416 = false;
                                    break;
                                }
                                var var649: Int;
                                var649 = var415 - var411;
                                var415 = var649;
                                if (var649 < 0) {
                                    var54 += var55;
                                    var415 += var408;
                                }
                            }
                        }
                        var134 = var416;
                    }
                } else {
                    var var653: Int;
                    var653 = var143;
                    var var654: Int;
                    var654 = var156;
                    var var655: Int;
                    var655 = var165;
                    var var656: Int;
                    var656 = var178;
                    var var66: ((Int, Int) -> Bool);
                    if (seeThroughOneWays2) {
                        var66 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var66 = this.isPositionEmpty;
                    }
                    if (!(var66(var143, var156) && var66(var165, var178))) {
                        var134 = false;
                    } else {
                        var var660: Int;
                        var660 = var178 - var156;
                        var var661: Int;
                        var661 = var165 - var143;
                        var var663: Int;
                        var663 = (var660 < 0 ? -var660 : var660);
                        var var665: Int;
                        var665 = (var661 < 0 ? -var661 : var661);
                        var var666: Bool;
                        var666 = var663 > var665;
                        if (var666) {
                            var653 = var156;
                            var654 = var143;
                            var655 = var178;
                            var656 = var165;
                        }
                        if (var655 < var653) {
                            var var667: Int;
                            var667 = var653;
                            var653 = var655;
                            var655 = var667;
                            var var668: Int;
                            var668 = var654;
                            var654 = var656;
                            var656 = var668;
                        }
                        var var669: Int;
                        var669 = var655 - var653;
                        var var670: Int;
                        var670 = var656 - var654;
                        var var674: Int;
                        var var674T: Int = (var670 < 0 ? -var670 : var670);
                        var674 = Math.floor(var674T);
                        var var678: Int;
                        var678 = Math.floor(var669 / 2.0);
                        var var679: Int;
                        var679 = var654;
                        var var680: Int;
                        var680 = (var654 < var656 ? 1 : -1);
                        var var681: Bool;
                        var681 = true;
                        if (var666) {
                            var var684: Int;
                            for (var685 in var653...(var655 + 1)) {
                                if (!var66(var679, var685)) {
                                    var681 = false;
                                    break;
                                }
                                var var688: Int;
                                var688 = var678 - var674;
                                var678 = var688;
                                if (var688 < 0) {
                                    var679 += var680;
                                    var678 += var669;
                                }
                            }
                        } else {
                            var var694: Int;
                            for (var695 in var653...(var655 + 1)) {
                                if (!var66(var695, var679)) {
                                    var681 = false;
                                    break;
                                }
                                var var698: Int;
                                var698 = var678 - var674;
                                var678 = var698;
                                if (var698 < 0) {
                                    var679 += var680;
                                    var678 += var669;
                                }
                            }
                        }
                        var134 = var681;
                    }
                }
            }
        } else {
            var134 = false;
        }
        var var704: LevelMap;
        if (var134) {
            if (this._level == null) {
                var704 = null;
            } else {
                var704 = this._level.map;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            return !(var704.hasColl(eCx2, eCy2));
        }
        return false;
    }

    public function updateThreat(): Void {
        var i: Int = this.threatList.length - 1;
        while (i > -1) {
            var t: en.Mob.MobThreat;
            t = this.threatList[i];
            if (t.e.life > 0 && t.e._targetable && super.isOpponent(t.e) && t.e.canBeHitBy(this)) {
                if (t.e.affects[48].length > 0) {
                    this.threatList.remove(t);
                } else if (!this.cd.fastCheck.exists(106954752 | (t.e.__uid & 2097151))) {
                    this.reduceThreat(t.e, this.threatDecrease / 30.0);
                }
            } else {
                this.threatList.remove(t);
            }
            i--;
        }
        var o: tool.Team.TeamIterator;
        if (this._team == null) {
            o = null;
        } else {
            var var59: tool.Team = this._team;
            o = var59.opponentsIterator.reset(var59);
        }
        while (o.hasNext()) {
            var o11: Entity;
            o11 = o.next();
            if (!this.isUnconscious() || this.affects[33].length > 0) {
                if (this.inDetectArea(o11) && o11.canBeDetected()) {
                    if (o11.affects[76].length <= 0) {
                        this.eliteWakeUp(o11);
                        this.addThreat(o11, this.threatIncrementStep / 30.0, this.threatMaxScore);
                    }
                }
            }
        }
        if (this.threatList.length > 0) {
            this.threatList.sort((a, b) -> -Reflect.compare(a.score, b.score));
        }
        var minScore: Float = 1.0;
        if (this.aTarget != null) {
            if (this.aTarget.destroyed || this.aTarget.life <= 0 || !(this.aTarget.canBeDetected() || this.aTarget == this.nemesisTarget)) {
                if (this.hasSkillCharging()) {
                    this.interruptSkills();
                }
                this.setAttackTarget(null);
            } else {
                for (o1 in this.threatList) {
                    if (o1.e == this.aTarget) {
                        minScore = o1.score * this.threatChangeTargetThreshold;
                        break;
                    }
                }
            }
        }
        if (!this.aiLocked()) {
            for (o1 in this.threatList) {
                if (o1.score < minScore) {
                    break;
                }
                var o1E: Entity;
                o1E = o1.e;
                var var118: Float;
                if (o1E == null) {
                    var118 = 99999.0;
                } else {
                    var var119: Float;
                    if (o1E == null) {
                        var119 = 99999.0;
                    } else {
                        var var126: Float;
                        var126 = this.cx + this.xr - (o1E.cx + o1E.xr);
                        var var139: Float;
                        var139 = this.cy + this.yr - 0.020833333333333332 * this.hei - (o1E.cy + o1E.yr - 0.020833333333333332 * o1E.hei);
                        var119 = var126 * var126 + var139 * var139;
                    }
                    var118 = Math.sqrt(var119);
                }
                if (this.threatDistanceAttack >= var118 && o1.e.canBeDetected()) {
                    this.setAttackTarget(o1.e);
                    break;
                }
            }
        }
    }

    public override function canBeDetected(): Bool {
        var var8: Bool;
        if (super.canBeDetected() && !this.hidden) {
            var8 = this.cd != null && this.cd.fastCheck.exists(46137344);
        } else {
            return false;
        }
        return !var8;
    }

    public function canBeRevealedBy(h: en.Hero): Bool {
        var var5: Float;
        var var19: Float;
        var var32: Float;
        var var13: Bool;
        var var38: Float;
        var var48: Float;
        var var63: Float;
        if (h.canBeDetected()) {
            if (h.get_pf() == super.get_pf()) {
                if (h == null) {
                    var5 = 99999.0;
                } else {
                    var19 = this.cx + this.xr - (h.cx + h.xr);
                    var32 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var5 = var19 * var19 + var32 * var32;
                }
                var13 = var5 <= 81.0;
            } else {
                var13 = false;
            }
        } else {
            return false;
        }
        if (!var13) {
            if (h == null) {
                var38 = 99999.0;
            } else {
                var48 = this.cx + this.xr - (h.cx + h.xr);
                var63 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var38 = var48 * var48 + var63 * var63;
            }
        } else {
            return true;
        }
        return var38 <= 25.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (!this.isOutOfGame) {
            super.cancelVelocities();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.life > 0 && !this.destroyed) {
            if (this.nemesisTarget != null && this.nemesisTarget.life <= 0) {
                this.nemesisTarget = null;
            }
            this.updateThreat();
            if (this.aTarget != null && !this.aTarget.destroyed && !this.aTarget.canBeDetected() && this.aTarget != this.nemesisTarget) {
                this.setAttackTarget(null);
            }
            var var96: Bool;
            if (this._level.game.user.br_hasAggressiveMobs() && this.nemesisTarget == null && this.aTarget != null && this._team == this._level.teamMob && this._level.game.hero != null) {
                var gameHero: en.Hero = this._level.game.hero;
                var96 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                var96 = false;
            }
            var var22: Bool;
            if (var96 && this._level.game.hero.canBeDetected()) {
                var gameHero2: en.Hero = this._level.game.hero;
                var var14: Float;
                if (gameHero2 == null) {
                    var14 = 99999.0;
                } else {
                    var var15: Float;
                    if (gameHero2 == null) {
                        var15 = 99999.0;
                    } else {
                        var var110: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                        var var123: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                        var15 = var110 * var110 + var123 * var123;
                    }
                    var14 = Math.sqrt(var15);
                }
                var22 = var14 <= 9.0;
            } else {
                var22 = false;
            }
            if (var22) {
                this.setNemesisTarget(this._level.game.hero);
            }
            var var138: Bool;
            if (this.aTarget != this.nemesisTarget && this.nemesisTarget != null) {
                var nemesisTarget2: Entity = this.nemesisTarget;
                var138 = nemesisTarget2.life > 0 && !nemesisTarget2.destroyed;
            } else {
                var138 = false;
            }
            var var30: Bool;
            if (var138) {
                if (!this.nemesisTarget.canBeDetected()) {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var30 = this._infos.genTags & 1 << 2 != 0;
                } else {
                    var30 = true;
                }
            } else {
                var30 = false;
            }
            if (var30) {
                this.setNemesisTarget(this.nemesisTarget);
            }
            if (this.elite) {
                this.setAffectS(49, 1.0);
            }
        }
        if (!this.destroyed && !this.isUnconscious()) {
            if (this.delayedVolte != null) {
                if (!this.aiLocked()) {
                    var delayedVolte2: { var dir: Int; var tf: Int; };
                    delayedVolte2 = this.delayedVolte;
                    delayedVolte2.tf--;
                    if (this.delayedVolte.tf <= 0) {
                        var var164: Int = (this.delayedVolte.dir >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != var164) {
                            this.onDirChange(var164);
                        }
                        @:bypassAccessor this.dir = var164;
                        if (this.delayedVolte != null) {
                            this.onDelayedVolteCancel();
                            this.delayedVolte = null;
                        }
                        this.onDelayedVolteDone();
                    }
                }
            } else {
                if (!this.aiLocked()) {
                    this.behaviourAi();
                    if (this.canUseAggressiveTeleport()) {
                        this.aggressiveTeleportAi();
                    }
                    var var186: Bool;
                    if (this.elite) {
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        var186 = this._infos.genTags & 1 << 7 == 0;
                    } else {
                        var186 = false;
                    }
                    if (var186) {
                        if (this.affects[34].length > 0 || this._level.game.user.br_hasAggressiveMobs()) {
                            this.eliteTeleportAi();
                        }
                    }
                    if (this.affects[79].length > 0) {
                        this.necromancedTeleportAi();
                    }
                }
                if (!this.cd.fastCheck.exists(327155712) && this.queuedOldSkill != null) {
                    this.resetQueuedOldSkill();
                }
                if (this.queuedOldSkill != null && (this.cd == null || !this.cd.fastCheck.exists(46137344)) && this.life > 0 && !this.destroyed && !this.aiLocked()) {
                    if (this.affects[23].length <= 0 && this.queuedOldSkill.a.canUse() && (!this.queuedOldSkill.reqTargetInArea || this.queuedOldSkill.a.getTouchingAreaFor(this.aTarget) != null)) {
                        var q: { @:optional var a: tool.skill.OldMobSkill; @:optional var data: Null<Int>; var reqTargetInArea: Bool; };
                        q = this.queuedOldSkill;
                        this.resetQueuedOldSkill();
                        q.a.prepareOnOwnerTarget(true, q.data);
                    }
                }
                if (this.delayedVolte == null && !this.moveBlocked()) {
                    this.move.update();
                }
            }
        }
        var var301: Bool;
        if (this.affects[15].length > 0) {
            var301 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var301 = false;
        }
        if (var301 && !this.cd.fastCheck.exists(331350016)) {
            var cd2: tool.Cooldown = this.cd;
            var ctlRate = this.cd;
            cd2._setF(331350016, (0.3 + Math.random() * 0.5) * ctlRate.baseFps, false);
            super.recoil(this.dir * (1.0 + Math.random()));
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var379: Bool;
        if (this._infos.genTags & 1 << 2 == 0 && this.collisionMode != CollisionMode.None && this.collisionMode != CollisionMode.IgnoreWalls) {
            var var359: LevelMap = (this._level == null ? null : this._level.map);
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            var379 = var359.hasColl(cx3, cy2);
        } else {
            var379 = false;
        }
        if (var379 && !this.canCrawlThrought(this.cx, this.cy)) {
            if (!this.cd.fastCheck.exists(333447168)) {
                var cd3: tool.Cooldown = this.cd;
                cd3._setF(333447168, 99999.0 * this.cd.baseFps, false);
                var cd4: tool.Cooldown = this.cd;
                cd4._setF(335544320, 2.0 * this.cd.baseFps, false);
            }
            if (!this.cd.fastCheck.exists(335544320) && !this.cd._hasSetF(337641472, this.cd.baseFps, false)) {
                tool.atk.AttackUtils.createFromHeroAndHit(null, 250, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this);
            }
        }
        var var522: Bool;
        if (this.cd.fastCheck.exists(333447168)) {
            var var501: LevelMap = (this._level == null ? null : this._level.map);
            var cx4: Int = this.cx;
            var cy3: Int = this.cy;
            var522 = !(var501.hasColl(cx4, cy3));
        } else {
            var522 = false;
        }
        if (var522) {
            var cd6: tool.Cooldown = this.cd;
            cd6._unsetK(333447168);
        }
        if (this.breachDamage > 0.0 && !this.hasSkillCharging()) {
            this.breachDamage -= this.breachDamageReduction / 30.0;
            if (this.breachDamage < 0.0) {
                this.breachDamage = 0.0;
            }
        }
        if (this.cd != null && this.cd.fastCheck.exists(46137344)) {
            if (this.affects[88].length > 0) {
                this.setAffectS(30, 99999.0);
                this.kill();
            } else {
                if (!this.cd.fastCheck.exists(339738624) && this.revive.isReady()) {
                    this.revive.prepare(null);
                }
            }
        }
        var var593: Bool;
        if (this.get_flying()) {
            var var572: LevelMap = (this._level == null ? null : this._level.map);
            var cx5: Int = this.cx;
            var cy4: Int = this.cy;
            var593 = !(var572.hasColl(cx5, cy4));
        } else {
            var593 = false;
        }
        if (var593) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            lastStablePt2.cx = this.cx;
            lastStablePt2.cy = this.cy;
        }
        if (this._level.game.hasCinematic()) {
            this.setAffectS(9, 1.0);
            if (this.elite && !this.cd._hasSetF(341835776, 0.2 * this.cd.baseFps, false)) {
                this.interruptRunningEliteSkills();
            }
        }
        if (this.hidden && this.elite) {
            this.reveal();
        } else {
            if (this.hidden) {
                if (this.affects[8].length <= 0 && !this.cd.fastCheck.exists(343932928)) {
                    for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                        if (this.canBeRevealedBy(h)) {
                            this.revealer = h;
                            this.onDetectRevealer(h);
                        }
                    }
                }
            }
        }
        this.minimapTracking();
        if (this._team == this._level.teamMob) {
            var var667: pr.Level = this._level;
            var cx6: Int = this.cx;
            var cy5: Int = this.cy;
            var ctlMap9831 = var667.map;
            var var67: tool.LevelAreaAffect = (cx6 >= 0 && cx6 < ctlMap9831.wid && cy5 >= 0 && cy5 < ctlMap9831.hei ? var667.fastAoeAccess[cx6 + cy5 * var667.map.wid] : null);
            if (var67 != null) {
                var var66: pr.Level = this._level;
                var cx7: Int = this.cx;
                var cy6: Int = this.cy;
                var ctlMap10151 = var66.map;
                var var695: tool.LevelAreaAffect = (cx7 >= 0 && cx7 < ctlMap10151.wid && cy6 >= 0 && cy6 < ctlMap10151.hei ? var66.fastAoeAccess[cx7 + cy6 * var66.map.wid] : null);
                var695.applyTo(this);
            }
            var var698: pr.Level = this._level;
            var cx8: Int = this.cx;
            var var702: Int = this.cy - 1;
            var ctlMap10483 = var698.map;
            var var714: tool.LevelAreaAffect = (cx8 >= 0 && cx8 < ctlMap10483.wid && var702 >= 0 && var702 < ctlMap10483.hei ? var698.fastAoeAccess[cx8 + var702 * var698.map.wid] : null);
            if (var714 != null) {
                var var68: pr.Level = this._level;
                var cx9: Int = this.cx;
                var var720: Int = this.cy - 1;
                var ctlMap10821 = var68.map;
                var var729: tool.LevelAreaAffect = (cx9 >= 0 && cx9 < ctlMap10821.wid && var720 >= 0 && var720 < ctlMap10821.hei ? var68.fastAoeAccess[cx9 + var720 * var68.map.wid] : null);
                var729.applyTo(this);
            }
        }
        if (this.elite) {
            if (this.affects[35].length <= 0) {
                if (this.affects[34].length <= 0 && super.getLifeRatio() <= 0.55) {
                    this.eliteAnger();
                }
            }
            if (this.eSpecialAtkUpdate != null && this.life > 0 && !this.destroyed && !this.cd.fastCheck.exists(62914560)) {
                this.eSpecialAtkUpdate();
            }
        }
    }

    public override function onEnterWater(): Void {
        super.onEnterWater();
        super.removeAllAffects(137);
    }

    public override function onLeaveWater(): Void {
        super.onLeaveWater();
        this.setAffectS(137, this.wetStatusDuration, cast 0, null);
    }

    public function chooseAnchoredPoint(pawRadius: Int, ang: Null<Float>, offset: tool.FPoint): tool.FPoint {
        var self = this;
        var cellX: Int = (offset != null ? Std.int(offset.x / 24.0) : this.cx);
        var cellY: Int = (offset != null ? Std.int(offset.y / 24.0) : Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0));
        var pixelX: Float = (offset != null ? offset.x : (this.cx + this.xr) * 24.0);
        var pixelY: Float = (offset != null ? offset.y : (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var pts: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
        for (var22 in Bresenham.getDisc(cellX, cellY, pawRadius)) {
            var var99: Bool;
            if (self.sightCheckCase(var22.x, var22.y, (null : Null<Int>))) {
                var var27: LevelMap = (self._level == null ? null : self._level.map);
                var x2: Int = var22.x;
                var y2: Int = var22.y;
                var99 = !(var27.hasColl(x2, y2));
            } else {
                var99 = false;
            }
            var var190: Bool;
            if (var99) {
                var var101: LevelMap = (self._level == null ? null : self._level.map);
                var x3: Int = var22.x;
                var var106: Int = var22.y - 1;
                var var35: Bool;
                if (!(var101.hasColl(x3, var106))) {
                    var var31: LevelMap = (self._level == null ? null : self._level.map);
                    var x4: Int = var22.x;
                    var var129: Int = var22.y + 1;
                    var35 = var31.hasColl(x4, var129);
                } else {
                    var35 = true;
                }
                var var38: Bool;
                if (!var35) {
                    var var145: LevelMap = (self._level == null ? null : self._level.map);
                    var var149: Int = var22.x + 1;
                    var y3: Int = var22.y;
                    var38 = var145.hasColl(var149, y3);
                } else {
                    var38 = true;
                }
                if (!var38) {
                    var var168: LevelMap = (self._level == null ? null : self._level.map);
                    var var172: Int = var22.x - 1;
                    var y4: Int = var22.y;
                    var190 = var168.hasColl(var172, y4);
                } else {
                    var190 = true;
                }
            } else {
                var190 = false;
            }
            if (var190) {
                pts.push(var22);
            }
        }
        if (ang == null) {
            ang = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
            var var202: Float = Math.PI / 2.0;
            var var213: Float = cast(ang, Float) + Math.random() * var202 * (Std.random(2) * 2 - 1);
            ang = var213;
        }
        var dirVector: tool.FPoint = new tool.FPoint(Math.cos(cast(ang, Float)), Math.sin(cast(ang, Float)));
        dirVector.normalize();
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
        dh.remove(function(element1) return (element1.x - cellX) * (element1.x - cellX) + (element1.y - cellY) * (element1.y - cellY) > pawRadius * pawRadius);
        dh.score(function(element2) {
            var fPoint: tool.FPoint = new tool.FPoint(element2.x * 24 - pixelX, element2.y * 24 - pixelY);
            fPoint.normalize();
            return fPoint.dot(dirVector) * 10.0;
        });
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt == null) {
            return new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
        return this.snap(pt);
    }

    public function chooseRandomAnchoredPoint(pawRadius: Int): tool.FPoint {
        var self = this;
        var var18: LevelMap;
        var var60: Bool;
        var var62: LevelMap;
        var var22: LevelMap;
        var var26: Bool;
        var var106: LevelMap;
        var var29: Bool;
        var var129: LevelMap;
        var var151: Bool;
        var var185: Bool;
        var pts: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
        for (var13 in Bresenham.getDisc(this.cx, this.cy, pawRadius)) {
            if (self.sightCheckCase(var13.x, var13.y, (null : Null<Int>))) {
                if (self._level == null) {
                    var18 = null;
                } else {
                    var18 = self._level.map;
                }
                var x2: Int = var13.x;
                var y2: Int = var13.y;
                var60 = !(var18.hasColl(x2, y2));
            } else {
                var60 = false;
            }
            if (!(var60)) {
                var151 = false;
            } else {
                if (self._level == null) {
                    var62 = null;
                } else {
                    var62 = self._level.map;
                }
                var x3: Int = var13.x;
                var var67: Int = var13.y - 1;
                if (!(var62.hasColl(x3, var67))) {
                    if (self._level == null) {
                        var22 = null;
                    } else {
                        var22 = self._level.map;
                    }
                    var x4: Int = var13.x;
                    var var90: Int = var13.y + 1;
                    var26 = var22.hasColl(x4, var90);
                } else {
                    var26 = true;
                }
                if (!var26) {
                    if (self._level == null) {
                        var106 = null;
                    } else {
                        var106 = self._level.map;
                    }
                    var var110: Int = var13.x + 1;
                    var y3: Int = var13.y;
                    var29 = var106.hasColl(var110, y3);
                } else {
                    var29 = true;
                }
                if (!var29) {
                    if (self._level == null) {
                        var129 = null;
                    } else {
                        var129 = self._level.map;
                    }
                    var var133: Int = var13.x - 1;
                    var y4: Int = var13.y;
                    var151 = var129.hasColl(var133, y4);
                } else {
                    var151 = true;
                }
            }
            if (var151) {
                pts.push(var13);
            }
        }
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
        for (var157 in 0...dh.elementsCount) {
            if (!dh.all[var157].out) {
                var item2: h2d.col.IPoint = dh.all[var157].item;
                var185 = (item2.x - self.cx) * (item2.x - self.cx) + (item2.y - self.cy) * (item2.y - self.cy) > pawRadius * pawRadius;
            } else {
                var185 = false;
            }
            if (var185) {
                dh.all[var157].out = true;
            }
        }
        dh.score(function(element1) {
            element1;
            return Std.random(11);
        });
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt == null) {
            return new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
        return this.snap(pt);
    }

    public function snap(pt: { var x: Int; var y: Int; }): tool.FPoint {
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var ptX: Int = pt.x;
        var var29: Int = pt.y - 1;
        if (var2.hasColl(ptX, var29)) {
            var var44: Int = pt.x * 24;
            var var45: Float = Math.random() * 22.0;
            return new tool.FPoint(var44 + (1.0 + var45), pt.y * 24 - this.pawGroundOffset);
        }
        var var10: LevelMap = (this._level == null ? null : this._level.map);
        var ptX2: Int = pt.x;
        var var59: Int = pt.y + 1;
        if (var10.hasColl(ptX2, var59)) {
            var var78: Int = pt.x * 24;
            var var83: Float = Math.random() * 22.0;
            return new tool.FPoint(var78 + (1.0 + var83), (pt.y + 1) * 24 + this.pawGroundOffset);
        }
        var var20: LevelMap = (this._level == null ? null : this._level.map);
        var var98: Int = pt.x - 1;
        var ptY: Int = pt.y;
        if (var20.hasColl(var98, ptY)) {
            var var121: Float = pt.x * 24 - this.pawGroundOffset;
            var var124: Int = pt.y * 24;
            var var128: Float = Math.random() * 22.0;
            return new tool.FPoint(var121, var124 + (1.0 + var128));
        }
        var var23: LevelMap = (this._level == null ? null : this._level.map);
        var var135: Int = pt.x + 1;
        var ptY2: Int = pt.y;
        if (var23.hasColl(var135, ptY2)) {
            var var160: Float = (pt.x + 1) * 24 + this.pawGroundOffset;
            var var163: Int = pt.y * 24;
            var var168: Float = Math.random() * 22.0;
            return new tool.FPoint(var160, var163 + (1.0 + var168));
        }
        return new tool.FPoint((pt.x + 0.5) * 24.0, (pt.y + 0.5) * 24.0);
    }

    public function canMovePaws(): Bool {
        if (this.delayedVolte == null && !this.hasSkillCharging() && !this.aiLocked()) {
            return !this.moveBlocked();
        }
        return false;
    }

    public function shootXHook(): Float {
        return this.get_shootX();
    }

    public function shootYHook(): Float {
        return this.get_shootY();
    }

    public override function destroy(): Void {
        if (this.oldSkills != null) {
            for (skill in this.oldSkills) {
                if (!skill.destroyed) {
                    skill.destroyed = true;
                }
            }
        }
        if (this.skills != null) {
            for (skill1 in this.skills) {
                if (!skill1.destroyed) {
                    skill1.destroyed = true;
                }
            }
        }
        super.destroy();
    }


    public override function getEntityCLIDS(): Array<Int> {
        return en.Mob.__eclids;
    }

    @:generated public static function __anon_19349(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var amazonBrutal: en.mob.AmazonBrutal = new en.mob.AmazonBrutal(lvl, x, y, dmg, life, false);
        amazonBrutal.init();
        return amazonBrutal;
    }

    @:generated public static function __anon_19350(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var amazonSurvival: en.mob.AmazonSurvival = new en.mob.AmazonSurvival(lvl, x, y, dmg, life, false);
        amazonSurvival.init();
        return amazonSurvival;
    }

    @:generated public static function __anon_19351(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var amazonTactic: en.mob.AmazonTactic = new en.mob.AmazonTactic(lvl, x, y, dmg, life, false);
        amazonTactic.init();
        return amazonTactic;
    }

    @:generated public static function __anon_19638(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var boilerRoom: en.mob.BoilerRoom = new en.mob.BoilerRoom(lvl, x, y, dmg, life, true);
        boilerRoom.init();
        return boilerRoom;
    }

    @:generated public static function __anon_19678(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var boilerRoom: en.mob.BoilerRoom = new en.mob.BoilerRoom(lvl, x, y, dmg, life, false);
        boilerRoom.init();
        return boilerRoom;
    }

    @:generated public static function __anon_19708(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var bootlegBowman: en.mob.BootlegBowman = new en.mob.BootlegBowman(lvl, x, y, dmg, life, false);
        bootlegBowman.init();
        return bootlegBowman;
    }

    @:generated public static function __anon_19774(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var bootlegHomunculus: en.mob.BootlegHomunculus = new en.mob.BootlegHomunculus(lvl, x, y, dmg, life, true);
        bootlegHomunculus.init();
        return bootlegHomunculus;
    }

    @:generated public static function __anon_19814(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var bootlegShovelman: en.mob.BootlegShovelman = new en.mob.BootlegShovelman(lvl, x, y, dmg, life, false);
        bootlegShovelman.init();
        return bootlegShovelman;
    }

    @:generated public static function __anon_19822(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var bootlegSwordsman: en.mob.BootlegSwordsman = new en.mob.BootlegSwordsman(lvl, x, y, dmg, life, false);
        bootlegSwordsman.init();
        return bootlegSwordsman;
    }

    @:generated public static function __anon_19881(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var collector: en.mob.boss.Collector = new en.mob.boss.Collector(lvl, x, y, dmg, life, false);
        collector.init();
        return collector;
    }

    @:generated public static function __anon_20150(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var gardenerBoss: en.mob.boss.GardenerBoss = new en.mob.boss.GardenerBoss(lvl, x, y, dmg, life);
        gardenerBoss.init();
        return gardenerBoss;
    }

    @:generated public static function __anon_20227(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var hauntedArmor: en.mob.HauntedArmor = new en.mob.HauntedArmor(lvl, x, y, dmg, life, true);
        hauntedArmor.init();
        return hauntedArmor;
    }

    @:generated public static function __anon_20590(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var werewolf: en.mob.Werewolf = new en.mob.Werewolf(lvl, x, y, dmg, life, true);
        werewolf.init();
        return werewolf;
    }

    @:generated public static function __anon_20840(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var s_Worm: en.mob.S_Worm = new en.mob.S_Worm(lvl, x, y, "S_Worm", dmg, life);
        s_Worm.init();
        return s_Worm;
    }

    @:generated public static function __anon_20938(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var shopMimic: en.mob.ShopMimic = new en.mob.ShopMimic(lvl, x, y, dmg, life, MerchantType.Talismans, en.mob.BonusAttackType.All, null);
        shopMimic.init();
        return shopMimic;
    }

    @:generated public static function __anon_21124(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
        var werewolf: en.mob.Werewolf = new en.mob.Werewolf(lvl, x, y, dmg, life, false);
        werewolf.init();
        return werewolf;
    }

    @:generated public static function __anon_21224(emitterConf: __ClosureCtx_7971): Void {
        var trackerName2: String = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(__param, _, _, _): __param; }).trackerName;
        var var10: Float;
        var var11: Float;
        var var14: Float;
        if (trackerName2 != "") {
            if ((switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).animationTracks != null) {
                var tracker: Array<Int>;
                tracker = ((switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).animationTracks.get((switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.groupName) : haxe.ds.StringMap<Dynamic>).get((switch (emitterConf) { case __ClosureCtx_7971.Ctx(__param, _, _, _): __param; }).trackerName);
                var10 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.x;
                var11 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.frameData.realWid;
                var11 *= (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.pivot.centerFactorX;
                var11 *= (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).dir;
                var10 -= var11;
                var posX: Float;
                posX = var10 + (tracker : tool.AnimationTrack.AnimationTrack).x((switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.frame) * (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).dir;
                var11 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.y;
                var14 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.frameData.realHei;
                var14 *= (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.pivot.centerFactorY;
                var11 -= var14;
                var posY: Float;
                posY = var11 + (tracker : tool.AnimationTrack.AnimationTrack).y((switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.frame);
                (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).x = posX;
                (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).y = posY;
                if (null != null) {
                    (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).wid = cast(null, Float);
                }
                if (null != null) {
                    (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).hei = cast(null, Float);
                }
                if (null == null && null != null) {
                    (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).hei = cast(null, Float);
                }
            } else {
                var10 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.y;
                (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).x = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.x;
                (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).y = var10;
                if (null != null) {
                    (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).wid = cast(null, Float);
                }
                if (null != null) {
                    (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).hei = cast(null, Float);
                }
                if (null == null && null != null) {
                    (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).hei = cast(null, Float);
                }
            }
        } else {
            var10 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.y;
            (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).x = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; }).spr.x;
            (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).y = var10;
            if (null != null) {
                (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).wid = cast(null, Float);
            }
            if (null != null) {
                (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).hei = cast(null, Float);
            }
            if (null == null && null != null) {
                (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).hei = cast(null, Float);
            }
        }
        var j: Int = 0;
        var count2: Int = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(__param, _, _, _): __param; }).count;
        while (j < count2) {
            j++;
            var var85: en.Mob = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; });
            var var24: pr.Level = var85._level;
            var fx2: Fx = var85._level.fx;
            var conf2: { var alphaProps: { var alphaMax: Float; var alphaMin: Float; var fadeInDuration: Float; var fadeOutDuration: Float; }; var animProps: { @:optional var animSpeedMax: Null<Float>; @:optional var animSpeedMin: Null<Float>; var animated: Bool; @:optional var loop: Null<Bool>; }; var colorProps: { @:optional var colorAnimDurationMax: Null<Float>; @:optional var colorAnimDurationMin: Null<Float>; @:optional var colorEnd: Null<Int>; @:optional var colorStart: Null<Int>; }; var id: String; var lifeProps: { var lifeDurationMax: Float; var lifeDurationMin: Float; }; var physicsProps: { @:optional var awayFromMax: { var x: Float; var y: Float; }; @:optional var awayFromMin: { var x: Float; var y: Float; }; @:optional var awayFromXMirror: Null<Bool>; @:optional var awayFromYMirror: Null<Bool>; @:optional var destMax: { var x: Float; var y: Float; }; @:optional var destMin: { var x: Float; var y: Float; }; @:optional var destXMirror: Null<Bool>; @:optional var destYMirror: Null<Bool>; var frictMax: Float; var frictMin: Float; @:optional var frictMirror: Null<Bool>; @:optional var gravityMax: { var x: Float; var y: Float; }; @:optional var gravityMin: { var x: Float; var y: Float; }; @:optional var gravityXMirror: Null<Bool>; @:optional var gravityYMirror: Null<Bool>; @:optional var speedMax: { var x: Float; var y: Float; }; @:optional var speedMin: { var x: Float; var y: Float; }; @:optional var speedXMirror: Null<Bool>; @:optional var speedYMirror: Null<Bool>; }; var posProps: { @:optional var posMax: { var x: Float; var y: Float; }; @:optional var posMin: { var x: Float; var y: Float; }; @:optional var xMirror: Null<Bool>; @:optional var yMirror: Null<Bool>; }; var rotProps: { var rotMax: Float; var rotMin: Float; var rotSpeedMax: Float; var rotSpeedMin: Float; @:optional var rotSpeedMirror: Null<Bool>; }; var scaleProps: { @:optional var scaleAddSpeedMax: Null<Float>; @:optional var scaleAddSpeedMin: Null<Float>; @:optional var scaleMax: { var x: Float; var y: Float; }; @:optional var scaleMin: { var x: Float; var y: Float; }; @:optional var scaleMulSpeedMax: Null<Float>; @:optional var scaleMulSpeedMin: Null<Float>; @:optional var scaleXMirror: Null<Bool>; @:optional var scaleYMirror: Null<Bool>; var uniformScale: Bool; }; var sprName: String; } = ((switch (emitterConf) { case __ClosureCtx_7971.Ctx(__param, _, _, _): __param; }) : Data.Mob_particles).conf;
            var var87: en.Mob = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; });
            var var88: pr.Level = var87._level;
            var fxPool: ParticlePool = var87._level.fx.pool;
            var var28: HSpriteBatch = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, __param, _): __param; });
            var10 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).x;
            var11 = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, __param, _, _): __param; }).y;
            var var91: en.Mob = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; });
            var dir2: Int = var91.dir;
            var14 = var91.dir;
            var var92: en.Mob = (switch (emitterConf) { case __ClosureCtx_7971.Ctx(_, _, _, __param): __param; });
            var spr2: HSprite = var92.spr;
            var p: HParticle = fx2.generateParticleFromConf(conf2, fxPool, var28, var10, var11, var14, var92.spr.alpha);
        }
    }

    @:generated public static function __anon_21234(inf: __ClosureCtx_7991, sfxRelease: Float): Void {
        ui.Console.ME.flags.exists("aggTel");
        var btTargetCx: Int = (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).btTarget.cx;
        var var40: Int;
        if ((switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cx < btTargetCx) {
            var40 = 1;
        } else {
            var btTargetCx2: Int = (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).btTarget.cx;
            if (btTargetCx2 < (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cx) {
                var40 = -1;
            } else {
                var40 = (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).dir;
            }
        }
        var var48: Int = (var40 >= 0 ? 1 : -1);
        if ((switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).onDirChange != null && (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).dir != var48) {
            (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).onDirChange(var48);
        }
        @:bypassAccessor (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).dir = var48;
        (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).setPosCase((switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).btTarget.cx, (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).btTarget.cy, null, null);
        (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; })._level.lAudio.playEventAt((switch (inf) { case __ClosureCtx_7991.Ctx(_, __param, _): __param; }), ((switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).hei * 0.5, null, null, null);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cd;
        var cd3: tool.Cooldown = (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cd;
        cd2._setF(65011712, (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).getAiLockS() * 0.8 * cd3.baseFps, false);
        var var33: LevelMap = ((switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; })._level == null ? null : (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; })._level.map);
        var pf: Platform = var33.platformGrid[(switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).cy * var33.wid];
        if (pf != null && pf.wid <= 7) {
            var aggrTeleport2: OldSkill = (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).aggrTeleport;
            var secToFrames2: Float = aggrTeleport2.secToFrames((switch (inf) { case __ClosureCtx_7991.Ctx(__param, _, _): __param; }).coolDown * 0.5 * (0.9 + Math.random() * 0.20000000000000007));
            aggrTeleport2.coolDownF = secToFrames2;
            aggrTeleport2.onSetCooldown(secToFrames2);
        } else {
            var aggrTeleport3: OldSkill = (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).aggrTeleport;
            var secToFrames3: Float = aggrTeleport3.secToFrames((switch (inf) { case __ClosureCtx_7991.Ctx(__param, _, _): __param; }).coolDown * (0.8 + Math.random() * 0.3999999999999999));
            aggrTeleport3.coolDownF = secToFrames3;
            aggrTeleport3.onSetCooldown(secToFrames3);
        }
        (switch (inf) { case __ClosureCtx_7991.Ctx(_, _, __param): __param; }).interruptRunningEliteSkills();
    }

    @:generated public static function __anon_21244(arg0: __ClosureCtx_7993, inf: Float): Void {
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd;
        cd2._setF(71303168, cast((switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd.baseFps, false);
    }

    @:generated public static function __anon_21249(arg0: __ClosureCtx_7993, inf: Float): Void {
        (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level.fx.chargeCircle(((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).hei * 0.5, (switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; }).radius * 24.0, inf, 16711680);
    }

    @:generated public static function __anon_21250(arg0: __ClosureCtx_7993, inf: Float): Void {
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd;
        cd2._setF(77594624, cast((switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd.baseFps, false);
    }

    @:generated public static function __anon_21256(arg0: __ClosureCtx_7993, inf: Float): Void {
        var cd2: tool.Cooldown = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd;
        cd2._setF(83886080, cast((switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; }).props.duration, Float) * (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd.baseFps, false);
    }

    @:generated public static function __anon_21283(arg0: __ClosureCtx_7993): Void {
        var var55: Bool;
        if ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).aTarget != null) {
            var aTarget2: Entity = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).aTarget;
            var55 = !(aTarget2.life > 0 && !aTarget2.destroyed);
        } else {
            var55 = true;
        }
        if (!var55) {
            var life3: Int = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).life;
            if (life3 > 0 && !(switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).destroyed) {
                var cd4: tool.Cooldown;
                cd4 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd;
                var var63: Float;
                var63 = 0.15 * (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd.baseFps;
                var var13: Bool;
                var var14: Float;
                if (cd4.fastCheck.exists(113246208)) {
                    var13 = true;
                } else {
                    var14 = Math.ffloor(var63 * 1000.0);
                    var14 /= 1000.0;
                    var get4: tool.Cooldown.ToolCdInst;
                    get4 = cd4.fastCheck.get(113246208);
                    if (get4 == null || !(var14 < get4.frames) || !false) {
                        if (var14 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var14;
                            } else {
                                var cdInst3: tool.Cooldown.ToolCdInst;
                                cdInst3 = new tool.Cooldown.ToolCdInst(113246208, var14);
                                cd4.fastCheck.set(113246208, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    var13 = false;
                }
                var var30: Bool;
                if (!var13 && !(switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd.fastCheck.exists(115343360)) {
                    if ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level != null) {
                        var var20: LevelMap = ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level.map);
                        if (var20 != null) {
                            var var93: LevelMap = ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level.map);
                            var cx2: Int;
                            cx2 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx;
                            var var100: Int;
                            var100 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cy + 1;
                            var var137: LevelMap;
                            var var141: Int;
                            var var143: Int;
                            if (var93.hasColl(cx2, var100)) {
                                var yr2: Float;
                                yr2 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).yr;
                                var var23: LevelMap = ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level.map);
                                var cx3: Int;
                                cx3 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx;
                                var cy2: Int;
                                cy2 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cy;
                                var14 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).xr;
                                var14 = var23.getGroundYr(cx3, cy2, var14, (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).yr);
                                if (yr2 >= var14) {
                                    var dy2: Float;
                                    dy2 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).dy;
                                    if (dy2 != 0.0) {
                                        if (!(switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).ignoreSlopes && Math.abs((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).dy) < 0.1) {
                                            if ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level == null) {
                                                var137 = null;
                                            } else {
                                                var137 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level.map;
                                            }
                                            var141 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx;
                                            var143 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cy;
                                            var30 = var141 >= 0 && var141 < var137.wid && var143 >= 0 && var143 < var137.hei && var137.collisions[var141 + var143 * var137.wid] & 512 != 0;
                                        } else {
                                            var30 = false;
                                        }
                                    } else {
                                        var30 = true;
                                    }
                                } else {
                                    if (!(switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).ignoreSlopes && Math.abs((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).dy) < 0.1) {
                                        if ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level == null) {
                                            var137 = null;
                                        } else {
                                            var137 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level.map;
                                        }
                                        var141 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx;
                                        var143 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cy;
                                        var30 = var141 >= 0 && var141 < var137.wid && var143 >= 0 && var143 < var137.hei && var137.collisions[var141 + var143 * var137.wid] & 512 != 0;
                                    } else {
                                        var30 = false;
                                    }
                                }
                            } else {
                                if (!(switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).ignoreSlopes && Math.abs((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).dy) < 0.1) {
                                    if ((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level == null) {
                                        var137 = null;
                                    } else {
                                        var137 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level.map;
                                    }
                                    var141 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx;
                                    var143 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cy;
                                    var30 = var141 >= 0 && var141 < var137.wid && var143 >= 0 && var143 < var137.hei && var137.collisions[var141 + var143 * var137.wid] & 512 != 0;
                                } else {
                                    var30 = false;
                                }
                            }
                        } else {
                            var30 = false;
                        }
                    } else {
                        var30 = false;
                    }
                } else {
                    var30 = false;
                }
                if (var30 && (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).get_pf() != null) {
                    var count: Int;
                    count = en.inter.ShieldPylon.countFor((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }));
                    while (true) {
                        var var160: Int;
                        var160 = count;
                        count++;
                        var var36: Rows.MobSkillRow;
                        var36 = (switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; });
                        var props2: Rows.MobSkillRowProps;
                        props2 = var36.props;
                        if (var160 >= cast(var36.props.count, Int)) {
                            break;
                        }
                        var pf: Platform;
                        pf = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).get_pf();
                        var var168: Array<Int>;
                        var168 = ([] : Array<Int>);
                        var left2: Int;
                        left2 = pf.left;
                        var wid2: Int;
                        wid2 = pf.wid;
                        var var172: Int;
                        var172 = pf.left + pf.wid;
                        var intIterator: IntIterator;
                        intIterator = new IntIterator(left2, var172 - 1 + 1);
                        var var38: { function hasNext(): Bool; function next(): Int; };
                        var38 = intIterator;
                        while (var38.hasNext()) {
                            var168.push(var38.next());
                        }
                        var var40: Array<Int>;
                        var40 = cast var168;
                        var dh: tool.DecisionHelper<Dynamic>;
                        dh = new tool.DecisionHelper(var40);
                        var dhElementsCount: Int;
                        dhElementsCount = dh.elementsCount;
                        for (var182 in 0...dhElementsCount) {
                            var var202: Bool;
                            if (!dh.all[var182].out) {
                                var var197: Float;
                                var197 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx - (cast(dh.all[var182].item, Int) : Int);
                                var202 = !((var197 < 0.0 ? -var197 : var197) <= cast((switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; }).props.distance, Float));
                            } else {
                                var202 = false;
                            }
                            if (var202) {
                                dh.all[var182].out = true;
                            }
                        }
                        var dhElementsCount2: Int;
                        dhElementsCount2 = dh.elementsCount;
                        for (var211 in 0...dhElementsCount2) {
                            if (!dh.all[var211].out) {
                                var var228: Float;
                                var228 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cx - (cast(dh.all[var211].item, Int) : Int);
                                var var231: tool.DecisionHelper.DecisionElement<Dynamic>;
                                var231 = dh.all[var211];
                                var231.score += (var228 < 0.0 ? -var228 : var228) * 0.5;
                            }
                        }
                        var dhElementsCount3: Int;
                        dhElementsCount3 = dh.elementsCount;
                        for (var241 in 0...dhElementsCount3) {
                            if (!dh.all[var241].out) {
                                var var259: Float;
                                var259 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).aTarget.cx - (cast(dh.all[var241].item, Int) : Int);
                                var var262: tool.DecisionHelper.DecisionElement<Dynamic>;
                                var262 = dh.all[var241];
                                var262.score += (var259 < 0.0 ? -var259 : var259);
                            }
                        }
                        var var270: en.Mob;
                        var270 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; });
                        var var271: pr.Level;
                        var271 = var270._level;
                        var entitiesByClass2: haxe.ds.IntMap<Dynamic>;
                        entitiesByClass2 = var270._level.entitiesByClass;
                        var var274: Dynamic;
                        var274 = pr.Level.inlineL41(entitiesByClass2, 55878);
                        var e: en.inter.ShieldPylon;
                        var e: en.inter.ShieldPylon;
                        for (e_it in (cast var274 : Array<en.inter.ShieldPylon>)) {
                            e = e_it;
                            if (e.life > 0 && !e.destroyed) {
                                var dhElementsCount4: Int;
                                dhElementsCount4 = dh.elementsCount;
                                for (var285 in 0...dhElementsCount4) {
                                    if (!dh.all[var285].out) {
                                        var var299: Float;
                                        var299 = e.cx - (cast(dh.all[var285].item, Int) : Int);
                                        var var302: tool.DecisionHelper.DecisionElement<Dynamic>;
                                        var302 = dh.all[var285];
                                        var302.score += (var299 < 0.0 ? -var299 : var299) * 1.5;
                                    }
                                }
                            }
                        }
                        var best: Dynamic;
                        best = dh.getBest();
                        var x: Null<Int>;
                        x = best;
                        if (x != null) {
                            e = new en.inter.ShieldPylon((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })._level, cast(x, Int), (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cy, (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }));
                            e.init();
                            e.initLife(cast((switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; }).props.life, Float), null);
                            e.onPyloneDestroyed = function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var aTarget2: Float;
        var life2: Int = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).life;
        if (life2 > 0 && !(switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).destroyed) {
            if (en.inter.ShieldPylon.countFor((switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; })) == 0) {
                cd2 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd;
                cd2._setF(115343360, (switch (arg0) { case __ClosureCtx_7993.Ctx(_, __param): __param; }).coolDown * (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd.baseFps, false);
            } else {
                cd3 = (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd;
                cd3._setF(115343360, 99999.0 * (switch (arg0) { case __ClosureCtx_7993.Ctx(__param, _): __param; }).cd.baseFps, false);
            }
            return;
        }
    };
                        }
                    }
                }
                return;
            }
        }
    }

    @:generated public static function __anon_21319(inf: __ClosureCtx_8023): Void {
        (switch (inf) { case __ClosureCtx_8023.Ctx(_, _, _, _, __param): __param; })._level.fx.minorDeflagration(((switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).cx + (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).cy + (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).yr) * 24.0 - (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).hei * 0.5, cast((switch (inf) { case __ClosureCtx_8023.Ctx(__param, _, _, _, _): __param; }).props.range, Float) * 24.0, cast((switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).color, Int), 0.3);
        var var118: Int = 0;
        while (true) {
            if (var118 >= (switch (inf) { case __ClosureCtx_8023.Ctx(_, _, __param, _, _): __param; })[0].length) {
                break;
            }
            var var121: Array<Dynamic> = (switch (inf) { case __ClosureCtx_8023.Ctx(_, _, __param, _, _): __param; });
            var e: Entity = var121[0][var118];
            var118++;
            var var129: en.Grenade = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
            var eCanBeHitBy: Bool = e.canBeHitBy(var129);
            var var28: Bool;
            if (eCanBeHitBy) {
                var var131: Float;
                if (e == null) {
                    var131 = 99999.0;
                } else {
                    var var133: Float;
                    if (e == null) {
                        var133 = 99999.0;
                    } else {
                        var var135: en.Grenade;
                        var135 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        var cx2: Int;
                        cx2 = var135.cx;
                        var cx3: Float;
                        cx3 = var135.cx;
                        var var138: en.Grenade;
                        var138 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        var xr2: Float;
                        xr2 = var138.xr;
                        var var139: Float;
                        var139 = cx3 + var138.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var143: Float;
                        var143 = var139 - (eCx2 + e.xr);
                        var var144: en.Grenade;
                        var144 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        var cy2: Int;
                        cy2 = var144.cy;
                        var cy3: Float;
                        cy3 = var144.cy;
                        var var147: en.Grenade;
                        var147 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        var yr2: Float;
                        yr2 = var147.yr;
                        var var149: Float;
                        var149 = cy3 + var147.yr;
                        var var150: en.Grenade;
                        var150 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        var hei2: Float;
                        hei2 = var150.hei;
                        var var152: Float;
                        var152 = var149 - 0.020833333333333332 * var150.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var156: Float;
                        var156 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var158: Float;
                        var158 = var156 - 0.020833333333333332 * e.hei;
                        var133 = var143 * var143 + (var152 - var158) * (var152 - var158);
                    }
                    var131 = Math.sqrt(var133);
                }
                var var164: Rows.ItemRow2 = (switch (inf) { case __ClosureCtx_8023.Ctx(__param, _, _, _, _): __param; });
                var props2: Rows.ItemRowProps = var164.props;
                var28 = var131 <= cast(var164.props.range, Float);
            } else {
                var28 = false;
            }
            var var204: Bool;
            if (var28) {
                var var170: en.Grenade = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                var var23: Entity = var170;
                var is2: Bool = Std.is(e, en.inter.Door);
                var var33: Bool;
                if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                    var33 = false;
                } else {
                    var var172: en.Grenade;
                    var172 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var var32: LevelMap = (var172._level == null ? null : (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; })._level.map);
                    var eCx3: Int;
                    eCx3 = e.cx;
                    var eCy3: Int;
                    eCy3 = e.cy;
                    if (eCx3 >= 0 && eCx3 < var32.wid && eCy3 >= 0 && eCy3 < var32.hei) {
                        var wid2: Int;
                        wid2 = var32.wid;
                        var33 = var32.collisions[eCx3 + eCy3 * var32.wid] & 1 != 0;
                    } else {
                        var33 = true;
                    }
                }
                if (var33) {
                    var var190: en.Grenade;
                    var190 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var eCx4: Int;
                    eCx4 = e.cx;
                    var var193: Int;
                    var193 = e.cx - 1;
                    var eCy4: Int;
                    eCy4 = e.cy;
                    var sightCheckCase2: Bool;
                    sightCheckCase2 = var190.sightCheckCase(var193, e.cy, false, null);
                    var var203: Bool;
                    if (!sightCheckCase2) {
                        var var195: en.Grenade;
                        var195 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var var198: Int;
                        var198 = e.cx + 1;
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var203 = var195.sightCheckCase(var198, e.cy, false, null);
                    } else {
                        var203 = true;
                    }
                    var204 = var203;
                } else {
                    var var205: en.Grenade;
                    var205 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var cx4: Int;
                    cx4 = var205.cx;
                    var cx5: Float;
                    cx5 = var205.cx;
                    var var208: en.Grenade;
                    var208 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var xr3: Float;
                    xr3 = var208.xr;
                    var var215: Int;
                    var215 = Std.int((cx5 + var208.xr) * 24.0 / 24.0);
                    var var216: en.Grenade;
                    var216 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var cy4: Int;
                    cy4 = var216.cy;
                    var cy5: Float;
                    cy5 = var216.cy;
                    var var219: en.Grenade;
                    var219 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var yr3: Float;
                    yr3 = var219.yr;
                    var var223: Float;
                    var223 = (cy5 + var219.yr) * 24.0;
                    var var224: en.Grenade;
                    var224 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var hei5: Float;
                    hei5 = var224.hei;
                    var var231: Int;
                    var231 = Std.int((var223 - var224.hei * 0.5) / 24.0);
                    var eCx6: Int;
                    eCx6 = e.cx;
                    var eCx7: Float;
                    eCx7 = e.cx;
                    var eXr2: Float;
                    eXr2 = e.xr;
                    var var240: Int;
                    var240 = Std.int((eCx7 + e.xr) * 24.0 / 24.0);
                    var eCy6: Int;
                    eCy6 = e.cy;
                    var eCy7: Float;
                    eCy7 = e.cy;
                    var eYr2: Float;
                    eYr2 = e.yr;
                    var var246: Float;
                    var246 = (eCy7 + e.yr) * 24.0;
                    var eHei2: Float;
                    eHei2 = e.hei;
                    var var253: Int;
                    var253 = Std.int((var246 - e.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var254: Int;
                        var254 = var215;
                        var var42: Int;
                        var42 = var231;
                        var var43: Int;
                        var43 = var240;
                        var var44: Int;
                        var44 = var253;
                        var var256: LevelMap = (var23._level == null ? null : var23._level.map);
                        var var35: LevelMap;
                        var var294: Array<Int>;
                        var var295: Int;
                        var var297: Int;
                        var var299: Int;
                        var var50: Bool;
                        if (var215 >= 0 && var215 < var256.wid && var231 >= 0 && var231 < var256.hei) {
                            var var275: Bool;
                            if (var215 >= 0 && var215 < var256.wid && var231 >= 0 && var231 < var256.hei) {
                                var wid3: Int;
                                wid3 = var256.wid;
                                var275 = var256.collisions[var215 + var231 * var256.wid] & 1 != 0;
                            } else {
                                var275 = true;
                            }
                            if (var275) {
                                var wid5: Int;
                                wid5 = var256.wid;
                                if (var256.collisions[var215 + var231 * var256.wid] & 4 == 0) {
                                    if (false) {
                                        if (var23._level == null) {
                                            var35 = null;
                                        } else {
                                            var35 = var23._level.map;
                                        }
                                        if (var215 >= 0 && var215 < var35.wid && var231 >= 0 && var231 < var35.hei) {
                                            var294 = cast var35.collisions;
                                            var295 = var35.wid;
                                            var297 = var215 + var231 * var295;
                                            var299 = var294[var297];
                                            if (var299 & 8 != 0) {
                                                if (var35.hasColl(var215, var231 + 1)) {
                                                    var50 = var215 >= 0 && var215 < var35.wid && var231 - 1 >= 0 && var231 - 1 < var35.hei && var35.collisions[var215 + (var231 - 1) * var35.wid] & 512 != 0;
                                                } else {
                                                    var50 = true;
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
                                } else {
                                    var50 = true;
                                }
                            } else {
                                var50 = true;
                            }
                        } else {
                            if (false) {
                                if (var23._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = var23._level.map;
                                }
                                if (var215 >= 0 && var215 < var35.wid && var231 >= 0 && var231 < var35.hei) {
                                    var294 = cast var35.collisions;
                                    var295 = var35.wid;
                                    var297 = var215 + var231 * var295;
                                    var299 = var294[var297];
                                    if (var299 & 8 != 0) {
                                        if (var35.hasColl(var215, var231 + 1)) {
                                            var50 = var215 >= 0 && var215 < var35.wid && var231 - 1 >= 0 && var231 - 1 < var35.hei && var35.collisions[var215 + (var231 - 1) * var35.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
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
                        }
                        var var52: Bool;
                        if (!var50) {
                            var var342: LevelMap = (var23._level == null ? null : var23._level.map);
                            var var344: Int;
                            var344 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var342.wid;
                            var var347: Int;
                            var347 = var215 + var231 * var342.wid;
                            if (var347 >= var342.fastSpots.length) {
                                var52 = false;
                            } else {
                                var fastSpots2: Array<Dynamic>;
                                fastSpots2 = cast var342.fastSpots;
                                var var53: SpotFlags;
                                var53 = var342.fastSpots[var347];
                                if (var53 != null && (var344 > 31 ? var53.high : var53.low) & 1 << var344 != 0) { var52 = true; } else { var52 = false; }
                            }
                        } else {
                            var52 = true;
                        }
                        var var471: Bool;
                        if (var52) {
                            var var361: LevelMap = (var23._level == null ? null : var23._level.map);
                            var var48: LevelMap;
                            var var402: Array<Int>;
                            var var403: Int;
                            var var405: Int;
                            var var407: Int;
                            var var54: Bool;
                            if (var240 >= 0 && var240 < var361.wid && var253 >= 0 && var253 < var361.hei) {
                                var var383: Bool;
                                if (var240 >= 0 && var240 < var361.wid && var253 >= 0 && var253 < var361.hei) {
                                    var wid7: Int;
                                    wid7 = var361.wid;
                                    var383 = var361.collisions[var240 + var253 * var361.wid] & 1 != 0;
                                } else {
                                    var383 = true;
                                }
                                if (var383) {
                                    var wid8: Int;
                                    wid8 = var361.wid;
                                    if (var361.collisions[var240 + var253 * var361.wid] & 4 == 0) {
                                        if (false) {
                                            if (var23._level == null) {
                                                var48 = null;
                                            } else {
                                                var48 = var23._level.map;
                                            }
                                            if (var240 >= 0 && var240 < var48.wid && var253 >= 0 && var253 < var48.hei) {
                                                var402 = cast var48.collisions;
                                                var403 = var48.wid;
                                                var405 = var240 + var253 * var403;
                                                var407 = var402[var405];
                                                if (var407 & 8 != 0) {
                                                    if (var48.hasColl(var240, var253 + 1)) {
                                                        var54 = var240 >= 0 && var240 < var48.wid && var253 - 1 >= 0 && var253 - 1 < var48.hei && var48.collisions[var240 + (var253 - 1) * var48.wid] & 512 != 0;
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
                                } else {
                                    var54 = true;
                                }
                            } else {
                                if (false) {
                                    if (var23._level == null) {
                                        var48 = null;
                                    } else {
                                        var48 = var23._level.map;
                                    }
                                    if (var240 >= 0 && var240 < var48.wid && var253 >= 0 && var253 < var48.hei) {
                                        var402 = cast var48.collisions;
                                        var403 = var48.wid;
                                        var405 = var240 + var253 * var403;
                                        var407 = var402[var405];
                                        if (var407 & 8 != 0) {
                                            if (var48.hasColl(var240, var253 + 1)) {
                                                var54 = var240 >= 0 && var240 < var48.wid && var253 - 1 >= 0 && var253 - 1 < var48.hei && var48.collisions[var240 + (var253 - 1) * var48.wid] & 512 != 0;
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
                            }
                            var var55: Bool;
                            if (!var54) {
                                var var452: LevelMap = (var23._level == null ? null : var23._level.map);
                                var var454: Int;
                                var454 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var452.wid;
                                var var457: Int;
                                var457 = var240 + var253 * var452.wid;
                                if (var457 >= var452.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    var fastSpots3: Array<Dynamic>;
                                    fastSpots3 = cast var452.fastSpots;
                                    var var462: SpotFlags;
                                    var462 = var452.fastSpots[var457];
                                    if (var462 != null && (var454 > 31 ? var462.high : var462.low) & 1 << var454 != 0) { var55 = true; } else { var55 = false; }
                                }
                            } else {
                                var55 = true;
                            }
                            var471 = !var55;
                        } else {
                            var471 = true;
                        }
                        if (var471) {
                            var204 = false;
                        } else {
                            var var474: Int;
                            var474 = var253 - var231;
                            var var475: Int;
                            var475 = var240 - var215;
                            var var477: Int;
                            var477 = (var474 < 0 ? -var474 : var474);
                            var var479: Int;
                            var479 = (var475 < 0 ? -var475 : var475);
                            var var480: Bool;
                            var480 = var477 > var479;
                            if (var477 > var479) {
                                var254 = var231;
                                var42 = var215;
                                var43 = var253;
                                var44 = var240;
                            }
                            if (var43 < var254) {
                                var var481: Int;
                                var481 = var254;
                                var254 = var43;
                                var43 = var481;
                                var var482: Int;
                                var482 = var42;
                                var42 = var44;
                                var44 = var482;
                            }
                            var var483: Int;
                            var483 = var43 - var254;
                            var var484: Int;
                            var484 = var44 - var42;
                            var var486: Int;
                            var var486T: Int = (var484 < 0 ? -var484 : var484);
                            var486 = Math.floor(var486T);
                            var var490: Int;
                            var490 = Math.floor(var483 / 2.0);
                            var var59: Int;
                            var59 = var42;
                            var var60: Int;
                            var60 = (var42 < var44 ? 1 : -1);
                            var var491: Bool;
                            var491 = true;
                            if (var480) {
                                var var62: Int;
                                var62 = var43 + 1;
                                for (var492 in var254...var62) {
                                    var var494: LevelMap = (var23._level == null ? null : var23._level.map);
                                    var var527: LevelMap;
                                    var var533: Array<Int>;
                                    var var534: Int;
                                    var var536: Int;
                                    var var538: Int;
                                    var var68: Bool;
                                    if (var59 >= 0 && var59 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                        var var513: Bool;
                                        if (var59 >= 0 && var59 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                            var wid4: Int;
                                            wid4 = var494.wid;
                                            var513 = var494.collisions[var59 + var492 * var494.wid] & 1 != 0;
                                        } else {
                                            var513 = true;
                                        }
                                        if (var513) {
                                            var wid10: Int;
                                            wid10 = var494.wid;
                                            if (var494.collisions[var59 + var492 * var494.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var23._level == null) {
                                                        var527 = null;
                                                    } else {
                                                        var527 = var23._level.map;
                                                    }
                                                    if (var59 >= 0 && var59 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                                        var533 = cast var527.collisions;
                                                        var534 = var527.wid;
                                                        var536 = var59 + var492 * var534;
                                                        var538 = var533[var536];
                                                        if (var538 & 8 != 0) {
                                                            if (var527.hasColl(var59, var492 + 1)) {
                                                                var68 = var59 >= 0 && var59 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var59 + (var492 - 1) * var527.wid] & 512 != 0;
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
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var23._level == null) {
                                                var527 = null;
                                            } else {
                                                var527 = var23._level.map;
                                            }
                                            if (var59 >= 0 && var59 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                                var533 = cast var527.collisions;
                                                var534 = var527.wid;
                                                var536 = var59 + var492 * var534;
                                                var538 = var533[var536];
                                                if (var538 & 8 != 0) {
                                                    if (var527.hasColl(var59, var492 + 1)) {
                                                        var68 = var59 >= 0 && var59 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var59 + (var492 - 1) * var527.wid] & 512 != 0;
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
                                    }
                                    var var70: Bool;
                                    if (!var68) {
                                        var var581: LevelMap = (var23._level == null ? null : var23._level.map);
                                        var var583: Int;
                                        var583 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var581.wid;
                                        var var586: Int;
                                        var586 = var59 + var492 * var581.wid;
                                        if (var586 >= var581.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            var fastSpots4: Array<Dynamic>;
                                            fastSpots4 = cast var581.fastSpots;
                                            var var591: SpotFlags;
                                            var591 = var581.fastSpots[var586];
                                            if (var591 != null && (var583 > 31 ? var591.high : var591.low) & 1 << var583 != 0) { var70 = true; } else { var70 = false; }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var491 = false;
                                        break;
                                    }
                                    var var601: Int;
                                    var601 = var490 - var486;
                                    var490 = var601;
                                    if (var601 < 0) {
                                        var59 += var60;
                                        var490 += var483;
                                    }
                                }
                            } else {
                                var var607: Int;
                                var607 = var43 + 1;
                                for (var608 in var254...var607) {
                                    var var610: LevelMap = (var23._level == null ? null : var23._level.map);
                                    var var646: LevelMap;
                                    var var652: Array<Int>;
                                    var var653: Int;
                                    var var655: Int;
                                    var var657: Int;
                                    var var701: Bool;
                                    if (var608 >= 0 && var608 < var610.wid && var59 >= 0 && var59 < var610.hei) {
                                        var var632: Bool;
                                        if (var608 >= 0 && var608 < var610.wid && var59 >= 0 && var59 < var610.hei) {
                                            var wid12: Int;
                                            wid12 = var610.wid;
                                            var632 = var610.collisions[var608 + var59 * var610.wid] & 1 != 0;
                                        } else {
                                            var632 = true;
                                        }
                                        if (var632) {
                                            var wid13: Int;
                                            wid13 = var610.wid;
                                            if (var610.collisions[var608 + var59 * var610.wid] & 4 == 0) {
                                                if (false) {
                                                    if (var23._level == null) {
                                                        var646 = null;
                                                    } else {
                                                        var646 = var23._level.map;
                                                    }
                                                    if (var608 >= 0 && var608 < var646.wid && var59 >= 0 && var59 < var646.hei) {
                                                        var652 = cast var646.collisions;
                                                        var653 = var646.wid;
                                                        var655 = var608 + var59 * var653;
                                                        var657 = var652[var655];
                                                        if (var657 & 8 != 0) {
                                                            if (var646.hasColl(var608, var59 + 1)) {
                                                                var701 = var608 >= 0 && var608 < var646.wid && var59 - 1 >= 0 && var59 - 1 < var646.hei && var646.collisions[var608 + (var59 - 1) * var646.wid] & 512 != 0;
                                                            } else {
                                                                var701 = true;
                                                            }
                                                        } else {
                                                            var701 = false;
                                                        }
                                                    } else {
                                                        var701 = false;
                                                    }
                                                } else {
                                                    var701 = false;
                                                }
                                            } else {
                                                var701 = true;
                                            }
                                        } else {
                                            var701 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (var23._level == null) {
                                                var646 = null;
                                            } else {
                                                var646 = var23._level.map;
                                            }
                                            if (var608 >= 0 && var608 < var646.wid && var59 >= 0 && var59 < var646.hei) {
                                                var652 = cast var646.collisions;
                                                var653 = var646.wid;
                                                var655 = var608 + var59 * var653;
                                                var657 = var652[var655];
                                                if (var657 & 8 != 0) {
                                                    if (var646.hasColl(var608, var59 + 1)) {
                                                        var701 = var608 >= 0 && var608 < var646.wid && var59 - 1 >= 0 && var59 - 1 < var646.hei && var646.collisions[var608 + (var59 - 1) * var646.wid] & 512 != 0;
                                                    } else {
                                                        var701 = true;
                                                    }
                                                } else {
                                                    var701 = false;
                                                }
                                            } else {
                                                var701 = false;
                                            }
                                        } else {
                                            var701 = false;
                                        }
                                    }
                                    var var711: Bool;
                                    if (!var701) {
                                        var var703: LevelMap = (var23._level == null ? null : var23._level.map);
                                        var var705: Int;
                                        var705 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var703.wid;
                                        var var708: Int;
                                        var708 = var608 + var59 * var703.wid;
                                        if (var708 >= var703.fastSpots.length) {
                                            var711 = false;
                                        } else {
                                            var fastSpots5: Array<Dynamic>;
                                            fastSpots5 = cast var703.fastSpots;
                                            var var714: SpotFlags;
                                            var714 = var703.fastSpots[var708];
                                            if (var714 != null && (var705 > 31 ? var714.high : var714.low) & 1 << var705 != 0) { var711 = true; } else { var711 = false; }
                                        }
                                    } else {
                                        var711 = true;
                                    }
                                    if (!var711) {
                                        var491 = false;
                                        break;
                                    }
                                    var var724: Int;
                                    var724 = var490 - var486;
                                    var490 = var724;
                                    if (var724 < 0) {
                                        var59 += var60;
                                        var490 += var483;
                                    }
                                }
                            }
                            var204 = var491;
                        }
                    } else {
                        var var728: Int;
                        var728 = var215;
                        var var729: Int;
                        var729 = var231;
                        var var730: Int;
                        var730 = var240;
                        var var731: Int;
                        var731 = var253;
                        var var71: ((Int, Int) -> Bool) = (false ? (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).isPositionEmptyWithoutOneWay : (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).isPositionEmpty);
                        if (var71(var215, var231) && var71(var240, var253)) {
                            var var737: Int;
                            var737 = var253 - var231;
                            var var738: Int;
                            var738 = var240 - var215;
                            var var740: Int;
                            var740 = (var737 < 0 ? -var737 : var737);
                            var var742: Int;
                            var742 = (var738 < 0 ? -var738 : var738);
                            var var743: Bool;
                            var743 = var740 > var742;
                            if (var740 > var742) {
                                var728 = var231;
                                var729 = var215;
                                var730 = var253;
                                var731 = var240;
                            }
                            if (var730 < var728) {
                                var var744: Int;
                                var744 = var728;
                                var728 = var730;
                                var730 = var744;
                                var var745: Int;
                                var745 = var729;
                                var729 = var731;
                                var731 = var745;
                            }
                            var var746: Int;
                            var746 = var730 - var728;
                            var var747: Int;
                            var747 = var731 - var729;
                            var var751: Int;
                            var var751T: Int = (var747 < 0 ? -var747 : var747);
                            var751 = Math.floor(var751T);
                            var var755: Int;
                            var755 = Math.floor(var746 / 2.0);
                            var var756: Int;
                            var756 = var729;
                            var var757: Int;
                            var757 = (var729 < var731 ? 1 : -1);
                            var var758: Bool;
                            var758 = true;
                            if (var743) {
                                var var761: Int;
                                var761 = var730 + 1;
                                for (var762 in var728...var761) {
                                    var var763: Bool;
                                    var763 = var71(var756, var762);
                                    if (!var763) {
                                        var758 = false;
                                        break;
                                    }
                                    var var765: Int;
                                    var765 = var755 - var751;
                                    var755 = var765;
                                    if (var765 < 0) {
                                        var756 += var757;
                                        var755 += var746;
                                    }
                                }
                            } else {
                                var var771: Int;
                                var771 = var730 + 1;
                                for (var772 in var728...var771) {
                                    var var773: Bool;
                                    var773 = var71(var772, var756);
                                    if (!var773) {
                                        var758 = false;
                                        break;
                                    }
                                    var var775: Int;
                                    var775 = var755 - var751;
                                    var755 = var775;
                                    if (var775 < 0) {
                                        var756 += var757;
                                        var755 += var746;
                                    }
                                }
                            }
                            var204 = var758;
                        } else {
                            var204 = false;
                        }
                    }
                }
            } else {
                var204 = false;
            }
            if (var204) {
                var var781: Int;
                if (e == null) {
                    var781 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).dir;
                } else {
                    var var782: en.Grenade;
                    var782 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var cx6: Int;
                    cx6 = var782.cx;
                    var cx7: Float;
                    cx7 = var782.cx;
                    var var785: en.Grenade;
                    var785 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                    var xr4: Float;
                    xr4 = var785.xr;
                    var var787: Float;
                    var787 = cx7 + var785.xr;
                    var eCx8: Int;
                    eCx8 = e.cx;
                    var eCx9: Float;
                    eCx9 = e.cx;
                    var eXr3: Float;
                    eXr3 = e.xr;
                    var781 = ((eCx9 + e.xr) * 24.0 < var787 * 24.0 ? -1 : 1);
                }
                var var796: Float = var781;
                e.bump(var796 * 0.2, -0.1, null);
                var var800: en.Grenade = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                var var801: Rows.ItemRow2 = (switch (inf) { case __ClosureCtx_8023.Ctx(__param, _, _, _, _): __param; });
                var props3: Rows.ItemRowProps = var801.props;
                tool.atk.AttackUtils.createFromHeroAndHit(var800, var801.props.power, (switch (inf) { case __ClosureCtx_8023.Ctx(_, _, _, __param, _): __param; }), e);
            }
        }
        var propsRange: Float = cast((switch (inf) { case __ClosureCtx_8023.Ctx(__param, _, _, _, _): __param; }).props.range, Float);
        var propsPower: Dynamic = (switch (inf) { case __ClosureCtx_8023.Ctx(__param, _, _, _, _): __param; }).props.power;
        var var815: Float;
        if (propsPower == null) {
            var815 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var815 = cast(propsPower, Float);
                case TBool:
                    var815 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var78):
                    if (var78 != hl.types.ArrayBase) {
                        if (var78 != String) {
                            var815 = 0.0;
                        } else {
                            var var85: String = (propsPower == null ? null : Std.string(propsPower));
                            var815 = cast(Std.parseInt("0x" + var85.substr(1, 999)), Int);
                        }
                    } else {
                        var var81: Array<Float>;
                        var81 = propsPower;
                        if (var81.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var834: Float;
                                var834 = var81[0];
                                var var843: Float;
                                if (null == null) {
                                    var843 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var848: Float;
                                    var848 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var848;
                                    var843 = 0.9 + ((Std.int(var848) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var861: Float;
                                var861 = var834 * var843;
                                var var874: Float = (Type.typeof(var81[0]) == Type.ValueType.TInt ? Std.int((var861 > 0.0 ? var861 + 0.5 : (var861 < 0.0 ? var861 - 0.5 : 0.0))) : var861);
                                var815 = var874;
                            } else {
                                var815 = var81[0];
                            }
                        } else {
                            if (false) {
                                var815 = (var81[0] + var81[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var892: Float;
                                    var892 = var81[0];
                                    var815 = var892 + Math.random() * (var81[1] - var892);
                                } else {
                                    var var908: Float;
                                    var908 = var81[0];
                                    var var916: Float;
                                    var916 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var916;
                                    var815 = var908 + ((Std.int(var916) & 1073741823) : Int) % 10007 / 10007.0 * (var81[1] - var908);
                                }
                            }
                        }
                    }
                default:
                    var815 = 0.0;
            }
        }
        if (!(0.0 >= var815) && (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; })._level != null) {
            var var86: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; })._level.map.infos.flagsProps;
            var var957: Bool;
            if (null != null) {
                var957 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var957 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var86 != null) {
                        var957 = infosFlagsProps.gameplayFlags & 1 << cast(var86, Int) != 0;
                    } else {
                        if (null != null) {
                            var957 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var957 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (var957) {
                for (var21 in (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; })._level.listCurrentQuadElements) {
                    var var991: Float;
                    if (var21 == null) {
                        var991 = 99999.0;
                    } else {
                        var var993: Float;
                        if (var21 == null) {
                            var993 = 99999.0;
                        } else {
                            var var995: en.Grenade;
                            var995 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                            var cx8: Int;
                            cx8 = var995.cx;
                            var cx9: Float;
                            cx9 = var995.cx;
                            var var998: en.Grenade;
                            var998 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                            var xr5: Float;
                            xr5 = var998.xr;
                            var var1000: Float;
                            var1000 = cx9 + var998.xr;
                            var cx10: Int;
                            cx10 = var21.cx;
                            var cx11: Float;
                            cx11 = var21.cx;
                            var xr6: Float;
                            xr6 = var21.xr;
                            var var1005: Float;
                            var1005 = var1000 - (cx11 + var21.xr);
                            var var1006: en.Grenade;
                            var1006 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                            var cy6: Int;
                            cy6 = var1006.cy;
                            var cy7: Float;
                            cy7 = var1006.cy;
                            var var1009: en.Grenade;
                            var1009 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                            var yr4: Float;
                            yr4 = var1009.yr;
                            var var1011: Float;
                            var1011 = cy7 + var1009.yr;
                            var var1012: en.Grenade;
                            var1012 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                            var hei3: Float;
                            hei3 = var1012.hei;
                            var var1014: Float;
                            var1014 = var1011 - 0.020833333333333332 * var1012.hei;
                            var cy8: Int;
                            cy8 = var21.cy;
                            var cy9: Float;
                            cy9 = var21.cy;
                            var yr5: Float;
                            yr5 = var21.yr;
                            var var1018: Float;
                            var1018 = cy9 + var21.yr;
                            var hei4: Float;
                            hei4 = var21.hei;
                            var var1020: Float;
                            var1020 = var1018 - 0.020833333333333332 * var21.hei;
                            var993 = var1005 * var1005 + (var1014 - var1020) * (var1014 - var1020);
                        }
                        var991 = Math.sqrt(var993);
                    }
                    if (var991 < propsRange) {
                        var var1026: en.Grenade;
                        var1026 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        var intensityFromDist: Float;
                        intensityFromDist = var1026.getIntensityFromDist(var21, propsRange);
                        var var1028: Float;
                        var1028 = var815 * intensityFromDist;
                        if (var815 * intensityFromDist <= 0.0) {
                            continue;
                        }
                        var var1030: Bool;
                        var1030 = true;
                        var var1031: en.Grenade;
                        var1031 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                        if (var1031.parent != null) {
                            var var1033: en.Grenade;
                            var1033 = (switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; });
                            var parent2: Entity;
                            parent2 = var1033.parent;
                            var1030 = Std.is(var1033.parent, en.Hero);
                        }
                        if (var1030) {
                            tool.atk.AttackUtils.createFromHeroAndHit((switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).parent, var1028, null, var21);
                        } else {
                            tool.atk.AttackUtils.createFromMobAndHit((switch (inf) { case __ClosureCtx_8023.Ctx(_, __param, _, _, _): __param; }).parent, var1028, null, var21);
                        }
                    }
                }
            }
        }
        var var1045: Array<Dynamic> = (switch (inf) { case __ClosureCtx_8023.Ctx(_, _, __param, _, _): __param; });
        var1045[0] = null;
    }

    @:generated public static function __anon_21334(arg0: __ClosureCtx_8025, inf: Int, x: Int): Void {
        if ((switch (arg0) { case __ClosureCtx_8025.Ctx(__param, _): __param; }).sightCheckCase(inf, x, false, null)) {
            var var10: pr.Level = (switch (arg0) { case __ClosureCtx_8025.Ctx(__param, _): __param; })._level;
            var var28: Float = 0.7 + Math.random() * 0.5;
            var gameHero: en.Hero = (switch (arg0) { case __ClosureCtx_8025.Ctx(__param, _): __param; })._level.game.hero;
            var brutalityTier2: Int = gameHero.brutalityTier;
            var survivalTier2: Int = gameHero.survivalTier;
            var tacticTier2: Int = gameHero.tacticTier;
            var var18: Int = (tacticTier2 < survivalTier2 ? survivalTier2 : tacticTier2);
            var var31: Float = var28 * cast((switch (arg0) { case __ClosureCtx_8025.Ctx(_, __param): __param; }).props.aoeDuration, Float);
            var propsDuration: Float = cast((switch (arg0) { case __ClosureCtx_8025.Ctx(_, __param): __param; }).props.duration, Float);
            var propsDps: Null<Int> = (switch (arg0) { case __ClosureCtx_8025.Ctx(_, __param): __param; }).props.dps;
            var var24: Int = (var18 < brutalityTier2 ? brutalityTier2 : var18);
            var10.addAreaAffectS(inf, x, var31, 88, propsDuration, Const.scaleHeroValueToTier(propsDps, var24), null);
        }
    }

    @:generated public static function __anon_21335(p1: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }, p2: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }): Int {
        var var9: Float = p2.t * p2.val - p1.t * p1.val;
        return Std.int((var9 > 0.0 ? var9 + 0.5 : (var9 < 0.0 ? var9 - 0.5 : 0.0)));
    }

    @:generated public static function __anon_21337(arg0: __ClosureCtx_8029, maxDotValue: Int, x: Int): Void {
        if ((switch (arg0) { case __ClosureCtx_8029.Ctx(__param, _): __param; }).sightCheckCase(maxDotValue, x, false, null)) {
            (switch (arg0) { case __ClosureCtx_8029.Ctx(__param, _): __param; })._level.addAreaAffectS(maxDotValue, x, (switch (arg0) { case __ClosureCtx_8029.Ctx(__param, _): __param; }).poisonAOEDuration, 90, (switch (arg0) { case __ClosureCtx_8029.Ctx(__param, _): __param; }).poisonAOEDotDuration, (switch (arg0) { case __ClosureCtx_8029.Ctx(_, __param): __param; }), null);
        }
    }

    @:generated public static function __anon_21346(arg0: __ClosureCtx_8031): Void {
        (switch (arg0) { case __ClosureCtx_8031.Ctx(_, _, __param): __param; }).deflagration(((switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; }).cx + (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; }).cy + (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; }).hei * 0.5, (switch (arg0) { case __ClosureCtx_8031.Ctx(__param, _, _): __param; }).modDeathGrenadeRadius * 24.0, 16711680, 8401798);
        var e: tool.Team.TeamIterator;
        if ((switch (arg0) { case __ClosureCtx_8031.Ctx(__param, _, _): __param; })._team == null) {
            e = null;
        } else {
            var var93: tool.Team = (switch (arg0) { case __ClosureCtx_8031.Ctx(__param, _, _): __param; })._team;
            e = var93.opponentsIterator.reset(var93);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var135: Bool;
            if (e1.life > 0 && !e1.destroyed) {
                var var99: en.Mob = (switch (arg0) { case __ClosureCtx_8031.Ctx(__param, _, _): __param; });
                if (e1.canBeHitBy(var99)) {
                    var var18: Entity;
                    var18 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                    var var25: Bool;
                    if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var25 = false;
                    } else {
                        var var23: LevelMap = ((switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; })._level == null ? null : (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; })._level.map);
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        if (e1Cx >= 0 && e1Cx < var23.wid && e1Cy >= 0 && e1Cy < var23.hei) {
                            var wid2: Int;
                            wid2 = var23.wid;
                            var25 = var23.collisions[e1Cx + e1Cy * var23.wid] & 1 != 0;
                        } else {
                            var25 = true;
                        }
                    }
                    if (var25) {
                        var var120: en.gr.EnemyGrenade;
                        var120 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var e1Cx2: Int;
                        e1Cx2 = e1.cx;
                        var var123: Int;
                        var123 = e1.cx - 1;
                        var e1Cy2: Int;
                        e1Cy2 = e1.cy;
                        var sightCheckCase2: Bool;
                        sightCheckCase2 = var120.sightCheckCase(var123, e1.cy, false, null);
                        var var134: Bool;
                        if (!sightCheckCase2) {
                            var var126: en.gr.EnemyGrenade;
                            var126 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                            var e1Cx3: Int;
                            e1Cx3 = e1.cx;
                            var var129: Int;
                            var129 = e1.cx + 1;
                            var e1Cy3: Int;
                            e1Cy3 = e1.cy;
                            var134 = var126.sightCheckCase(var129, e1.cy, false, null);
                        } else {
                            var134 = true;
                        }
                        var135 = var134;
                    } else {
                        var var136: en.gr.EnemyGrenade;
                        var136 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var cx2: Int;
                        cx2 = var136.cx;
                        var cx3: Float;
                        cx3 = var136.cx;
                        var var139: en.gr.EnemyGrenade;
                        var139 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var xr2: Float;
                        xr2 = var139.xr;
                        var var146: Int;
                        var146 = Std.int((cx3 + var139.xr) * 24.0 / 24.0);
                        var var147: en.gr.EnemyGrenade;
                        var147 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var cy2: Int;
                        cy2 = var147.cy;
                        var cy3: Float;
                        cy3 = var147.cy;
                        var var150: en.gr.EnemyGrenade;
                        var150 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var yr2: Float;
                        yr2 = var150.yr;
                        var var154: Float;
                        var154 = (cy3 + var150.yr) * 24.0;
                        var var155: en.gr.EnemyGrenade;
                        var155 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var hei3: Float;
                        hei3 = var155.hei;
                        var var162: Int;
                        var162 = Std.int((var154 - var155.hei * 0.5) / 24.0);
                        var e1Cx4: Int;
                        e1Cx4 = e1.cx;
                        var e1Cx5: Float;
                        e1Cx5 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var171: Int;
                        var171 = Std.int((e1Cx5 + e1.xr) * 24.0 / 24.0);
                        var e1Cy4: Int;
                        e1Cy4 = e1.cy;
                        var e1Cy5: Float;
                        e1Cy5 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var176: Float;
                        var176 = (e1Cy5 + e1.yr) * 24.0;
                        var e1Hei2: Float;
                        e1Hei2 = e1.hei;
                        var var182: Int;
                        var182 = Std.int((var176 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var183: Int;
                            var183 = var146;
                            var var36: Int;
                            var36 = var162;
                            var var37: Int;
                            var37 = var171;
                            var var38: Int;
                            var38 = var182;
                            var var185: LevelMap = (var18._level == null ? null : var18._level.map);
                            var var28: LevelMap;
                            var var44: Bool;
                            if (var146 >= 0 && var146 < var185.wid && var162 >= 0 && var162 < var185.hei) {
                                var var204: Bool;
                                if (var146 >= 0 && var146 < var185.wid && var162 >= 0 && var162 < var185.hei) {
                                    var wid3: Int;
                                    wid3 = var185.wid;
                                    var204 = var185.collisions[var146 + var162 * var185.wid] & 1 != 0;
                                } else {
                                    var204 = true;
                                }
                                if (var204) {
                                    var wid5: Int;
                                    wid5 = var185.wid;
                                    if (var185.collisions[var146 + var162 * var185.wid] & 4 == 0) {
                                        if (false) {
                                            if (var18._level == null) {
                                                var28 = null;
                                            } else {
                                                var28 = var18._level.map;
                                            }
                                            if (var146 >= 0 && var146 < var28.wid && var162 >= 0 && var162 < var28.hei) {
                                                if (var28.collisions[var146 + var162 * var28.wid] & 8 != 0) {
                                                    if (var28.hasColl(var146, var162 + 1)) {
                                                        var44 = var146 >= 0 && var146 < var28.wid && var162 - 1 >= 0 && var162 - 1 < var28.hei && var28.collisions[var146 + (var162 - 1) * var28.wid] & 512 != 0;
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
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = true;
                                }
                            } else {
                                if (false) {
                                    if (var18._level == null) {
                                        var28 = null;
                                    } else {
                                        var28 = var18._level.map;
                                    }
                                    if (var146 >= 0 && var146 < var28.wid && var162 >= 0 && var162 < var28.hei) {
                                        if (var28.collisions[var146 + var162 * var28.wid] & 8 != 0) {
                                            if (var28.hasColl(var146, var162 + 1)) {
                                                var44 = var146 >= 0 && var146 < var28.wid && var162 - 1 >= 0 && var162 - 1 < var28.hei && var28.collisions[var146 + (var162 - 1) * var28.wid] & 512 != 0;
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
                                    var44 = false;
                                }
                            }
                            var var47: Bool;
                            if (!var44) {
                                var var271: LevelMap = (var18._level == null ? null : var18._level.map);
                                var var273: Int;
                                var273 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var271.wid;
                                var var276: Int;
                                var276 = var146 + var162 * var271.wid;
                                if (var276 >= var271.fastSpots.length) {
                                    var47 = false;
                                } else {
                                    var var48: SpotFlags;
                                    var48 = var271.fastSpots[var276];
                                    if (var48 != null && (var273 > 31 ? var48.high : var48.low) & 1 << var273 != 0) { var47 = true; } else { var47 = false; }
                                }
                            } else {
                                var47 = true;
                            }
                            var var397: Bool;
                            if (var47) {
                                var var287: LevelMap = (var18._level == null ? null : var18._level.map);
                                var var42: LevelMap;
                                var var51: Bool;
                                if (var171 >= 0 && var171 < var287.wid && var182 >= 0 && var182 < var287.hei) {
                                    var var309: Bool;
                                    if (var171 >= 0 && var171 < var287.wid && var182 >= 0 && var182 < var287.hei) {
                                        var wid7: Int;
                                        wid7 = var287.wid;
                                        var309 = var287.collisions[var171 + var182 * var287.wid] & 1 != 0;
                                    } else {
                                        var309 = true;
                                    }
                                    if (var309) {
                                        var wid8: Int;
                                        wid8 = var287.wid;
                                        if (var287.collisions[var171 + var182 * var287.wid] & 4 == 0) {
                                            if (false) {
                                                if (var18._level == null) {
                                                    var42 = null;
                                                } else {
                                                    var42 = var18._level.map;
                                                }
                                                if (var171 >= 0 && var171 < var42.wid && var182 >= 0 && var182 < var42.hei) {
                                                    if (var42.collisions[var171 + var182 * var42.wid] & 8 != 0) {
                                                        if (var42.hasColl(var171, var182 + 1)) {
                                                            var51 = var171 >= 0 && var171 < var42.wid && var182 - 1 >= 0 && var182 - 1 < var42.hei && var42.collisions[var171 + (var182 - 1) * var42.wid] & 512 != 0;
                                                        } else {
                                                            var51 = true;
                                                        }
                                                    } else {
                                                        var51 = false;
                                                    }
                                                } else {
                                                    var51 = false;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var18._level == null) {
                                            var42 = null;
                                        } else {
                                            var42 = var18._level.map;
                                        }
                                        if (var171 >= 0 && var171 < var42.wid && var182 >= 0 && var182 < var42.hei) {
                                            if (var42.collisions[var171 + var182 * var42.wid] & 8 != 0) {
                                                if (var42.hasColl(var171, var182 + 1)) {
                                                    var51 = var171 >= 0 && var171 < var42.wid && var182 - 1 >= 0 && var182 - 1 < var42.hei && var42.collisions[var171 + (var182 - 1) * var42.wid] & 512 != 0;
                                                } else {
                                                    var51 = true;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                }
                                var var52: Bool;
                                if (!var51) {
                                    var var378: LevelMap = (var18._level == null ? null : var18._level.map);
                                    var var380: Int;
                                    var380 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var378.wid;
                                    var var383: Int;
                                    var383 = var171 + var182 * var378.wid;
                                    if (var383 >= var378.fastSpots.length) {
                                        var52 = false;
                                    } else {
                                        var var388: SpotFlags;
                                        var388 = var378.fastSpots[var383];
                                        if (var388 != null && (var380 > 31 ? var388.high : var388.low) & 1 << var380 != 0) { var52 = true; } else { var52 = false; }
                                    }
                                } else {
                                    var52 = true;
                                }
                                var397 = !var52;
                            } else {
                                var397 = true;
                            }
                            if (var397) {
                                var135 = false;
                            } else {
                                var var400: Int;
                                var400 = var182 - var162;
                                var var401: Int;
                                var401 = var171 - var146;
                                var var403: Int;
                                var403 = (var400 < 0 ? -var400 : var400);
                                var var405: Int;
                                var405 = (var401 < 0 ? -var401 : var401);
                                var var406: Bool;
                                var406 = var403 > var405;
                                if (var403 > var405) {
                                    var183 = var162;
                                    var36 = var146;
                                    var37 = var182;
                                    var38 = var171;
                                }
                                if (var37 < var183) {
                                    var var407: Int;
                                    var407 = var183;
                                    var183 = var37;
                                    var37 = var407;
                                    var var408: Int;
                                    var408 = var36;
                                    var36 = var38;
                                    var38 = var408;
                                }
                                var var409: Int;
                                var409 = var37 - var183;
                                var var410: Int;
                                var410 = var38 - var36;
                                var var412: Int;
                                var var412T: Int = (var410 < 0 ? -var410 : var410);
                                var412 = Math.floor(var412T);
                                var var416: Int;
                                var416 = Math.floor(var409 / 2.0);
                                var var56: Int;
                                var56 = var36;
                                var var57: Int;
                                var57 = (var36 < var38 ? 1 : -1);
                                var var417: Bool;
                                var417 = true;
                                if (var406) {
                                    var var59: Int;
                                    var59 = var37 + 1;
                                    for (var418 in var183...var59) {
                                        var var420: LevelMap = (var18._level == null ? null : var18._level.map);
                                        var var453: LevelMap;
                                        var var65: Bool;
                                        if (var56 >= 0 && var56 < var420.wid && var418 >= 0 && var418 < var420.hei) {
                                            var var439: Bool;
                                            if (var56 >= 0 && var56 < var420.wid && var418 >= 0 && var418 < var420.hei) {
                                                var wid4: Int;
                                                wid4 = var420.wid;
                                                var439 = var420.collisions[var56 + var418 * var420.wid] & 1 != 0;
                                            } else {
                                                var439 = true;
                                            }
                                            if (var439) {
                                                var wid10: Int;
                                                wid10 = var420.wid;
                                                if (var420.collisions[var56 + var418 * var420.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var18._level == null) {
                                                            var453 = null;
                                                        } else {
                                                            var453 = var18._level.map;
                                                        }
                                                        if (var56 >= 0 && var56 < var453.wid && var418 >= 0 && var418 < var453.hei) {
                                                            if (var453.collisions[var56 + var418 * var453.wid] & 8 != 0) {
                                                                if (var453.hasColl(var56, var418 + 1)) {
                                                                    var65 = var56 >= 0 && var56 < var453.wid && var418 - 1 >= 0 && var418 - 1 < var453.hei && var453.collisions[var56 + (var418 - 1) * var453.wid] & 512 != 0;
                                                                } else {
                                                                    var65 = true;
                                                                }
                                                            } else {
                                                                var65 = false;
                                                            }
                                                        } else {
                                                            var65 = false;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var18._level == null) {
                                                    var453 = null;
                                                } else {
                                                    var453 = var18._level.map;
                                                }
                                                if (var56 >= 0 && var56 < var453.wid && var418 >= 0 && var418 < var453.hei) {
                                                    if (var453.collisions[var56 + var418 * var453.wid] & 8 != 0) {
                                                        if (var453.hasColl(var56, var418 + 1)) {
                                                            var65 = var56 >= 0 && var56 < var453.wid && var418 - 1 >= 0 && var418 - 1 < var453.hei && var453.collisions[var56 + (var418 - 1) * var453.wid] & 512 != 0;
                                                        } else {
                                                            var65 = true;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        }
                                        var var67: Bool;
                                        if (!var65) {
                                            var var507: LevelMap = (var18._level == null ? null : var18._level.map);
                                            var var509: Int;
                                            var509 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var507.wid;
                                            var var512: Int;
                                            var512 = var56 + var418 * var507.wid;
                                            if (var512 >= var507.fastSpots.length) {
                                                var67 = false;
                                            } else {
                                                var var517: SpotFlags;
                                                var517 = var507.fastSpots[var512];
                                                if (var517 != null && (var509 > 31 ? var517.high : var517.low) & 1 << var509 != 0) { var67 = true; } else { var67 = false; }
                                            }
                                        } else {
                                            var67 = true;
                                        }
                                        if (!var67) {
                                            var417 = false;
                                            break;
                                        }
                                        var var527: Int;
                                        var527 = var416 - var412;
                                        var416 = var527;
                                        if (var527 < 0) {
                                            var56 += var57;
                                            var416 += var409;
                                        }
                                    }
                                } else {
                                    var var533: Int;
                                    var533 = var37 + 1;
                                    for (var534 in var183...var533) {
                                        var var536: LevelMap = (var18._level == null ? null : var18._level.map);
                                        var var572: LevelMap;
                                        var var627: Bool;
                                        if (var534 >= 0 && var534 < var536.wid && var56 >= 0 && var56 < var536.hei) {
                                            var var558: Bool;
                                            if (var534 >= 0 && var534 < var536.wid && var56 >= 0 && var56 < var536.hei) {
                                                var wid12: Int;
                                                wid12 = var536.wid;
                                                var558 = var536.collisions[var534 + var56 * var536.wid] & 1 != 0;
                                            } else {
                                                var558 = true;
                                            }
                                            if (var558) {
                                                var wid13: Int;
                                                wid13 = var536.wid;
                                                if (var536.collisions[var534 + var56 * var536.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var18._level == null) {
                                                            var572 = null;
                                                        } else {
                                                            var572 = var18._level.map;
                                                        }
                                                        if (var534 >= 0 && var534 < var572.wid && var56 >= 0 && var56 < var572.hei) {
                                                            if (var572.collisions[var534 + var56 * var572.wid] & 8 != 0) {
                                                                if (var572.hasColl(var534, var56 + 1)) {
                                                                    var627 = var534 >= 0 && var534 < var572.wid && var56 - 1 >= 0 && var56 - 1 < var572.hei && var572.collisions[var534 + (var56 - 1) * var572.wid] & 512 != 0;
                                                                } else {
                                                                    var627 = true;
                                                                }
                                                            } else {
                                                                var627 = false;
                                                            }
                                                        } else {
                                                            var627 = false;
                                                        }
                                                    } else {
                                                        var627 = false;
                                                    }
                                                } else {
                                                    var627 = true;
                                                }
                                            } else {
                                                var627 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var18._level == null) {
                                                    var572 = null;
                                                } else {
                                                    var572 = var18._level.map;
                                                }
                                                if (var534 >= 0 && var534 < var572.wid && var56 >= 0 && var56 < var572.hei) {
                                                    if (var572.collisions[var534 + var56 * var572.wid] & 8 != 0) {
                                                        if (var572.hasColl(var534, var56 + 1)) {
                                                            var627 = var534 >= 0 && var534 < var572.wid && var56 - 1 >= 0 && var56 - 1 < var572.hei && var572.collisions[var534 + (var56 - 1) * var572.wid] & 512 != 0;
                                                        } else {
                                                            var627 = true;
                                                        }
                                                    } else {
                                                        var627 = false;
                                                    }
                                                } else {
                                                    var627 = false;
                                                }
                                            } else {
                                                var627 = false;
                                            }
                                        }
                                        var var637: Bool;
                                        if (!var627) {
                                            var var629: LevelMap = (var18._level == null ? null : var18._level.map);
                                            var var631: Int;
                                            var631 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var629.wid;
                                            var var634: Int;
                                            var634 = var534 + var56 * var629.wid;
                                            if (var634 >= var629.fastSpots.length) {
                                                var637 = false;
                                            } else {
                                                var var640: SpotFlags;
                                                var640 = var629.fastSpots[var634];
                                                if (var640 != null && (var631 > 31 ? var640.high : var640.low) & 1 << var631 != 0) { var637 = true; } else { var637 = false; }
                                            }
                                        } else {
                                            var637 = true;
                                        }
                                        if (!var637) {
                                            var417 = false;
                                            break;
                                        }
                                        var var650: Int;
                                        var650 = var416 - var412;
                                        var416 = var650;
                                        if (var650 < 0) {
                                            var56 += var57;
                                            var416 += var409;
                                        }
                                    }
                                }
                                var135 = var417;
                            }
                        } else {
                            var var654: Int;
                            var654 = var146;
                            var var655: Int;
                            var655 = var162;
                            var var656: Int;
                            var656 = var171;
                            var var657: Int;
                            var657 = var182;
                            var var68: ((Int, Int) -> Bool) = (false ? (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; }).isPositionEmptyWithoutOneWay : (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; }).isPositionEmpty);
                            if (var68(var146, var162) && var68(var171, var182)) {
                                var var663: Int;
                                var663 = var182 - var162;
                                var var664: Int;
                                var664 = var171 - var146;
                                var var666: Int;
                                var666 = (var663 < 0 ? -var663 : var663);
                                var var668: Int;
                                var668 = (var664 < 0 ? -var664 : var664);
                                var var669: Bool;
                                var669 = var666 > var668;
                                if (var666 > var668) {
                                    var654 = var162;
                                    var655 = var146;
                                    var656 = var182;
                                    var657 = var171;
                                }
                                if (var656 < var654) {
                                    var var670: Int;
                                    var670 = var654;
                                    var654 = var656;
                                    var656 = var670;
                                    var var671: Int;
                                    var671 = var655;
                                    var655 = var657;
                                    var657 = var671;
                                }
                                var var672: Int;
                                var672 = var656 - var654;
                                var var673: Int;
                                var673 = var657 - var655;
                                var var677: Int;
                                var var677T: Int = (var673 < 0 ? -var673 : var673);
                                var677 = Math.floor(var677T);
                                var var681: Int;
                                var681 = Math.floor(var672 / 2.0);
                                var var682: Int;
                                var682 = var655;
                                var var683: Int;
                                var683 = (var655 < var657 ? 1 : -1);
                                var var684: Bool;
                                var684 = true;
                                if (var669) {
                                    var var687: Int;
                                    var687 = var656 + 1;
                                    for (var688 in var654...var687) {
                                        if (!var68(var682, var688)) {
                                            var684 = false;
                                            break;
                                        }
                                        var var691: Int;
                                        var691 = var681 - var677;
                                        var681 = var691;
                                        if (var691 < 0) {
                                            var682 += var683;
                                            var681 += var672;
                                        }
                                    }
                                } else {
                                    var var697: Int;
                                    var697 = var656 + 1;
                                    for (var698 in var654...var697) {
                                        if (!var68(var698, var682)) {
                                            var684 = false;
                                            break;
                                        }
                                        var var701: Int;
                                        var701 = var681 - var677;
                                        var681 = var701;
                                        if (var701 < 0) {
                                            var682 += var683;
                                            var681 += var672;
                                        }
                                    }
                                }
                                var135 = var684;
                            } else {
                                var135 = false;
                            }
                        }
                    }
                } else {
                    var135 = false;
                }
            } else {
                var135 = false;
            }
            var var744: Bool;
            if (var135) {
                var var707: Float;
                if (e1 == null) {
                    var707 = 99999.0;
                } else {
                    var var709: Float;
                    if (e1 == null) {
                        var709 = 99999.0;
                    } else {
                        var var711: en.gr.EnemyGrenade;
                        var711 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var cx4: Int;
                        cx4 = var711.cx;
                        var cx5: Float;
                        cx5 = var711.cx;
                        var var714: en.gr.EnemyGrenade;
                        var714 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var xr3: Float;
                        xr3 = var714.xr;
                        var var716: Float;
                        var716 = cx5 + var714.xr;
                        var e1Cx6: Int;
                        e1Cx6 = e1.cx;
                        var e1Cx7: Float;
                        e1Cx7 = e1.cx;
                        var e1Xr2: Float;
                        e1Xr2 = e1.xr;
                        var var721: Float;
                        var721 = var716 - (e1Cx7 + e1.xr);
                        var var722: en.gr.EnemyGrenade;
                        var722 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var cy4: Int;
                        cy4 = var722.cy;
                        var cy5: Float;
                        cy5 = var722.cy;
                        var var725: en.gr.EnemyGrenade;
                        var725 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var yr3: Float;
                        yr3 = var725.yr;
                        var var727: Float;
                        var727 = cy5 + var725.yr;
                        var var728: en.gr.EnemyGrenade;
                        var728 = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                        var hei2: Float;
                        hei2 = var728.hei;
                        var var730: Float;
                        var730 = var727 - 0.020833333333333332 * var728.hei;
                        var e1Cy6: Int;
                        e1Cy6 = e1.cy;
                        var e1Cy7: Float;
                        e1Cy7 = e1.cy;
                        var e1Yr2: Float;
                        e1Yr2 = e1.yr;
                        var var734: Float;
                        var734 = e1Cy7 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var737: Float;
                        var737 = var730 - (var734 - 0.020833333333333332 * e1.hei);
                        var709 = var721 * var721 + var737 * var737;
                    }
                    var707 = Math.sqrt(var709);
                }
                var744 = var707 <= (switch (arg0) { case __ClosureCtx_8031.Ctx(__param, _, _): __param; }).modDeathGrenadeRadius;
            } else {
                var744 = false;
            }
            if (var744) {
                var var745: en.gr.EnemyGrenade = (switch (arg0) { case __ClosureCtx_8031.Ctx(_, __param, _): __param; });
                var var746: en.Mob = (switch (arg0) { case __ClosureCtx_8031.Ctx(__param, _, _): __param; });
                var modDeathGrenadeDamage2: Float = var746.modDeathGrenadeDamage;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(var745, var746.modDeathGrenadeDamage, null);
                tool.atk.AttackUtils.hit(a, e1);
            }
        }
    }
}

class MobThreat implements hxbit.Serializable {
    @:s public var e: Entity;
    @:s public var score: Float;
    @:s public var max: Float;
    public function new(e: Entity, score: Float, max: Float) {
        this.e = e;
        this.score = score;
        this.max = max;
    }

}
