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
        var dir: Int = ((((pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>).length : Int) % 2 == 0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
        var bumpResistance: Float;
        if (props2.bumpResistance != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            bumpResistance = cast(this._infos.props.bumpResistance, Float);
        } else {
            bumpResistance = 0.0;
        }
        this.bumpResistance = bumpResistance;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var baseWeight: Float;
        if (this._infos.weight == null) {
            baseWeight = 0.0;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            baseWeight = cast(this._infos.weight, Float) * (0.8 + Math.random() * 0.3999999999999999);
        }
        this.baseWeight = baseWeight;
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var amazonBrutal: en.mob.AmazonBrutal = new en.mob.AmazonBrutal(lvl, x, y, dmg, life, false);
                    amazonBrutal.init();
                    return amazonBrutal;
                };
            case "AmazonSurvival":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var amazonSurvival: en.mob.AmazonSurvival = new en.mob.AmazonSurvival(lvl, x, y, dmg, life, false);
                    amazonSurvival.init();
                    return amazonSurvival;
                };
            case "AmazonTactic":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var amazonTactic: en.mob.AmazonTactic = new en.mob.AmazonTactic(lvl, x, y, dmg, life, false);
                    amazonTactic.init();
                    return amazonTactic;
                };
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var boilerRoom: en.mob.BoilerRoom = new en.mob.BoilerRoom(lvl, x, y, dmg, life, true);
                    boilerRoom.init();
                    return boilerRoom;
                };
            case "Blobby":
                createFunc = en.mob.Blobby.create;
            case "Blowgunner":
                createFunc = en.mob.Blowgunner.create;
            case "BoilerRoom":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var boilerRoom: en.mob.BoilerRoom = new en.mob.BoilerRoom(lvl, x, y, dmg, life, false);
                    boilerRoom.init();
                    return boilerRoom;
                };
            case "Bomber":
                createFunc = en.mob.Bomber.create;
            case "BonePillar":
                createFunc = en.mob.BonePillar.create;
            case "BoneThrower":
                createFunc = en.mob.BoneThrower.create;
            case "BootlegBowman":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var bootlegBowman: en.mob.BootlegBowman = new en.mob.BootlegBowman(lvl, x, y, dmg, life, false);
                    bootlegBowman.init();
                    return bootlegBowman;
                };
            case "BootlegHomunculus":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var bootlegHomunculus: en.mob.BootlegHomunculus = new en.mob.BootlegHomunculus(lvl, x, y, dmg, life, true);
                    bootlegHomunculus.init();
                    return bootlegHomunculus;
                };
            case "BootlegRandom":
                createFunc = (lvl, x, y, dmg, life) -> en.mob.BootlegRandom.create(lvl, x, y, dmg, life, false);
            case "BootlegShovelman":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var bootlegShovelman: en.mob.BootlegShovelman = new en.mob.BootlegShovelman(lvl, x, y, dmg, life, false);
                    bootlegShovelman.init();
                    return bootlegShovelman;
                };
            case "BootlegSwordsman":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var bootlegSwordsman: en.mob.BootlegSwordsman = new en.mob.BootlegSwordsman(lvl, x, y, dmg, life, false);
                    bootlegSwordsman.init();
                    return bootlegSwordsman;
                };
            case "Buer":
                createFunc = en.mob.Buer.create;
            case "Bull":
                createFunc = en.mob.Bull.create;
            case "CastleKnight":
                createFunc = en.mob.CastleKnight.create;
            case "ClusterGrenader":
                createFunc = en.mob.ClusterGrenader.create;
            case "Collector":
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var collector: en.mob.boss.Collector = new en.mob.boss.Collector(lvl, x, y, dmg, life, false);
                    collector.init();
                    return collector;
                };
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var gardenerBoss: en.mob.boss.GardenerBoss = new en.mob.boss.GardenerBoss(lvl, x, y, dmg, life);
                    gardenerBoss.init();
                    return gardenerBoss;
                };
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var hauntedArmor: en.mob.HauntedArmor = new en.mob.HauntedArmor(lvl, x, y, dmg, life, true);
                    hauntedArmor.init();
                    return hauntedArmor;
                };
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var werewolf: en.mob.Werewolf = new en.mob.Werewolf(lvl, x, y, dmg, life, true);
                    werewolf.init();
                    return werewolf;
                };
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var s_Worm: en.mob.S_Worm = new en.mob.S_Worm(lvl, x, y, "S_Worm", dmg, life);
                    s_Worm.init();
                    return s_Worm;
                };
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var shopMimic: en.mob.ShopMimic = new en.mob.ShopMimic(lvl, x, y, dmg, life, MerchantType.Talismans, en.mob.BonusAttackType.All, null);
                    shopMimic.init();
                    return shopMimic;
                };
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
                createFunc = function(lvl: pr.Level, x: Int, y: Int, dmg: Int, life: Int): en.Mob {
                    var werewolf: en.mob.Werewolf = new en.mob.Werewolf(lvl, x, y, dmg, life, false);
                    werewolf.init();
                    return werewolf;
                };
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
        var move: tool.AutoMove = this.move;
        return Std.downcast(move, tool.mv.MobWalk);
    }

    public function get_mvFly(): tool.mv.MvFly {
        var move: tool.AutoMove = this.move;
        return Std.downcast(move, tool.mv.MvFly);
    }

    public function get_mvBounce(): tool.mv.MobWalkBounce {
        var move: tool.AutoMove = this.move;
        return Std.downcast(move, tool.mv.MobWalkBounce);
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
        var value: Float = 1.0 - this.get_slowPerStack() * super.countAffect(133);
        if (value < 0.0) {
            return 0.0;
        }
        return (value > 1.0 ? 1.0 : value);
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
        var n: Null<Int>;
        if (max == null) {
            n = null;
        } else {
            n = Std.int(cast(max, Int) * mul);
        }
        super.initLife(v2, n);
    }

    public override function init(): Void {
        this.initCDBData();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var moveSpeedMul: Float;
        if (this._infos.props.moveSpeedMul == null) {
            moveSpeedMul = 1.0;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            moveSpeedMul = cast(this._infos.props.moveSpeedMul, Float);
        }
        this.baseMoveSpeedMul = moveSpeedMul;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var movePauseMul: Float;
        if (this._infos.props.movePauseMul == null) {
            movePauseMul = 1.0;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            movePauseMul = cast(this._infos.props.movePauseMul, Float);
        }
        this.baseMovePauseMul = movePauseMul;
        super.init();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (this._infos.glowInnerColor != null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var glowInnerColor: Null<Int> = this._infos.glowInnerColor;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(glowInnerColor, Int), this._infos.glowOuterColor, null, null);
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
        var values: Array<Float> = [0.3];
        var rand: libs.Rand = null;
        var value: Float;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value = values[0];
            } else {
                var value2: Float;
                value2 = values[0];
                var value3: Float;
                if (rand == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float;
                    seed = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = seed;
                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value4: Float;
                value4 = value2 * value3;
                value = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
            }
        } else {
            if (rand == null) {
                var value5: Float;
                value5 = values[0];
                var value6: Float;
                value6 = values[1];
                value = value5 + Math.random() * (value6 - value5);
            } else {
                var value7: Float;
                value7 = values[0];
                var seed2: Float;
                seed2 = (rand.seed * 16807.0) % 2147483647.0;
                rand.seed = seed2;
                value = value7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value7);
            }
        }
        this.moveWalkPause = value;
        this.threatDistanceAttack = (15 : Float);
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get("ChangeTargetThreshold");
        }
        var cValue3: Float;
        if (c == null) {
            cValue3 = 0.0;
        } else {
            var cValue: Dynamic = c.value1;
            var rand2: libs.Rand = null;
            if (cValue == null) {
                cValue3 = 0.0;
            } else {
                var typeof: Type.ValueType;
                typeof = Type.typeof(cValue);
                switch (typeof) {
                    case TInt, TFloat:
                        cValue3 = cast(cValue, Float);
                    case TBool:
                        cValue3 = (cast(cValue, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var cValue2: Array<Float>;
                        cValue2 = cValue;
                        if (cValue2.length == 1) {
                            if (Cdb.NO_RANDOM) {
                                cValue3 = cValue2[0];
                            } else {
                                var cValue4: Float = cValue2[0];
                                var value8: Float;
                                if (rand2 == null) {
                                    value8 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed3: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                    rand2.seed = seed3;
                                    value8 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value9: Float = cValue4 * value8;
                                cValue3 = (Type.typeof(cValue2[0]) == Type.ValueType.TInt ? Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) : value9);
                            }
                        } else {
                            if (rand2 == null) {
                                var cValue5: Float = cValue2[0];
                                var cValue6: Float = cValue2[1];
                                cValue3 = cValue5 + Math.random() * (cValue6 - cValue5);
                            } else {
                                var cValue7: Float = cValue2[0];
                                var seed4: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                rand2.seed = seed4;
                                cValue3 = cValue7 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (cValue2[1] - cValue7);
                            }
                        }
                    case TClass(String):
                        cValue3 = cast(Std.parseInt("0x" + (cValue == null ? null : Std.string(cValue)).substr(1, 999)), Int);
                    default:
                        cValue3 = 0.0;
                }
            }
        }
        this.threatChangeTargetThreshold = cValue3;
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
        var values2: Array<Float> = [100.0];
        var rand3: libs.Rand = null;
        var value10: Float;
        if (values2.length == 1) {
            if (Cdb.NO_RANDOM) {
                value10 = values2[0];
            } else {
                var value11: Float;
                value11 = values2[0];
                var value12: Float;
                if (rand3 == null) {
                    value12 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed5: Float;
                    seed5 = (rand3.seed * 16807.0) % 2147483647.0;
                    rand3.seed = seed5;
                    value12 = 0.9 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value13: Float;
                value13 = value11 * value12;
                value10 = (Type.typeof(values2[0]) == Type.ValueType.TInt ? Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) : value13);
            }
        } else {
            if (rand3 == null) {
                var value14: Float;
                value14 = values2[0];
                var value15: Float;
                value15 = values2[1];
                value10 = value14 + Math.random() * (value15 - value14);
            } else {
                var value16: Float;
                value16 = values2[0];
                var seed6: Float;
                seed6 = (rand3.seed * 16807.0) % 2147483647.0;
                rand3.seed = seed6;
                value10 = value16 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (values2[1] - value16);
            }
        }
        this.fallMobLowDamage = value10;
        var values3: Array<Float> = [250.0];
        var rand6: libs.Rand = null;
        var value17: Float;
        if (values3.length == 1) {
            if (Cdb.NO_RANDOM) {
                value17 = values3[0];
            } else {
                var value18: Float;
                value18 = values3[0];
                var value19: Float;
                if (rand6 == null) {
                    value19 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed7: Float;
                    seed7 = (rand6.seed * 16807.0) % 2147483647.0;
                    rand6.seed = seed7;
                    value19 = 0.9 + ((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value20: Float;
                value20 = value18 * value19;
                value17 = (Type.typeof(values3[0]) == Type.ValueType.TInt ? Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) : value20);
            }
        } else {
            if (rand6 == null) {
                var value21: Float;
                value21 = values3[0];
                var value22: Float;
                value22 = values3[1];
                value17 = value21 + Math.random() * (value22 - value21);
            } else {
                var value23: Float;
                value23 = values3[0];
                var seed8: Float;
                seed8 = (rand6.seed * 16807.0) % 2147483647.0;
                rand6.seed = seed8;
                value17 = value23 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * (values3[1] - value23);
            }
        }
        this.fallMobHighDamage = value17;
        var values4: Array<Float> = [45.0];
        var rand4: libs.Rand = null;
        var value24: Float;
        if (values4.length == 1) {
            if (Cdb.NO_RANDOM) {
                value24 = values4[0];
            } else {
                var value25: Float;
                value25 = values4[0];
                var value26: Float;
                if (rand4 == null) {
                    value26 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed9: Float;
                    seed9 = (rand4.seed * 16807.0) % 2147483647.0;
                    rand4.seed = seed9;
                    value26 = 0.9 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value27: Float;
                value27 = value25 * value26;
                value24 = (Type.typeof(values4[0]) == Type.ValueType.TInt ? Std.int((value27 > 0.0 ? value27 + 0.5 : (value27 < 0.0 ? value27 - 0.5 : 0.0))) : value27);
            }
        } else {
            if (rand4 == null) {
                var value28: Float;
                value28 = values4[0];
                var value29: Float;
                value29 = values4[1];
                value24 = value28 + Math.random() * (value29 - value28);
            } else {
                var value30: Float;
                value30 = values4[0];
                var seed10: Float;
                seed10 = (rand4.seed * 16807.0) % 2147483647.0;
                rand4.seed = seed10;
                value24 = value30 + ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * (values4[1] - value30);
            }
        }
        this.fallMobForceDamage = value24;
        var values6: Array<Float> = [45.0];
        var rand5: libs.Rand = null;
        var value31: Float;
        if (values6.length == 1) {
            if (Cdb.NO_RANDOM) {
                value31 = values6[0];
            } else {
                var value32: Float;
                value32 = values6[0];
                var value33: Float;
                if (rand5 == null) {
                    value33 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed11: Float;
                    seed11 = (rand5.seed * 16807.0) % 2147483647.0;
                    rand5.seed = seed11;
                    value33 = 0.9 + ((Std.int(seed11) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value34: Float;
                value34 = value32 * value33;
                value31 = (Type.typeof(values6[0]) == Type.ValueType.TInt ? Std.int((value34 > 0.0 ? value34 + 0.5 : (value34 < 0.0 ? value34 - 0.5 : 0.0))) : value34);
            }
        } else {
            if (rand5 == null) {
                var value35: Float;
                value35 = values6[0];
                var value36: Float;
                value36 = values6[1];
                value31 = value35 + Math.random() * (value36 - value35);
            } else {
                var value37: Float;
                value37 = values6[0];
                var seed12: Float;
                seed12 = (rand5.seed * 16807.0) % 2147483647.0;
                rand5.seed = seed12;
                value31 = value37 + ((Std.int(seed12) & 1073741823) : Int) % 10007 / 10007.0 * (values6[1] - value37);
            }
        }
        this.fallMobForceSplashDamage = value31;
        this.modBloodthirstHealPercentage = 0.05;
        this.modBloodthirstHealSuspend = (4 : Float);
        this.modDeathGrenadeTimer = (1 : Float);
        this.modDeathGrenadeRadius = 2.5;
        var values5: Array<Float> = [5.0];
        var rand7: libs.Rand = null;
        var value38: Float;
        if (values5.length == 1) {
            if (Cdb.NO_RANDOM) {
                value38 = values5[0];
            } else {
                var value39: Float;
                value39 = values5[0];
                var value40: Float;
                if (rand7 == null) {
                    value40 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed13: Float;
                    seed13 = (rand7.seed * 16807.0) % 2147483647.0;
                    rand7.seed = seed13;
                    value40 = 0.9 + ((Std.int(seed13) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value41: Float;
                value41 = value39 * value40;
                value38 = (Type.typeof(values5[0]) == Type.ValueType.TInt ? Std.int((value41 > 0.0 ? value41 + 0.5 : (value41 < 0.0 ? value41 - 0.5 : 0.0))) : value41);
            }
        } else {
            if (rand7 == null) {
                var value42: Float;
                value42 = values5[0];
                var value43: Float;
                value43 = values5[1];
                value38 = value42 + Math.random() * (value43 - value42);
            } else {
                var value44: Float;
                value44 = values5[0];
                var seed14: Float;
                seed14 = (rand7.seed * 16807.0) % 2147483647.0;
                rand7.seed = seed14;
                value38 = value44 + ((Std.int(seed14) & 1073741823) : Int) % 10007 / 10007.0 * (values5[1] - value44);
            }
        }
        this.modDeathGrenadeDamage = value38;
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
        var life: Float = this.life;
        this.life = Math.ceil(life * lifePrct);
    }

    public function callInitLife(): Void {
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life2: Dynamic = this._infos.life;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var life3: Float;
        if (life2 == null) {
            life3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(life2);
            switch (typeof) {
                case TInt, TFloat:
                    life3 = cast(life2, Float);
                case TBool:
                    life3 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var life4: Array<Float>;
                    life4 = life2;
                    if (life4.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            life3 = life4[0];
                        } else {
                            var life5: Float = life4[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = life5 * value;
                            life3 = (Type.typeof(life4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag) {
                            life3 = (life4[0] + life4[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var life6: Float = life4[0];
                                var life7: Float = life4[1];
                                life3 = life6 + Math.random() * (life7 - life6);
                            } else {
                                var life8: Float = life4[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                life3 = life8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (life4[1] - life8);
                            }
                        }
                    }
                case TClass(String):
                    life3 = cast(Std.parseInt("0x" + (life2 == null ? null : Std.string(life2)).substr(1, 999)), Int);
                default:
                    life3 = 0.0;
            }
        }
        var life: Int = Math.ceil(life3 * Main.ME.options.assistMode.enemyHealth);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (cast(this._infos.props.doNotScaleLife, Bool)) {
            this.initLife(life, null);
        } else {
            var scaleMobLifeToTier: Float = Const.scaleMobLifeToTier(life, this.trueLifeTier);
            this.initLife(scaleMobLifeToTier, null);
        }
    }

    public override function initGfx(): Void {
        var activeCond: (Void -> Bool);
        var closureCtx_7971: __ClosureCtx_7971;
        var onUpdate: (Void -> Void);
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
                var emitters: Array<Emitter> = cast fx2.emitters;
                emitters.push(particleEmitter);
                activeCond = () -> {
        var viewport: Viewport = fx2.viewport;
        var x2: Float = particleEmitter.x;
        var y2: Float = particleEmitter.y;
        var padding: Int = particleEmitter.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2) return false;
            var value: Float = viewport.x - (viewport.wid >> 1) - padding;
            var wid: Float = particleEmitter.wid;
            if (x2 + wid < value) return false;
        if (viewport.y + (viewport.hei >> 1) + padding < y2) return false;
        var value2: Float = viewport.y - (viewport.hei >> 1) - padding;
        if (y2 + particleEmitter.hei < value2) return false;
        return true;
    };
                particleEmitter.activeCond = activeCond;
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
                onUpdate = function(): Void {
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
                            var y = this.spr.y;
                            var rpW: Null<Float> = null;
                            var rpH: Null<Float> = null;
                            particleEmitter.x = this.spr.x;
                            particleEmitter.y = y;
                            if (rpW != null) particleEmitter.wid = cast(rpW,Float);
                            if (rpH != null) particleEmitter.hei = cast(rpH,Float);
                            if (rpH == null && rpW != null) particleEmitter.hei = cast(rpW,Float);
                        }
                    } else {
                        var y = this.spr.y;
                        var rpW: Null<Float> = null;
                        var rpH: Null<Float> = null;
                        particleEmitter.x = this.spr.x;
                        particleEmitter.y = y;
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
                particleEmitter.onUpdate = onUpdate;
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
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && !this.isUnconscious() && !this.moveBlocked() && (!this.aiLocked() || this._level.game.hasCinematic())) {
            return this.isMovingAtWalkSpeed();
        }
        return false;
    }

    public function isMovingAtWalkSpeed(): Bool {
        var dx2: Float = this.dx;
        return (dx2 < 0.0 ? -dx2 : dx2) >= 0.03 * this.getMoveSpeedMul();
    }

    public function onDetectRevealer(h: en.Hero): Void {
        var dir: Int = (h == null ? this.dir : ((this.cx + this.xr) * 24.0 > (h.cx + h.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
            var revealer: Entity = this.revealer;
            var dir: Int = (revealer == null ? this.dir : ((revealer.cx + revealer.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            this.addThreat(this.revealer, 100.0);
        }
        this.visible = true;
        this.lockAiS(this.revealDurationS);
        this.cd._setS(262144000, this.revealDurationS, false);
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(262144000);
        var frames: Float = (get3 == null ? 0.0 : get3.frames);
        cd3._setF(260046848, frames / this.cd.baseFps * 0.75 * cd4.baseFps, false);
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
        var life3: Float;
        var value: Float;
        if (this.elite) {
            return;
        }
        this.elite = true;
        var n: Int = Std.int(((this : en.Mob).brutalityTier + (this : en.Mob).survivalTier + (this : en.Mob).tacticTier) / 3.0) + 1;
        super.setBrutalityTier(n);
        super.setSurvivalTier(n);
        super.setTacticTier(n);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life: Dynamic = this._infos.life;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        if (life == null) {
            life3 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(life);
            switch (typeof) {
                case TInt, TFloat:
                    life3 = cast(life, Float);
                case TBool:
                    life3 = (cast(life, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var life4: Array<Float> = life;
                    if (life4.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            life3 = life4[0];
                        } else {
                            var life5: Float = life4[0];
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                value = 0.9 + rand.rand() * 0.20000000000000007;
                            }
                            var value2: Float = life5 * value;
                            var value3: Float = (Type.typeof(life4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            life3 = value3;
                        }
                    } else {
                        if (flag) {
                            life3 = (life4[0] + life4[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var life6: Float = life4[0];
                                var life7: Float = life4[1];
                                life3 = life6 + Math.random() * (life7 - life6);
                            } else {
                                var life8: Float = life4[0];
                                life3 = life8 + rand.rand() * (life4[1] - life8);
                            }
                        }
                    }
                case TClass(String):
                    life3 = cast(Std.parseInt("0x" + (life == null ? null : Std.string(life)).substr(1, 999)), Int);
                default:
                    life3 = 0.0;
            }
        }
        var scaleMobLifeToTier: Float = Const.scaleMobLifeToTier(life3 + 420.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        this.initLife(scaleMobLifeToTier, null);
        var bumpResistance: Float = this.bumpResistance;
        this.bumpResistance = (bumpResistance > 0.75 ? bumpResistance : 0.75);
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
        var user: User = (this._level == null ? null : this._level.game.user);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        e.forcedBlueprint = user.getPokebombBlueprintFor(this._infos.id, cast this._level.game.hero.blueprints);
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
        var dir: Int = e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
        return this.setDirDelayed(dir);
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
        var value: Float = t * 30.0;
        var delayedVolte: { var dir: Int; var tf: Int; } = { dir: d, tf: Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))) };
        this.delayedVolte = delayedVolte;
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
                var flag: Bool = (this.queuedOldSkill == null ? false : unavailableSkill == null || this.queuedOldSkill.a == unavailableSkill);
                return !flag;
            }
        }
        return false;
    }

    public function canUseAggressiveTeleport(): Bool {
        var flag: Bool;
        if (this.life > 0 && !this.destroyed && (this._level.game.user.br_hasAggressiveMobs() || this.cd.fastCheck.exists(58720256)) && this._team == this._level.teamMob) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = this._infos.genTags & ((cast 1 : Int) << 2) == 0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && !this.elite) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag2 = this._infos.genTags & ((cast 1 : Int) << 5) == 0;
        } else {
            flag2 = false;
        }
        var n: Null<Int>;
        var n2: Null<Int>;
        var n3: Null<Int>;
        var n4: Null<Int>;
        var n5: Null<Int>;
        var levelMap: LevelMap;
        if (flag2) {
            n = null;
            n2 = null;
            n3 = null;
            n4 = 0;
            n5 = null;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
        } else {
            return false;
        }
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag3: Bool;
        if (n != null) {
            flag3 = infosFlagsProps.genFlags & 1 << cast(n, Int) != 0;
        } else {
            if (n2 != null) {
                flag3 = infosFlagsProps.lootFlags & 1 << cast(n2, Int) != 0;
            } else {
                if (n3 != null) {
                    flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n3, Int) != 0;
                } else {
                    if (n4 != null) {
                        flag3 = infosFlagsProps.metaFlags & 1 << cast(n4, Int) != 0;
                    } else {
                        flag3 = n5 == null || infosFlagsProps.visualFlags & 1 << cast(n5, Int) != 0;
                    }
                }
            }
        }
        return !flag3;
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
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        if (user.br_hasInfection() && this.isHitAddInfection) {
            this.setAffectS(115, 99999.0, cast 0, null);
        }
        this.aggrTeleport.dynOnCharging = (this_) -> {
            var n63_2: Bool;
            var value: Float;
            var get2: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            var flag: Bool;
            if (this_ >= 0.4 && !this.cd._hasSetF(60817408, this.cd.baseFps, false)) {
                var this2: en.Mob = this;
                var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this2, null, 16711680, cast 1, inf.charge * 0.8, false);
                var x2: Float = (this.btTarget.cx + 0.5) * 24.0;
                var y2: Int = (this.btTarget.cy + 1) * 24;
                o.x = x2;
                o.y = y2;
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
        this.aggrTeleport.dynOnExecute = function(rtLiftedArg: Float): Void {
            ui.Console.ME.flags.exists("aggTel");
            var btTargetCx: Int = this.btTarget.cx;
            var dir: Int;
            if (this.cx < btTargetCx) {
                dir = 1;
            } else {
                var btTargetCx2: Int = this.btTarget.cx;
                if (btTargetCx2 < this.cx) {
                    dir = -1;
                } else {
                    dir = this.dir;
                }
            }
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            this.setPosCase(this.btTarget.cx, this.btTarget.cy, null, null);
            this._level.lAudio.playEventAt(sfxRelease, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(65011712, this.getAiLockS() * 0.8 * cd3.baseFps, false);
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            var pf: Platform = levelMap2.platformGrid[this.cx + this.cy * levelMap2.wid];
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
                var n63_2: Bool;
                var value: Float;
                var get2: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var flag: Bool;
                if(inf>=0.4 && !this.cd._hasSetF(60817408,this.cd.baseFps,false)){
                    var this2: en.Mob = this;
                    var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this2, null, 10769627, cast 1, inf1.charge * 0.8, false);
                    var x2: Float = (this.btTarget.cx + 0.5) * 24.0;
                    var y2: Int = (this.btTarget.cy + 1) * 24;
                    o.x = x2;
                    o.y = y2;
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
                var dir: Int;
                var cdInst: tool.Cooldown.ToolCdInst;
                var levelMap2: LevelMap;
                ui.Console.ME.flags.exists("aggTel");
                var btTargetCx: Int = this.btTarget.cx;
                if (this.cx < btTargetCx) {
                    dir = 1;
                } else {
                    var btTargetCx2: Int = this.btTarget.cx;
                    if (btTargetCx2 < this.cx) {
                        dir = -1;
                    } else {
                        dir = this.dir;
                    }
                }
                var dir2: Int = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
                this.setPosCase(this.btTarget.cx, this.btTarget.cy, null, null);
                this._level.lAudio.playEventAt(sfxRelease1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                var cd2: tool.Cooldown = this.cd;
                var cd3: tool.Cooldown = this.cd;
                cd2._setF(65011712, this.getAiLockS() * 0.8 * cd3.baseFps, false);
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var pf: Platform = levelMap2.platformGrid[this.cx + this.cy * levelMap2.wid];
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
            var fn: (Void -> Void) = function() {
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
                    var value2: Float = Math.random() * 6.28;
                    ang = value2;
                    this._level.fx.linePreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, ang, inf.radius * 24.0, inf.charge, 16711680, null);
                    return;
                };
                atk.dynOnExecute = function(rtLiftedArg: Float): Void {
                    var cd2: tool.Cooldown = this.cd;
                    cd2._setF(71303168, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                };
                this.eSpecialAtkUpdate = () -> {
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var value3: Float;
                    var value29: Float;
                    var fn2: Float;
                    var propsDps: Dynamic;
                    var typeof: Type.ValueType;
                    var str: String;
                    var value4: Float;
                    var value5: Float;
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
                        var team: tool.Team = this._team;
                        e = team.opponentsIterator.reset(team);
                    }
                    while (e.hasNext()) {
                        e1 = e.next();
                        if (e1.life > 0 && !e1.destroyed) {
                            var this3: en.Mob = this;
                            if (!e1.canBeHitBy(this3) || e1.cd.fastCheck.exists(75497472)) { continue; } {
                                value3 = (e1.cx + e1.xr) * 24.0;
                                var value7: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var value8: Float = (x - tx) * (x - tx) + (y - ty) * (y - ty);
                                if (value8 == 0.0) {
                                    value29 = (value3 - x) * (value3 - x) + (value7 - y) * (value7 - y);
                                } else {
                                    var value9: Float = ((value3 - x) * (tx - x) + (value7 - y) * (ty - y)) / value8;
                                    var value10: Float = (value9 < 0.0 ? 0.0 : (value9 > 1.0 ? 1.0 : value9));
                                    fn2 = x + value10 * (tx - x); var tmpY=y+value10*(ty-y);
                                    value29 = (value3 - fn2) * (value3 - fn2) + (value7 - tmpY) * (value7 - tmpY);
                                }
                                var value11: Float = Math.sqrt(value29);
                                var e1Radius: Float = e1.radius;
                                var propsRange: Float = cast(inf.props.range, Int);
                                if (e1Radius + propsRange >= value11) {
                                    propsDps = inf.props.dps;
                                    var propsDps2: Float;
                                    var trR0_var2: libs.Rand = null;
                                    var trR0_var3: Bool = false;
                                    if (propsDps == null) {
                                        propsDps2 = 0.0;
                                    } else {
                                        var trR0_typeof2: Type.ValueType = Type.typeof(propsDps);
                                        switch (trR0_typeof2) {
                                            case TInt, TFloat:
                                                propsDps2 = cast(propsDps, Float);
                                            case TBool:
                                                propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                            case TClass(Array):
                                                var trR0_var15: Array<Float>;
                                                trR0_var15 = propsDps;
                                                if (trR0_var15.length == 1) {
                                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                                        propsDps2 = trR0_var15[0];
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
                                                        propsDps2 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                                    }
                                                } else {
                                                    if (trR0_var3) {
                                                        propsDps2 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                                    } else {
                                                        if (trR0_var2 == null) {
                                                            var trR0_var94: Float = trR0_var15[0];
                                                            var trR0_var100: Float = trR0_var15[1];
                                                            propsDps2 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                                        } else {
                                                            var trR0_var110: Float = trR0_var15[0];
                                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                                            trR0_var2.seed = trR0_var118;
                                                            propsDps2 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                                        }
                                                    }
                                                }
                                            case TClass(String):
                                                propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                            default:
                                                propsDps2 = 0.0;
                                        }
                                    }
                                    a = tool.atk.AttackUtils.createFromMob(this, propsDps2 * cast(inf.props.tick, Float), null);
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
            var n136: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "rotor" || Std.is(this, en.mob.AggressiveZombie) || Std.is(this, en.mob.Bomber) || Std.is(this, en.mob.Demon)) {
                n136 = 0;
            } else {
                n136 = 1;
            }
            skillList.add(fn, n136);
            var n137: Null<Int>;
            var cellToRoom2: Int;
            var fn3: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("aoeShock");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "aoeShock";
                var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
                atk.addSurroundingCircle(inf.radius * 1.75);
                atk.canUse = () -> !this.cd.fastCheck.exists(77594624);
                atk.dynOnCharging = function(rtLiftedArg: Float): Void {
                    this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf.radius * 24.0, rtLiftedArg, 16711680);
                };
                atk.dynOnExecute = function(rtLiftedArg: Float): Void {
                    var cd2: tool.Cooldown = this.cd;
                    cd2._setF(77594624, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                };
                this.eSpecialAtkUpdate = () -> {
                    var n63_2: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var n135: Float;
                    var n138: Float;
                    var this10: Float;
                    var propsDps: Dynamic;
                    var typeof: Type.ValueType;
                    var str2: String;
                    var values: Array<Float>;
                    var value30: Float;
                    var value29: Float;
                    var n137: Float;
                    var a: tool.atk.AttackData;
                    var ang: Float;
                    var cellToRoom2: Float;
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
                        var team4: tool.Team = this._team;
                        e = team4.opponentsIterator.reset(team4);
                    }
                    while (e.hasNext()) {
                        e1 = e.next();
                        if (e1.life > 0 && !e1.destroyed) {
                            var this11: en.Mob = this;
                            if (!e1.canBeHitBy(this11) || e1.cd.fastCheck.exists(81788928)) { continue; } {
                                if (e1 == null) {
                                    n135 = 99999.0;
                                } else {
                                    n138 = (this.cx + this.xr) * 24.0;
                                    var value31: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                                    this10 = (e1.cx + e1.xr) * 24.0;
                                    var value32: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                    n135 = Math.sqrt((n138 - this10) * (n138 - this10) + (value31 - value32) * (value31 - value32));
                                }
                                if (inf.radius * 24.0 + e1.radius >= n135) {
                                    propsDps = inf.props.dps;
                                    var propsDps4: Float;
                                    var trR1_var2: libs.Rand = null;
                                    var trR1_var3: Bool = false;
                                    if (propsDps == null) {
                                        propsDps4 = 0.0;
                                    } else {
                                        var trR1_typeof2: Type.ValueType = Type.typeof(propsDps);
                                        switch (trR1_typeof2) {
                                            case TInt, TFloat:
                                                propsDps4 = cast(propsDps, Float);
                                            case TBool:
                                                propsDps4 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                            case TClass(Array):
                                                var trR1_var15: Array<Float>;
                                                trR1_var15 = propsDps;
                                                if (trR1_var15.length == 1) {
                                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                                        propsDps4 = trR1_var15[0];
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
                                                        propsDps4 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                                    }
                                                } else {
                                                    if (trR1_var3) {
                                                        propsDps4 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                                    } else {
                                                        if (trR1_var2 == null) {
                                                            var trR1_var94: Float = trR1_var15[0];
                                                            var trR1_var100: Float = trR1_var15[1];
                                                            propsDps4 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                                        } else {
                                                            var trR1_var110: Float = trR1_var15[0];
                                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                            trR1_var2.seed = trR1_var118;
                                                            propsDps4 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                                        }
                                                    }
                                                }
                                            case TClass(String):
                                                propsDps4 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                            default:
                                                propsDps4 = 0.0;
                                        }
                                    }
                                    a = tool.atk.AttackUtils.createFromMob(this, propsDps4 * cast(inf.props.tick, Float), null);
                                    a.addTag(7);
                                    a.addTags([6, 0]);
                                    tool.atk.AttackUtils.hit(a, e1);
                                    if (a.isSuccess()) {
                                        ang = Math.atan2((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e1.cx + e1.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                                        cellToRoom2 = Math.cos(ang) * cast(inf.props.bump, Float);
                                        var value33: Float = Math.sin(ang) * cast(inf.props.bump, Float);
                                        e1.bump(cellToRoom2, value33, null);
                                    }
                                    e1Cd = e1.cd;
                                    var frames2: Float = Math.ffloor(cast(inf.props.tick, Float) * e1.cd.baseFps * 1000.0) / 1000.0;
                                    get3 = e1Cd.fastCheck.get(81788928);
                                    if (get3 != null && frames2 < get3.frames && false) {
                                        continue;
                                    }
                                    if (frames2 <= 0.0 && get3 != null) {
                                        if (get3 != null) {
                                            e1Cd.cdList.remove(get3);
                                            get3.frames = 0.0;
                                            e1Cd.fastCheck.remove(get3.k);
                                        }
                                    } else {
                                        if (get3 != null) {
                                            get3.frames = frames2;
                                        } else {
                                            cdInst2 = new tool.Cooldown.ToolCdInst(81788928, frames2);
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
            var n2: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "aoeShock") {
                n2 = 0;
            } else {
                n2 = 1;
            }
            skillList.add(fn3, n2);
            var n3: Null<Int>;
            var frames: LevelMap;
            var cy6: Int;
            var eCx: Int;
            var value13: Float;
            var fn2: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("groundShock");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "groundShock";
                var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
                atk.addFrontRect(cast(inf.props.distance, Float), 3.0, null, null, true);
                atk.canUse = function(): Bool {
                    var levelMap: LevelMap;
                    if (!this.cd.fastCheck.exists(83886080)) {
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    var arg0Cx: Int = this.cx;
                    var arg0Cy: Int = this.cy;
                    return !(levelMap.hasColl(arg0Cx, arg0Cy));
                };
                atk.dynOnChargeStart = function(): Void { this._level.fx.linePreviewBasic((this.cx + this.xr) * 24.0 - cast(inf.props.distance, Float) * 24.0, (this.cy + this.yr) * 24.0 - cast(inf.props.height, Float), 0.0, cast(inf.props.distance, Float) * 2.0 * 24.0, inf.charge, 11800078); };
                atk.dynOnExecute = function(rtLiftedArg: Float): Void {
                    var cd2: tool.Cooldown = this.cd;
                    cd2._setF(83886080, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                };
                this.eSpecialAtkUpdate = () -> {
                    var levelMap29: LevelMap;
                    var wid2: Int;
                    var value2: Bool;
                    var levelMap3: LevelMap;
                    var wid3: Int;
                    var flag2: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var e1Cx: Int;
                    var e1Cx2: Float;
                    var values: Entity;
                    var is2: Bool;
                    var str2: Bool;
                    var value5: en.Mob;
                    var value14: LevelMap;
                    var e1Cx3: Int;
                    var mob: en.Mob;
                    var e1Cx4: Int;
                    var n4: Int;
                    var sightCheckCase: Bool;
                    var mob2: en.Mob;
                    var e1Cx5: Int;
                    var eCx: Int;
                    var e1Cy3: Int;
                    var flag3: Bool;
                    var mob3: en.Mob;
                    var cellToRoom2: en.Mob;
                    var xr2: Float;
                    var value13: Int;
                    var mob4: en.Mob;
                    var cy5: Float;
                    var mob5: en.Mob;
                    var yr2: Float;
                    var value15: Float;
                    var mob6: en.Mob;
                    var hei: Float;
                    var n5: Int;
                    var e1Cx6: Int;
                    var e1Cx7: Float;
                    var e1Xr2: Float;
                    var n6: Int;
                    var e1Cy4: Int;
                    var e1Cy5: Float;
                    var e1Yr: Float;
                    var value16: Float;
                    var e1Hei: Float;
                    var n7: Int;
                    var n8: Int;
                    var n9: Int;
                    var this2: Int;
                    var n10: Int;
                    var levelMap4: LevelMap;
                    var flag4: Bool;
                    var levelMap30: LevelMap;
                    var list: Array<Int>;
                    var n11: Int;
                    var n12: Int;
                    var n13: Int;
                    var flag5: Bool;
                    var levelMap5: LevelMap;
                    var n14: Int;
                    var wid8: Int;
                    var n15: Int;
                    var flag6: Bool;
                    var x2: SpotFlags;
                    var n16: Int;
                    var levelMap6: LevelMap;
                    var wid9: Int;
                    var flag7: Bool;
                    var wid10: Int;
                    var list2: Array<Int>;
                    var n17: Int;
                    var n18: Int;
                    var n19: Int;
                    var wid11: Int;
                    var spotFlags: SpotFlags;
                    var n20: Int;
                    var flag8: Bool;
                    var n21: Int;
                    var n22: Int;
                    var n23: Int;
                    var flag9: Bool;
                    var n24: Int;
                    var n25: Int;
                    var n26: Int;
                    var n27: Int;
                    var n28: Int;
                    var frames: Int;
                    var cy6: Int;
                    var flag10: Bool;
                    var n29: Int;
                    var levelMap7: LevelMap;
                    var flag11: Bool;
                    var wid12: Int;
                    var levelMap8: LevelMap;
                    var list3: Array<Int>;
                    var n30: Int;
                    var n31: Int;
                    var n32: Int;
                    var levelMap9: LevelMap;
                    var n33: Int;
                    var wid13: Int;
                    var n34: Int;
                    var flag13: Bool;
                    var fastSpots4: Array<Dynamic>;
                    var n35: Int;
                    var n36: Int;
                    var levelMap10: LevelMap;
                    var wid14: Int;
                    var flag14: Bool;
                    var wid15: Int;
                    var levelMap11: LevelMap;
                    var list4: Array<Int>;
                    var n38: Int;
                    var n39: Int;
                    var n40: Int;
                    var levelMap12: LevelMap;
                    var n41: Int;
                    var wid16: Int;
                    var n42: Int;
                    var fastSpots5: Array<Dynamic>;
                    var spotFlags3: SpotFlags;
                    var n43: Int;
                    var n44: Int;
                    var n45: Int;
                    var n46: Int;
                    var n47: Int;
                    var fn5: ((Int, Int) -> Bool);
                    var n48: Int;
                    var n49: Int;
                    var n50: Int;
                    var n51: Int;
                    var flag16: Bool;
                    var n52: Int;
                    var n53: Int;
                    var n54: Int;
                    var n55: Int;
                    var n56: Int;
                    var n57: Int;
                    var n58: Int;
                    var flag17: Bool;
                    var n59: Int;
                    var flag18: Bool;
                    var n60: Int;
                    var n61: Int;
                    var flag19: Bool;
                    var n62: Int;
                    var inf2: Rows.MobSkillRow;
                    var props4: Rows.MobSkillRowProps;
                    var propsDps: Dynamic;
                    var typeof: Type.ValueType;
                    var values2: Array<Float>;
                    var value18: Float;
                    var inf3: Rows.MobSkillRow;
                    var props5: Rows.MobSkillRowProps;
                    var a: tool.atk.AttackData;
                    var mobSkill2: Rows.MobSkillRow;
                    var props6: Rows.MobSkillRowProps;
                    var e1Cd: tool.Cooldown;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    var get3: Dynamic;
                    var cdList: Array<Dynamic>;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    if (!this.cd.fastCheck.exists(83886080)) {
                        return;
                    }
                    var fcx: Int = this.cx;
                    while (true) {
                        var this5: en.Mob = this;
                        var n139: Int = fcx - this5.cx;
                        var n63: Int = (n139 < 0 ? -n139 : n139);
                        var n63_2: Float = n63;
                        var inf4: Rows.MobSkillRow = inf;
                        var flag20: Bool;
                        if (cast(inf4.props.distance, Float) >= n63_2) {
                            var this4: en.Mob = this;
                            if (this4._level == null) {
                                levelMap29 = null;
                            } else {
                                levelMap29 = this._level.map;
                            }
                            var n138: Int = fcx - 1;
                            var this6: en.Mob = this;
                            var cy2: Int = this6.cy;
                            if (n138 >= 0 && n138 < levelMap29.wid && cy2 >= 0 && cy2 < levelMap29.hei) {
                                value2 = levelMap29.collisions[n138 + cy2 * levelMap29.wid] & 1 != 0;
                            } else {
                                value2 = true;
                            }
                            flag20 = !value2;
                        } else {
                            flag20 = false;
                        }
                        if (!flag20) {
                            break;
                        }
                        fcx--;
                    }
                    var tcx: Int = this.cx;
                    while (true) {
                        var this10: en.Mob = this;
                        var n64: Int = tcx - this10.cx;
                        var n65: Int = (n64 < 0 ? -n64 : n64);
                        var value19: Float = n65;
                        var inf5: Rows.MobSkillRow = inf;
                        if (cast(inf5.props.distance, Float) >= value19) {
                            var this7: en.Mob = this;
                            if (this7._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            var n66: Int = tcx + 1;
                            var this8: en.Mob = this;
                            var cy3: Int = this8.cy;
                            var flag21: Bool;
                            if (n66 >= 0 && n66 < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei) {
                                flag21 = levelMap3.collisions[n66 + cy3 * levelMap3.wid] & 1 != 0;
                            } else {
                                flag21 = true;
                            }
                            flag2 = !flag21;
                        } else {
                            flag2 = false;
                        }
                        if (!flag2) {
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
                        var team2: tool.Team = this._team;
                        e = team2.opponentsIterator.reset(team2);
                    }
                    while (e.hasNext()) {
                        var e1=e.next();if(e1.life<=0||e1.destroyed||!e1.canBeHitBy(this)||e1.cd.fastCheck.exists(88080384))continue;
                        var tr0_var361_2: Bool;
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
                                tr0_var361_2 = this.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || this.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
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
                                        tr0_var361_2 = false;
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
                                        tr0_var361_2 = tr0_var361;
                                    }
                                } else {
                                    var tr0_var598: Int = tr0_var95;
                                    var tr0_var599: Int = tr0_var106;
                                    var tr0_var600: Int = tr0_var115;
                                    var tr0_var601: Int = tr0_var126;
                                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                        tr0_var361_2 = false;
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
                                        tr0_var361_2 = tr0_var626;
                                    }
                                }
                            }
                        } else {
                            tr0_var361_2 = false;
                        }
                        if (tr0_var361_2) {
                            inf2 = inf;
                            propsDps = inf2.props.dps;
                            var propsDps3: Float;
                            var trR2_var2: libs.Rand = null;
                            var trR2_var3: Bool = false;
                            if (propsDps == null) {
                                propsDps3 = 0.0;
                            } else {
                                var trR2_typeof2: Type.ValueType = Type.typeof(propsDps);
                                switch (trR2_typeof2) {
                                    case TInt, TFloat:
                                        propsDps3 = cast(propsDps, Float);
                                    case TBool:
                                        propsDps3 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                    case TClass(Array):
                                        var trR2_var15: Array<Float>;
                                        trR2_var15 = propsDps;
                                        if (trR2_var15.length == 1) {
                                            if (trR2_var3 || Cdb.NO_RANDOM) {
                                                propsDps3 = trR2_var15[0];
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
                                                propsDps3 = (Type.typeof(trR2_var15[0]) == Type.ValueType.TInt ? Std.int((trR2_var63 > 0.0 ? trR2_var63 + 0.5 : (trR2_var63 < 0.0 ? trR2_var63 - 0.5 : 0.0))) : trR2_var63);
                                            }
                                        } else {
                                            if (trR2_var3) {
                                                propsDps3 = (trR2_var15[0] + trR2_var15[1]) * 0.5;
                                            } else {
                                                if (trR2_var2 == null) {
                                                    var trR2_var94: Float = trR2_var15[0];
                                                    var trR2_var100: Float = trR2_var15[1];
                                                    propsDps3 = trR2_var94 + Math.random() * (trR2_var100 - trR2_var94);
                                                } else {
                                                    var trR2_var110: Float = trR2_var15[0];
                                                    var trR2_var118: Float = (trR2_var2.seed * 16807.0) % 2147483647.0;
                                                    trR2_var2.seed = trR2_var118;
                                                    propsDps3 = trR2_var110 + ((Std.int(trR2_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR2_var15[1] - trR2_var110);
                                                }
                                            }
                                        }
                                    case TClass(String):
                                        propsDps3 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                    default:
                                        propsDps3 = 0.0;
                                }
                            }
                            var this9: en.Mob = this;
                            inf3 = inf;
                            a = tool.atk.AttackUtils.createFromMob(this9, propsDps3 * cast(inf3.props.tick, Float), null);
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
            var n69: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "groundShock") {
                n69 = 0;
            } else {
                n69 = 1;
            }
            skillList.add(fn2, n69);
            var fn6: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("firefly");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "fireFly";
                this.eSpecialAtkUpdate = () -> {
                    var flag24: Bool;
                    var cell3: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var frames: Float;
                    var get3: tool.Cooldown.ToolCdInst;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        flag24 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        flag24 = true;
                    }
                    if (flag24) {
                        return;
                    }
                    if (!this.cd._hasSetF(90177536, (0.7) * this.cd.baseFps, false)) {
                        var e: en.inter.FireflyElite = en.inter.FireflyElite.getFromOwner(this);
                        if (e == null) {
                            e = new en.inter.FireflyElite(this._level, this.cx, this.cy, this, inf);
                            e.init();
                            e.bump(0.0, -0.6, null);
                            var eCd: tool.Cooldown = e.cd;
                            frames = Math.ffloor(0.4 * e.cd.baseFps * 1000.0) / 1000.0;
                            get3 = eCd.fastCheck.get(92274688);
                            if (get3 != null && frames < get3.frames && false) {} else {
                                if (frames <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        eCd.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        eCd.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = frames;
                                    } else {
                                        cdInst2 = new tool.Cooldown.ToolCdInst(92274688, frames);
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
            var all: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "firefly") {
                all = 0;
            } else {
                all = 1;
            }
            skillList.add(fn6, all);
            var flag25: Bool;
            var fn7: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("cage");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "cage";
                var w: Int = Std.int(cast(inf.props.x, Float));
                var h: Int = Std.int(cast(inf.props.y, Float));
                var cell10: Array<Int> = ([] : Array<Int>);
                var cell13: Array<Int> = ([] : Array<Int>);
                var cell14: Array<Int> = ([] : Array<Int>);
                var cell15: Array<Int> = ([] : Array<Int>);var cell=cell15;var inf4=cell14;var cell2=cell10;var cell3=cell13;
                var rpUid = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
                cell[0] = 0;
                inf4[0] = 0;
                cell2[0] = 1;
                cell3[0] = 1;
                this.eSpecialAtkUpdate = () -> {
                    var values2: Bool;
                    var cx2: Int;
                    var cy2: Int;
                    var n138: Int;
                    var flag26: Bool;
                    var cd3: tool.Cooldown;
                    var get2: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var e1Cx: Int;
                    var e1Cy: Int;
                    var e1Cy: Int;
                    var n70: Int;
                    var n70: Array<Int>;
                    var n71: Int;
                    var n71: Int;
                    var dir: Bool;
                    var mobSkill: Rows.MobSkillRow;
                    var a: tool.atk.AttackData;
                    var mobSkill3: Rows.MobSkillRow;
                    var props2: Rows.MobSkillRowProps;
                    var e1Cy2: Int;
                    var e1Cy2: Int;
                    var e1Cx2: Int;
                    var mobSkill4: Rows.MobSkillRow;
                    var props3: Rows.MobSkillRowProps;
                    var mobSkill5: Rows.MobSkillRow;
                    var props4: Rows.MobSkillRowProps;
                    var cd4: tool.Cooldown;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    var get3: Dynamic;
                    var cdList: Array<Dynamic>;
                    var mobSkill6: Rows.MobSkillRow;
                    var cd2: tool.Cooldown;
                    var spotFlags4: SpotFlags;
                    var spotFlags4: Float;
                    var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    var get4: Dynamic;
                    var n72: Int;
                    var n72: tool.Cooldown.ToolCdInst;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var str2: LevelMap;
                    var cx3: Int;
                    var yr2: Float;
                    var cx4: Int;
                    var cx4: Int;
                    var cy3: Int;
                    var dy2: Float;
                    var flag27: Bool;
                    var flag27: Int;
                    var cell4: Bool;
                    var cell4: Array<Int>;
                    var cell5: Int;
                    var cell5: Array<Int>;
                    var n73: Int;
                    var n73: Int;
                    var this2: Bool;
                    var levelMap15: LevelMap;
                    var cx5: Float;
                    var cx5: Int;
                    var cy4: Int;
                    var cy4: Int;
                    var n74: Int;
                    var n75: Int;
                    var n76: Int;
                    var n77: Int;
                    var n78: Int;
                    var value18: Int;
                    var levelMap14: LevelMap;
                    var levelMap14: Int;
                    var n68: Int;
                    var levelMap16: LevelMap;
                    var levelMap17: LevelMap;
                    var levelMap18: LevelMap;
                    var n79: Int;
                    var n80: Int;
                    var flag12: Bool;
                    var flag12: Bool;
                    var spotFlags2: SpotFlags;
                    var n81: Int;
                    var levelMap19: LevelMap;
                    var levelMap13: LevelMap;
                    var y2: Bool;
                    var levelMap20: LevelMap;
                    var n82: Int;
                    var n83: Int;
                    var frames: Bool;
                    var spotFlags5: SpotFlags;
                    var n84: Int;
                    var flag28: Bool;
                    var n85: Int;
                    var n86: Int;
                    var n87: Int;
                    var n88: Int;
                    var flag29: Bool;
                    var n89: Int;
                    var n90: Int;
                    var n91: Int;
                    var n92: Int;
                    var n93: Int;
                    var n94: Int;
                    var n95: Int;
                    var flag30: Bool;
                    var n37: Int;
                    var levelMap21: LevelMap;
                    var wid2: Int;
                    var flag31: Bool;
                    var wid3: Int;
                    var levelMap22: LevelMap;
                    var list6: Array<Int>;
                    var n96: Int;
                    var n97: Int;
                    var n98: Int;
                    var flag25: Bool;
                    var levelMap23: LevelMap;
                    var n99: Int;
                    var wid4: Int;
                    var wid4: Int;
                    var n100: Int;
                    var flag15: Bool;
                    var fastSpots2: Array<Dynamic>;
                    var fastSpots2: Array<Dynamic>;
                    var spotFlags6: SpotFlags;
                    var n101: Int;
                    var n102: Int;
                    var n103: Int;
                    var levelMap24: LevelMap;
                    var wid5: Int;
                    var wid5: Int;
                    var flag32: Bool;
                    var wid6: Int;
                    var wid6: Int;
                    var levelMap25: LevelMap;
                    var list7: Array<Int>;
                    var n104: Int;
                    var n105: Int;
                    var n106: Int;
                    var flag33: Bool;
                    var levelMap26: LevelMap;
                    var n107: Int;
                    var wid7: Int;
                    var wid7: Int;
                    var n108: Int;
                    var flag34: Bool;
                    var fastSpots3: Array<Dynamic>;
                    var fastSpots3: Array<Dynamic>;
                    var spotFlags7: SpotFlags;
                    var n109: Int;
                    var n110: Int;
                    var n111: Int;
                    var n112: Int;
                    var n113: Int;
                    var n114: Int;
                    var fn4: ((Int, Int) -> Bool);
                    var n115: Int;
                    var n116: Int;
                    var n117: Int;
                    var n118: Int;
                    var flag35: Bool;
                    var n119: Int;
                    var n120: Int;
                    var n121: Int;
                    var n122: Int;
                    var n123: Int;
                    var n125: Int;
                    var n126: Int;
                    var n127: Int;
                    var flag36: Bool;
                    var n128: Int;
                    var flag37: Bool;
                    var n129: Int;
                    var n130: Int;
                    var flag38: Bool;
                    var n131: Int;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    var cdInst3: tool.Cooldown.ToolCdInst;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        values2 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        values2 = true;
                    }
                    if(values2||this.cd.fastCheck.exists(94371840))return;
                    var value6: Float;
                    if (this.cd.fastCheck.exists(96468992)) {
                        if (!this.cd.fastCheck.exists(98566144)) {
                            var curX=this.cx;var curY=this.cy;
                            var n: Null<Int> = -1;
                            if (n == null) {
                                n = 0;
                            }
                            if(curX>=cell[0]-cast(n,Int)&&cell[0]+cell2[0]-1+cast(n,Int)>=curX&&curY>=inf4[0]-cast(n,Int)&&inf4[0]+cell3[0]-1+cast(n,Int)>=curY){
                                var aTargetCx: Int = this.aTarget.cx;
                                var aTargetCy: Int = this.aTarget.cy;
                                flag26=!(aTargetCx>=cell[0]&&cell[0]+cell2[0]-1>=aTargetCx&&aTargetCy>=inf4[0]&&inf4[0]+cell3[0]-1>=aTargetCy);}else flag26=true;
                            if (flag26) {
                                cd3 = this.cd;
                                cd3._unsetK(96468992);
                            } else {
                                this._level.fx.lightningWall((cell[0] + 0.5) * 24.0, (inf4[0] + 0.5) * 24.0, (cell[0] + 0.5) * 24.0, (inf4[0] + cell3[0] - 1 + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                this._level.fx.lightningWall((cell[0] + cell2[0] - 1 + 0.5) * 24.0, (inf4[0] + 0.5) * 24.0, (cell[0] + cell2[0] - 1 + 0.5) * 24.0, (inf4[0] + cell3[0] - 1 + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                this._level.fx.lightningWall((cell[0] + 0.5) * 24.0, (inf4[0] + 0.5) * 24.0, (cell[0] + cell2[0] - 1 + 0.5) * 24.0, (inf4[0] + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                this._level.fx.lightningWall((cell[0] + 0.5) * 24.0, (inf4[0] + cell3[0] - 1 + 0.5) * 24.0, (cell[0] + cell2[0] - 1 + 0.5) * 24.0, (inf4[0] + cell3[0] - 1 + 0.5) * 24.0, 0.0, 0.0, 16711680, 6253216, true, null);
                                if (this._team == null) {
                                    e = null;
                                } else {
                                    var team3: tool.Team = this._team;
                                    e = team3.opponentsIterator.reset(team3);
                                }
                                while (e.hasNext()) {
                                    var e1=e.next();var onEdge:Bool;if(e1.life>0&&!e1.destroyed&&e1.canBeHitBy(this)){var x0=e1.cx;var y0=e1.cy;onEdge=(x0>=cell[0]&&cell[0]+cell2[0]-1>=x0&&(y0==inf4[0]||y0==inf4[0]+cell3[0]-1))||(y0>=inf4[0]&&inf4[0]+cell3[0]-1>=y0&&(x0==cell[0]||x0==cell[0]+cell2[0]-1));}else onEdge=false;
                                    if(onEdge){var a=tool.atk.AttackUtils.createFromMob(this,inf.power,null);
                                        a.addTag(7);
                                        a.addTag(9);
                                        var list5: Array<Int> = [6, 0];
                                        a.addTags(list5);
                                        tool.atk.AttackUtils.hit(a, e1);
                                        if (a.isSuccess()) {
                                            e1.setAffectS(8,cast(inf.props.stunTime,Float));
                                            e1.cancelVelocities();
                                            var my=inf4[0]+cell3[0]*0.5;var yy=Std.int(my)-e1.cy;var midX=cell[0]+cell2[0]*0.5;var a1=Math.atan2(yy,Std.int(midX)-e1.cx);e1.bump(Math.cos(a1)*cast(inf.props.bump,Float),Math.sin(a1)*cast(inf.props.bump,Float),null);
                                            if (Std.is(e1, en.Hero)) {
                                                this.cd._unsetK(96468992);this.cd._setF(94371840,inf.coolDown*this.cd.baseFps,false);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        var flag39: Bool;
                        if(this._level!=null&&(this._level==null?null:this._level.map)!=null){var lm=(this._level==null?null:this._level.map);var xx=this.cx;var yy=this.cy+1;if(!(lm.hasColl(xx,yy)&&this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr)&&this.dy==0.0)){
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    var levelMap27:LevelMap;                                    if (this._level == null) {
                                        levelMap27 = null;
                                    } else {
                                        levelMap27 = this._level.map;
                                    }
                                    var cx = this.cx;
                                    var cy = this.cy;
                                    flag39 = cx >= 0 && cx < levelMap27.wid && cy >= 0 && cy < levelMap27.hei && levelMap27.collisions[cx + cy * levelMap27.wid] & 512 != 0;
                                } else {
                                    flag39 = false;
                                }
                            } else {
                                flag39 = true;
                            }
                        } else {
                            flag39 = false;
                        }
                        if (flag39) {
                            flag27 = Std.int(this.cx - w * 0.5);
                            var n132: Int = Std.int(this.cy - h * 0.66);
                            cell4 = cell;
                            cell4[0] = flag27;
                            var inf6: Array<Int> = inf4;
                            inf6[0] = n132;
                            var cell6: Array<Int> = cell2;
                            cell6[0] = w;
                            cell5 = cell3;
                            cell5[0] = h;
                            var aTargetCx2: Int = this.aTarget.cx;
                            var aTargetCy2: Int = this.aTarget.cy;
                            var tr1_var361_2:Bool;if(aTargetCx2>=cell[0]&&cell[0]+cell2[0]-1>=aTargetCx2&&aTargetCy2>=inf4[0]&&inf4[0]+cell3[0]-1>=aTargetCy2){
                                var aTarget: Entity = this.aTarget;
                                var tr1_rtFlag0:Bool = false;
                                var tr1_rtLimit0:Null<Int> = null;
                                var tr1_rtOwner0:Entity = this;
                                var tr1_var13: Bool;
                                if (Std.is(aTarget, en.inter.Door) || Std.is(aTarget, en.active.EtheralDoorSocle)) {
                                    var tr1_var9: level.LevelMap;
                                    if (this._level == null) {
                                        tr1_var9 = null;
                                    } else {
                                        tr1_var9 = this._level.map;
                                    }
                                    var tr1_eCx: Int = aTarget.cx;
                                    var tr1_eCy: Int = aTarget.cy;
                                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                                } else {
                                    tr1_var13 = false;
                                }
                                if (tr1_var13) {
                                    tr1_var361_2 = this.sightCheckCase(aTarget.cx - 1, aTarget.cy, (null : Null<Int>)) || this.sightCheckCase(aTarget.cx + 1, aTarget.cy, (null : Null<Int>));
                                } else {
                                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                                    var tr1_var115: Int = Std.int((aTarget.cx + aTarget.xr) * 24.0 / 24.0);
                                    var tr1_var126: Int = Std.int(((aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5) / 24.0);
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
                                            tr1_var361_2 = false;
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
                                            tr1_var361_2 = tr1_var361;
                                        }
                                    } else {
                                        var tr1_var598: Int = tr1_var95;
                                        var tr1_var599: Int = tr1_var106;
                                        var tr1_var600: Int = tr1_var115;
                                        var tr1_var601: Int = tr1_var126;
                                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                            tr1_var361_2 = false;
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
                                            tr1_var361_2 = tr1_var626;
                                        }
                                    }
                                }
                            } else {
                                tr1_var361_2 = false;
                            }
                            if (tr1_var361_2) {
                                this.cd._setF(98566144, (inf.charge) * this.cd.baseFps, false);
                                this.cd._setF(96468992, cast(inf.props.duration, Float)*this.cd.baseFps, false);
                                this._level.fx.linePreviewBasic((cell[0] + 0.5) * 24.0, (inf4[0] + 0.5) * 24.0, 0.0, (cast(inf.props.x, Float) - 1.0) * 24.0, inf.charge, 16711680);
                                this._level.fx.linePreviewBasic((cell[0] + 0.5) * 24.0, (inf4[0] + cell3[0] - 1 + 0.5) * 24.0, 0.0, (cast(inf.props.x, Float) - 1.0) * 24.0, inf.charge, 16711680);
                                this._level.fx.linePreviewBasic((cell[0] + 0.5) * 24.0, (inf4[0] + 0.5) * 24.0, 1.57, (cast(inf.props.y, Float) - 1.0) * 24.0, inf.charge, 16711680);
                                this._level.fx.linePreviewBasic((cell[0] + cell2[0] - 1 + 0.5) * 24.0, (inf4[0] + 0.5) * 24.0, 1.57, (cast(inf.props.y, Float) - 1.0) * 24.0, inf.charge, 16711680);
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
                n137 = 0;
            } else {
                n137 = 1;
            }
            skillList.add(fn7, n137);
            var team2: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("clone");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "clone";
                this.eSpecialAtkUpdate = () -> {
                    var flag23: Bool;
                    var cell3: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var n138: Int;
                    var n64: Float;
                    var value19: Int;
                    var pf: Platform;
                    var team: Float;
                    var list8: Float;
                    var this3: Int;
                    var value30: Float;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        flag23 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        flag23 = true;
                    }
                    if (flag23) {
                        return;
                    }
                    if (!this.cd._hasSetF(100663296, (99999.0) * this.cd.baseFps, false)) {
                        var value17: Bool;
                        var value17: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                        var e: en.Mob = en.Mob.create(this.type, this._level, this.cx, this.cy, Std.int(value17));
                        e.setElite(true);
                        var current: Float = this.life * cast(inf.props.life, Float);
                        var max: Int = Math.round(this.maxLife * cast(inf.props.life, Float));
                        this.initLife(current, max);
                        e.initLife(current, max);
                        var this5: Float = -cast(inf.props.bump, Float);
                        var life: Int = this.life;
                        if (life > 0 && !this.destroyed) {
                            n138 = (this5 > 0.0 ? 1 : -1);
                            var value12: Float = 0.5 + (this.dx + this.bdx + (this5 < 0.0 ? -this5 : this5)) * 5.0;
                            var value21: Float;
                            if (this.get_pf() == null) {
                                value21 = 0.0;
                            } else {
                                n64 = this.cx + this.xr;
                                if (n138 == -1) {
                                    value19 = this.get_pf().left;
                                } else {
                                    pf = this.get_pf();
                                    value19 = pf.left + pf.wid - 1 + 1;
                                }
                                var value22: Float = n64 - value19;
                                value21 = (value22 < 0.0 ? -value22 : value22);
                            }
                            if (value12 < value21) {
                                this.bump(this5, -0.1, true);
                            }
                        }
                        var propsBump: Float = cast(inf.props.bump, Float);
                        if (e.life > 0 && !e.destroyed) {
                            var n124: Int = (propsBump > 0.0 ? 1 : -1);
                            var value23: Float = 0.5 + (e.dx + e.bdx + (propsBump < 0.0 ? -propsBump : propsBump)) * 5.0;
                            if (e.get_pf() == null) {
                                team = 0.0;
                            } else {
                                list8 = e.cx + e.xr;
                                if (n124 == -1) {
                                    this3 = e.get_pf().left;
                                } else {
                                    var pf2: Platform = e.get_pf();
                                    this3 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var edgeDelta = list8 - this3;
                                team = (edgeDelta < 0.0 ? -edgeDelta : edgeDelta);
                            }
                            if (value23 < team) {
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
                n3 = 0;
            } else {
                n3 = 1;
            }
            skillList.add(team2, n3);
            var fn8: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("invisibility");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "invisibility";
                this.eSpecialAtkUpdate = function() {
                    var n63_2: Bool;
                    if (this.aTarget != null) {
                        var arg0ATarget: Entity = this.aTarget;
                        n63_2 = !(arg0ATarget.life > 0 && !arg0ATarget.destroyed);
                    } else {
                        n63_2 = true;
                    }
                    if (n63_2) {
                        return;
                    }
                    this.setAffectS(48, 1.0);
                    this.setAffectResist(49, 1.0);
                };
            };
            var value24: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "invisibility" || Std.is(this, en.mob.Rampager)) {
                value24 = 0;
            } else {
                value24 = 1;
            }
            skillList.add(fn8, value24);
            var fn9: (Void -> Void) = function() {
                var cdInst: tool.Cooldown.ToolCdInst;
                this.cd._setF(111149056, (99999.0) * this.cd.baseFps, false);
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("shieldPylon");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "shieldPylon";
                this.eSpecialAtkUpdate = function(): Void {
                    var flag40: Bool;
                    if (this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        flag40 = !(aTarget2.life > 0 && !aTarget2.destroyed);
                    } else {
                        flag40 = true;
                    }
                    if(flag40||this.life<=0||this.destroyed)return;
                    var cell3=this.cd._hasSetF(113246208,0.15*this.cd.baseFps,false);
                    var flag22: Bool;
                    if(!cell3&&!this.cd.fastCheck.exists(115343360)){if(this._level!=null&&(this._level==null?null:this._level.map)!=null){
                            var this11: LevelMap = (this._level == null ? null : this._level.map);
                            var cx2: Int = this.cx;
                            var n135: Int = this.cy + 1;
                            if(!(this11.hasColl(cx2,n135)&&this.yr>=(this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr)&&this.dy==0.0)){
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    var levelMap3:LevelMap;                                                if (this._level == null) {
                                        levelMap3 = null;
                                    } else {
                                        levelMap3 = this._level.map;
                                    }
                                    var n66 = this.cx;
                                    var cy7 = this.cy;
                                    flag22 = n66 >= 0 && n66 < levelMap3.wid && cy7 >= 0 && cy7 < levelMap3.hei && levelMap3.collisions[n66 + cy7 * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag22 = false;
                                }
                            } else {
                                flag22 = true;
                            }
                        }else flag22=false;
                    } else {
                        flag22 = false;
                    }
                    if (flag22 && this.get_pf() != null) {
                        var count: Int = en.inter.ShieldPylon.countFor(this);
                        while(count++<cast(inf.props.count,Int)){
                            var pf: Platform = this.get_pf();
                            var list8: Array<Int> = ([] : Array<Int>);
                            var intIterator: IntIterator = new IntIterator(pf.left, pf.left+pf.wid-1+1);
                            var intIterator2: { function hasNext(): Bool; function next(): Int; };
                            intIterator2 = intIterator;
                            while (intIterator2.hasNext()) {
                                var choice=intIterator2.next(); list8.push(choice);
                            }
                            var dh:tool.DecisionHelper<Dynamic>=new tool.DecisionHelper(cast list8);
                            for (value3 in 0...dh.elementsCount) {
                                var fn: Bool;
                                if (!dh.all[value3].out) {
                                    var value25: Float = this.cx - (cast(dh.all[value3].item, Int) : Int);
                                    fn = !((value25 < 0.0 ? -value25 : value25) <= cast(inf.props.distance, Float));
                                } else {
                                    fn = false;
                                }
                                if (fn) {
                                    dh.all[value3].out = true;
                                }
                            }
                            for (flag26 in 0...dh.elementsCount) {
                                if (!dh.all[flag26].out) {
                                    var value26: Float = this.cx - (cast(dh.all[flag26].item, Int) : Int);
                                    var all: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[flag26];
                                    all.score += (value26 < 0.0 ? -value26 : value26) * 0.5;
                                }
                            }
                            for (i in 0...dh.elementsCount) {
                                if (!dh.all[i].out) {
                                    var value24: Float = this.aTarget.cx - (cast(dh.all[i].item, Int) : Int);
                                    var fn9: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i];
                                    fn9.score += (value24 < 0.0 ? -value24 : value24);
                                }
                            }
                            for(e in (cast pr.Level.inlineL41(this._level.entitiesByClass,55878):Array<en.inter.ShieldPylon>)){
                                if (e.life > 0 && !e.destroyed) {
                                    for (i2 in 0...dh.elementsCount) {
                                        if (!dh.all[i2].out) {
                                            var value14: Float = e.cx - (cast(dh.all[i2].item, Int) : Int);
                                            var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i2];
                                            all2.score += (value14 < 0.0 ? -value14 : value14) * 1.5;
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
            var n133: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "shieldPylon" || Std.is(this, en.mob.Shield) || Std.is(this, en.mob.Rampager) || Std.is(this, en.mob.Stomper) || Std.is(this, en.mob.Bomber) || Std.is(this, en.mob.Demon) || Std.is(this, en.mob.Golem)) {
                n133 = 0;
            } else {
                n133 = 1;
            }
            skillList.add(fn9, n133);
            var fn10: (Void -> Void) = function() {
                var inf: Rows.MobSkillRow = this.getEliteSkillInfos("horizontalWall");
                this.eSpecialInfos = inf;
                this.eliteSkillId = "horizontalWall";
                var x: Float = 0.0;
                var y: Float = 0.0;
                this.eSpecialAtkUpdate = () -> {
                    var n139: Float;
                    var flag41: Bool;
                    var flag41: Float;
                    var n141: Int;
                    var n141: Float;
                    var values2: Float;
                    var levelMap29: Bool;
                    var levelMap30: Bool;
                    var cdInst: tool.Cooldown.ToolCdInst;
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    var cdInst3: tool.Cooldown.ToolCdInst;
                    var e: tool.Team.TeamIterator;
                    var e1: Entity;
                    var propsDps: Dynamic;
                    var propsDps5: LevelMap;
                    var propsDps5: Float;
                    var typeof: Type.ValueType;
                    var n136: String;
                    var n142: Int;
                    var n142: Float;
                    var n140: Int;
                    var n140: Float;
                    var a: tool.atk.AttackData;
                    var propsBump: Float;
                    var e1Cd: tool.Cooldown;
                    var get5: tool.Cooldown.ToolCdInst;
                    var get5: tool.Cooldown.ToolCdInst;
                    if (!this.cd.fastCheck.exists(117440512) && this.aTarget != null) {
                        var aTarget2: Entity = this.aTarget;
                        if (aTarget2 == null) {
                            n139 = 99999.0;
                        } else {
                            if (aTarget2 == null) {
                                flag41 = 99999.0;
                            } else {
                                var halfCell = 0.020833333333333332;n141 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                                values2 = this.cy + this.yr - halfCell * this.hei - (aTarget2.cy + aTarget2.yr - halfCell * aTarget2.hei);
                                flag41 = n141 * n141 + values2 * values2;
                            }
                            n139 = Math.sqrt(flag41);
                        }
                        levelMap29 = n139 <= cast(inf.props.range, Int);
                    } else {
                        levelMap29 = false;
                    }
                    if (levelMap29) {
                        var value34: Float = this.cx - this.aTarget.cx;
                        levelMap30 = (value34 < 0.0 ? -value34 : value34) <= cast(inf.props.range, Int) * 0.6;
                    } else {
                        levelMap30 = false;
                    }
                    if (levelMap30) {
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
                            var team5: tool.Team = this._team;
                            e = team5.opponentsIterator.reset(team5);
                        }
                        while (e.hasNext()) {
                            e1 = e.next();
                            var flag42: Bool;
                            if(e1.life>0&&!e1.destroyed&&e1.canBeHitBy(this)&&!e1.cd.fastCheck.exists(123731968)){
                                var value35: Float = (e1.cx + e1.xr) * 24.0;
                                var value36: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var value37: Float = x + (cast(inf.props.range, Int) : Int) * 24;
                                var value38: Float = (x - value37) * (x - value37) + (y - y) * (y - y);
                                var value39: Float;
                                if (value38 == 0.0) {
                                    value39 = (value35 - x) * (value35 - x) + (value36 - y) * (value36 - y);
                                } else {
                                    var value40: Float = ((value35 - x) * (value37 - x) + (value36 - y) * (y - y)) / value38;
                                    var value41: Float = (value40 < 0.0 ? 0.0 : (value40 > 1.0 ? 1.0 : value40));
                                    var value42: Float = x + value41 * (value37 - x);
                                    var value43: Float = y + value41 * (y - y);
                                    value39 = (value35 - value42) * (value35 - value42) + (value36 - value43) * (value36 - value43);
                                }
                                flag42 = Math.sqrt(value39) <= e1.hei * 0.4;
                            } else {
                                flag42 = false;
                            }
                            if (flag42) {
                                propsDps = inf.props.dps;
                                var trR3_var2: libs.Rand = null;
                                var trR3_var3: Bool = false;
                                if (propsDps == null) {
                                    propsDps5 = 0.0;
                                } else {
                                    var trR3_typeof2: Type.ValueType = Type.typeof(propsDps);
                                    switch (trR3_typeof2) {
                                        case TInt, TFloat:
                                            propsDps5 = cast(propsDps, Float);
                                        case TBool:
                                            propsDps5 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                        case TClass(Array):
                                            var trR3_var15: Array<Float>;
                                            trR3_var15 = propsDps;
                                            if (trR3_var15.length == 1) {
                                                if (trR3_var3 || Cdb.NO_RANDOM) {
                                                    propsDps5 = trR3_var15[0];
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
                                                    propsDps5 = (Type.typeof(trR3_var15[0]) == Type.ValueType.TInt ? Std.int((trR3_var63 > 0.0 ? trR3_var63 + 0.5 : (trR3_var63 < 0.0 ? trR3_var63 - 0.5 : 0.0))) : trR3_var63);
                                                }
                                            } else {
                                                if (trR3_var3) {
                                                    propsDps5 = (trR3_var15[0] + trR3_var15[1]) * 0.5;
                                                } else {
                                                    if (trR3_var2 == null) {
                                                        var trR3_var94: Float = trR3_var15[0];
                                                        var trR3_var100: Float = trR3_var15[1];
                                                        propsDps5 = trR3_var94 + Math.random() * (trR3_var100 - trR3_var94);
                                                    } else {
                                                        var trR3_var110: Float = trR3_var15[0];
                                                        var trR3_var118: Float = (trR3_var2.seed * 16807.0) % 2147483647.0;
                                                        trR3_var2.seed = trR3_var118;
                                                        propsDps5 = trR3_var110 + ((Std.int(trR3_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR3_var15[1] - trR3_var110);
                                                    }
                                                }
                                            }
                                        case TClass(String):
                                            propsDps5 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                                        default:
                                            propsDps5 = 0.0;
                                    }
                                }
                                a = tool.atk.AttackUtils.createFromMob(this, propsDps5 * cast(inf.props.tick, Float), null);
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
            var i2: Null<Int>;
            if (this.eliteSkillId != null && this.eliteSkillId != "horizontalWall") {
                i2 = 0;
            } else {
                i2 = 1;
            }
            skillList.add(fn10, i2);
            if (!this.cd.fastCheck.exists(102760448) && skillList.drawList.length > 0) {
                var eliteNearby: Bool = false;
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    if (e != this && e.life > 0 && !e.destroyed && e.elite) {
                        var n134: Int;
                        if (this._level == null) {
                            n134 = -1;
                        } else {
                            if (this._level == null) {
                                frames = null;
                            } else {
                                frames = this._level.map;
                            }
                            var cx6: Int = this.cx;
                            cy6 = this.cy;
                            var cellToRoom: Int;
                            if (cx6 >= 0 && cx6 < frames.wid && cy6 >= 0 && cy6 < frames.hei) {
                                cellToRoom = frames.cellToRoom[cx6 + cy6 * frames.wid];
                            } else {
                                cellToRoom = -1;
                            }
                            n134 = cellToRoom;
                        }
                        var n67: Int;
                        if (e._level == null) {
                            n67 = -1;
                        } else {
                            var levelMap28: LevelMap;
                            if (e._level == null) {
                                levelMap28 = null;
                            } else {
                                levelMap28 = e._level.map;
                            }
                            eCx = e.cx;
                            var eCy: Int = e.cy;
                            if (eCx >= 0 && eCx < levelMap28.wid && eCy >= 0 && eCy < levelMap28.hei) {
                                cellToRoom2 = levelMap28.cellToRoom[eCx + eCy * levelMap28.wid];
                            } else {
                                cellToRoom2 = -1;
                            }
                            n67 = cellToRoom2;
                        }
                        if (n134 != n67) {
                            var value27: Float;
                            if (e == null) {
                                value27 = 99999.0;
                            } else {
                                if (e == null) {
                                    value13 = 99999.0;
                                } else {
                                    var halfCell = 0.020833333333333332;var value20: Float = this.cx + this.xr - (e.cx + e.xr);
                                    var value28: Float = this.cy + this.yr - halfCell * this.hei - (e.cy + e.yr - halfCell * e.hei);
                                    value13 = value20 * value20 + value28 * value28;
                                }
                                value27 = Math.sqrt(value13);
                            }
                            flag25 = value27 <= 12.0;
                        } else {
                            flag25 = true;
                        }
                    } else {
                        flag25 = false;
                    }
                    if (flag25) {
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
            var flag: Bool;
            if (this.elite && !this.cd._hasSetF(104857600, 99999.0 * this.cd.baseFps, false)) {
                var gameCd: Cooldown;
                gameCd = this._level.game.cd;
                var value: Float;
                value = 3.0 * this._level.game.cd.baseFps;
                var flag2: Bool;
                if (gameCd.fastCheck.exists(16777216)) {
                    flag2 = true;
                } else {
                    gameCd._setCd(16777216, value, false, null);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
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
                var roomAt: Room;
                if (this._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    roomAt = levelMap.getRoomAt(this.cx, this.cy);
                }
                if (roomAt != null) {
                    var roomAt2: Room;
                    if (this._level == null) {
                        roomAt2 = null;
                    } else {
                        var levelMap2: LevelMap;
                        if (this._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = this._level.map;
                        }
                        roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                    }
                    var hasMarkerAt: Bool;
                    hasMarkerAt = roomAt2.hasMarkerAt("ForcedMob", this.cx, this.cy);
                    if (hasMarkerAt) {
                        for (e in this._team.asMobs) {
                            var flag3: Bool;
                            if (e != this && e.elite) {
                                var n: Int;
                                if (e._level == null) {
                                    n = -1;
                                } else {
                                    var levelMap3: LevelMap;
                                    if (e._level == null) {
                                        levelMap3 = null;
                                    } else {
                                        levelMap3 = e._level.map;
                                    }
                                    var eCx: Int;
                                    eCx = e.cx;
                                    var eCy: Int;
                                    eCy = e.cy;
                                    var cellToRoom: Int;
                                    if (eCx >= 0 && eCx < levelMap3.wid && eCy >= 0 && eCy < levelMap3.hei) {
                                        cellToRoom = levelMap3.cellToRoom[eCx + eCy * levelMap3.wid];
                                    } else {
                                        cellToRoom = -1;
                                    }
                                    n = cellToRoom;
                                }
                                var n2: Int;
                                if (this._level == null) {
                                    n2 = -1;
                                } else {
                                    var levelMap4: LevelMap;
                                    if (this._level == null) {
                                        levelMap4 = null;
                                    } else {
                                        levelMap4 = this._level.map;
                                    }
                                    var cx2: Int;
                                    cx2 = this.cx;
                                    var cy2: Int;
                                    cy2 = this.cy;
                                    var cellToRoom2: Int;
                                    if (cx2 >= 0 && cx2 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei) {
                                        cellToRoom2 = levelMap4.cellToRoom[cx2 + cy2 * levelMap4.wid];
                                    } else {
                                        cellToRoom2 = -1;
                                    }
                                    n2 = cellToRoom2;
                                }
                                flag3 = n == n2;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var roomAt3: Room;
                                if (this._level == null) {
                                    roomAt3 = null;
                                } else {
                                    var levelMap5: LevelMap;
                                    if (this._level == null) {
                                        levelMap5 = null;
                                    } else {
                                        levelMap5 = this._level.map;
                                    }
                                    roomAt3 = levelMap5.getRoomAt(this.cx, this.cy);
                                }
                                if (roomAt3.hasMarkerAt("ForcedMob", e.cx, e.cy)) {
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
            var framesToSec: Float = (atk.chargeF > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
            if (this.lockAttackAngleDelay >= framesToSec) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var n: Int;
                n = 1713373184 | (atk.index & 2097151);
                var cdBaseFps: Float;
                cdBaseFps = this.cd.baseFps;
                var flag: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag = true;
                } else {
                    cd2._setF(n, cdBaseFps, false);
                    flag = false;
                }
                return !flag;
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
        var flag: Bool;
        if (this.hasImportantLoot()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = this._infos.genTags & (cast 1 : Int) << 2 == 0;
        } else {
            flag = false;
        }
        if (flag) {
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
        var n: Int = (isGold ? 25 : 6);
        var stacks: Int = (v < n ? v : n);
        var value: Float = v / stacks;
        var stack: Int = Const.getIdealMobTier(Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))));
        while (v > 0) {
            if (v >= stack) {
                var moneyGold: LootType = (isGold ? LootType.MoneyGold(stack) : LootType.MoneyGem(stack));
                this.addToLoot(moneyGold);
                v -= stack;
            } else {
                var moneyGold2: LootType = (isGold ? LootType.MoneyGold(v) : LootType.MoneyGem(v));
                this.addToLoot(moneyGold2);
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
            var flag: Bool;
            if (this._level.game != null && this._level.game.hero != null && this._level.game.hero.isExplorersInstinctActive() && this._team != this._level.game.hero._team) {
                var map: LevelMap;
                map = this._level.map;
                var n: Int;
                n = this.cx + this.cy * map.wid;
                var flag2: Bool;
                if (n >= map.fastSpots.length) {
                    flag2 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = map.fastSpots[n];
                    var spotK: Int = 24;
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
                }
                flag = !flag2;
            } else {
                flag = false;
            }
            if (flag) {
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
        var flag: Bool;
        if (this._level.game != null && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            flag = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            if (this._level.game.hero.affects[39].length > 0 && !this.isTrashMob()) {
                var genericCellBonus: LootType;
                genericCellBonus = LootType.GenericCellBonus;
                this.addToLoot(genericCellBonus);
            }
        }
        if (this.affects[40].length > 0 && !this.isTrashMob()) {
            var leechDrop: LootType = LootType.LeechDrop;
            this.addToLoot(leechDrop);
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
            var dirSourceToTarget: Int = this.lastAtkData.dirSourceToTarget();
            var value: Float = Math.random() * 0.2;
            this.bdx = dirSourceToTarget * (0.3 + value);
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
        var maxLife3: Float;
        if (this._infos.props.immortalityLifeMul == null) {
            this.initLife(this.maxLife, null);
        } else {
            if (this.revivals == 1) {
                var maxLife: Int = this.maxLife;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var value: Float = maxLife * cast(this._infos.props.immortalityLifeMul, Float);
                if (value > 0.0) {
                    var n: Int = Std.int(value + 0.5);
                    var n2: Int = (n < value ? n + 1 : n);
                    maxLife3 = n2;
                } else {
                    if (value < 0.0) {
                        var n3: Int = Std.int(value - 0.5);
                        var n4: Int = (n3 < value ? n3 + 1 : n3);
                        maxLife3 = n4;
                    } else {
                        maxLife3 = 0.0;
                    }
                }
            } else {
                maxLife3 = this.maxLife;
            }
            this.initLife(maxLife3, null);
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
        var pivot: SpritePivot;
        var lib3: SpriteLib;
        var groupName: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        var inf2Props: Rows.ItemRowProps;
        var inf2Props2: Rows.ItemRowProps;
        var item: tool.InventItem;
        var inf1Props: Rows.AffixRowProps;
        var inf1Props2: Rows.AffixRowProps;
        var inf11: Rows.AffixRow;
        var inf11Props: Rows.AffixRowProps;
        var inf11Props2: Rows.AffixRowProps;
        var passedDoT: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>;
        var fn: ((Dynamic, Dynamic) -> Int);
        var t: Float;
        var inf12: Rows.AffixRow;
        var inf12Props: Rows.AffixRowProps;
        var inf12Props2: Rows.AffixRowProps;
        var inf12Props3: Rows.AffixRowProps;
        var aInfProps: Rows.AffixRowProps;
        var inf14Props: Rows.AffixRowProps;
        var inf14Props2: Rows.AffixRowProps;
        var inf14Props3: Rows.AffixRowProps;
        var level2: Float;
        var value2: Float;
        if (!this.disableDeathSplatter && !this.disableSplatter) {
            if (this.lastAtkData != null && this.lastAtkData.hitResult == HitResult.Critical) {
                Splatter.directionalThin(this._level,(this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,this.lastAtkData.dirSourceToTarget()==1?0.0:3.14,100.0+Math.random()*50.0);
            }
            Splatter.explosion(this);
        }
        var i: Int;
        if (this._level.game.hero.inventory.hasItem("P_U28_PerkGoldSpeed")) {
            var hasAnySpeedBuff: Bool = this._level.game.hero.hasAnySpeedBuff();
            if (hasAnySpeedBuff) {
                var inf: Rows.ItemRow2 = Data.item.byId.get("P_U28_PerkGoldSpeed");
                var lootTypes: Array<LootType> = ([] : Array<LootType>);
                for (loot2 in this.loots) {
                    switch ((loot2 : LootType)) {
                        case MoneyGold(_):
                            hasAnySpeedBuff = true;
                        case MoneyGem(_):
                            hasAnySpeedBuff = true;
                        case GenericCell, GenericCellBonus, LeechDrop:
                            hasAnySpeedBuff = false;
                        case Blueprint(_):
                            hasAnySpeedBuff = false;
                        case InvItem(_):
                            hasAnySpeedBuff = false;
                        case Ammo(_, _):
                            hasAnySpeedBuff = false;
                        case HealDrop(_):
                            hasAnySpeedBuff = false;
                        case MoneyGoldCombo(_):
                            hasAnySpeedBuff = false;
                        case MoneyGemCombo(_):
                            hasAnySpeedBuff = false;
                        case Heart(_):
                            hasAnySpeedBuff = false;
                    }
                    if (hasAnySpeedBuff) {
                        lootTypes.push(loot2);
                    }
                }
                var goldInLoot: Array<LootType> = lootTypes;
                for (g2 in goldInLoot) {
                    for(index in 0...cast(inf.props.count,Int)-1){
                        var v: Int;
                        switch (g2) {
                            case MoneyGold(enumParam2533):
                                v = enumParam2533;
                                var moneyGoldCombo: LootType = LootType.MoneyGoldCombo(enumParam2533);
                                this.addToLoot(moneyGoldCombo);
                            case MoneyGem(enumParam2534):
                                v = enumParam2534;
                                var moneyGemCombo: LootType = LootType.MoneyGemCombo(enumParam2534);
                                this.addToLoot(moneyGemCombo);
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
            var level3: pr.Level = this._level;
            level3.set_mobsLeftCount(level3.get_mobsLeftCount() - 1);
        }
        if (this._level.game.infection != null && this.cd.fastCheck.exists(109051904)) {
            this._level.game.infection.cancelGracePeriodFrom(this);
        }
        if (this._team == this._level.teamMob && (pr.Level.inlineL41(this._level.entitiesByClass, 63942) : Array<en.pet.SpeedRunner>).length > 0) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 63942) : Array<en.pet.SpeedRunner>)) {
                e.onMobDeath();
            }
        }
        var flag: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag = gameHero2.life > 0 && !gameHero2.destroyed;
        } else {
            flag = false;
        }
        if (flag && this._level.game.hero.inventory.hasItem("P_DeathShield") && this.cd.fastCheck.exists(570425344)) {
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
        var flag2: Bool;
        if (!this.cd.fastCheck.exists(668991488) && !this.isTrashMob() && this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero3: en.Hero = this._level.game.hero;
            flag2 = gameHero3.life > 0 && !gameHero3.destroyed;
        } else {
            flag2 = false;
        }
        var flag3: Bool;
        if (flag2) {
            var gameHero4: en.Hero = this._level.game.hero;
            flag3 = gameHero4.life < gameHero4.maxLife;
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3 && this._level.game.hero.inventory.hasItem("P_HealOnKill") && !this._level.game.hero.inventory.hasItem("P_Health")) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag4=(this._infos.genTags & ((cast 1:Int)<<2))==0;
        } else {
            flag4 = false;
        }
        var flag5: Bool;
        if (flag4) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag5 = this._infos.group != 4;
        } else {
            flag5 = false;
        }
        var value3: Float;
        if (flag5) {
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
            var life: Dynamic = this._infos.life; var lifeAmount:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(life==null) lifeAmount=0.0; else switch(Type.typeof(life)){ case TInt,TFloat:lifeAmount=cast(life,Float); case TBool:lifeAmount=cast(life,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = life; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)lifeAmount=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; lifeAmount=result; } }else if(fixed)lifeAmount=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; lifeAmount=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; lifeAmount=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: lifeAmount=cast(Std.parseInt("0x"+(life==null?null:Std.string(life)).substr(1,999)),Int); default:lifeAmount=0.0; } default:lifeAmount=0.0; } }
            var adaptScaling: Float = pct * (lifeAmount / cast(inf.props.life, Int)) * (1.0 - this._level.game.hero.life / this._level.game.hero.maxLife);
            var value4: Float = this._level.game.hero.maxLife * adaptScaling;
            var heal: Int;
            if (value4 > 0.0) {
                var n2: Int = Std.int(value4 + 0.5);
                heal = (n2 < value4 ? n2 + 1 : n2);
            } else {
                if (value4 < 0.0) {
                    var n3: Int = Std.int(value4 - 0.5);
                    heal = (n3 < value4 ? n3 + 1 : n3);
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
        var flag6: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero6: en.Hero = this._level.game.hero;
            flag6 = gameHero6.life > 0 && !gameHero6.destroyed;
        } else {
            flag6 = false;
        }
        if (flag6 && this._level.game.hero.inventory.countItemKind("P_InvisibilityOnKill") > 0 && this.cd.fastCheck.exists(572522496)) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("P_InvisibilityOnKill");
            var propsDuration: Dynamic = inf.props.duration; var propsDuration2:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(propsDuration==null) propsDuration2=0.0; else switch(Type.typeof(propsDuration)){ case TInt,TFloat:propsDuration2=cast(propsDuration,Float); case TBool:propsDuration2=cast(propsDuration,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = propsDuration; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)propsDuration2=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; propsDuration2=result; } }else if(fixed)propsDuration2=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; propsDuration2=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; propsDuration2=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: propsDuration2=cast(Std.parseInt("0x"+(propsDuration==null?null:Std.string(propsDuration)).substr(1,999)),Int); default:propsDuration2=0.0; } default:propsDuration2=0.0; } }
            var durationScaled: Float = Const.scaleValueToTier(propsDuration2, this._level.game.hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
            durationScaled = Math.min(durationScaled,cast(inf.commonProps.scaledValueCap,Float));this._level.game.hero.cd._setF(218103808,durationScaled*0.25*this._level.game.hero.cd.baseFps,false);
            if (this._level.game.hero.affects[48].length <= 0) {
                var gameHero7: en.Hero = this._level.game.hero;
                var gameHero8: en.Hero = this._level.game.hero;
                this._level.fx.invisiblityStart((gameHero7.cx+gameHero7.xr)*24.0,(gameHero8.cy+gameHero8.yr)*24.0-gameHero8.hei*0.5,12175323);
            }
            this._level.game.hero.setAffectS(48, durationScaled);
        }
        var flag7: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero9: en.Hero = this._level.game.hero;
            flag7 = gameHero9.life > 0 && !gameHero9.destroyed;
        } else {
            flag7 = false;
        }
        if (flag7 && this.cd.fastCheck.exists(566231040)) {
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
        var flag8: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero12: en.Hero = this._level.game.hero;
            flag8 = gameHero12.life > 0 && !gameHero12.destroyed;
        } else {
            flag8 = false;
        }
        if (flag8 && this._level.game.hero.inventory.hasItem("ASP_Grenadier") && this.cd.fastCheck.exists(568328192)) {
            for(i in 0...this._level.game.hero.inventory.nbActives){var item=this._level.game.hero.inventory.getActiveOn(i);
                var flag9: Bool;
                if (item != null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var itemKind: tool.InventItemKind = item.kind;
                    var enumParam:String;                switch (itemKind) {
                        case Weapon(enumParam2535):
                            enumParam = enumParam2535;
                        case Active(enumParam2536):
                            enumParam = enumParam2536;
                        case Talisman(enumParam2537):
                            enumParam = enumParam2537;
                        case BagItem(enumParam2538):
                            enumParam = enumParam2538;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2539):
                            enumParam = enumParam2539;
                        case PreciousLoot(enumParam2540):
                            enumParam = enumParam2540;
                        case Meta(enumParam2541):
                            enumParam = enumParam2541;
                        case Perk(enumParam2542):
                            enumParam = enumParam2542;
                        case Skin(enumParam2543):
                            enumParam = enumParam2543;
                        case Head(enumParam2544):
                            enumParam = enumParam2544;
                        case Aspect(enumParam2545):
                            enumParam = enumParam2545;
                        case BossRushStatueUnlock(enumParam2546):
                            enumParam = enumParam2546;
                    }
                    flag9 = (cast dataItem.byId.get(enumParam) : Rows.ItemRow2).group == 1;
                } else {
                    flag9 = false;
                }
                if (flag9) {
                    this._level.game.hero.resetCooldownForItem(item);
                }
            }
        }
        var flag10: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero13: en.Hero = this._level.game.hero;
            flag10 = gameHero13.life > 0 && !gameHero13.destroyed;
        } else {
            flag10 = false;
        }
        var flag11: Bool;
        if (flag10 && this._level.game.hero.inventory.hasItem("P_DeathBomb") && this.lastAtkData != null) {
            var lastAtkData2: tool.atk.AttackData = this.lastAtkData;
            flag11 = !(lastAtkData2.hasTag(18) || lastAtkData2.source != null && lastAtkData2.carrier == null && !lastAtkData2.hasTag(14) && !lastAtkData2.hasTag(29));
        } else {
            flag11 = false;
        }
        if (flag11) {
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
                var n4: Int = 0;
                while(n4<membersCopy.length){var e:Entity=membersCopy[n4];n4++;var eCanBeHitBy=e.canBeHitBy(g);
                    var value6: Bool;
                    if (eCanBeHitBy) {
                        var value7: Float;
                        if (e == null) {
                            value7 = 99999.0;
                        } else {
                            var value8: Float;
                            if (e == null) {
                                value8 = 99999.0;
                            } else {
                                var grenade: en.Grenade;
                                grenade = g;
                                var cx2: Int;
                                cx2 = grenade.cx;
                                var cx3: Float;
                                cx3 = grenade.cx;
                                var grenade2: en.Grenade;
                                grenade2 = g;
                                var xr2: Float;
                                xr2 = grenade2.xr;
                                var value9: Float;
                                value9 = cx3 + grenade2.xr;
                                var eCx: Int;
                                eCx = e.cx;
                                var eCx2: Float;
                                eCx2 = e.cx;
                                var eXr: Float;
                                eXr = e.xr;
                                var value10: Float;
                                value10 = value9 - (eCx2 + e.xr);
                                var grenade3: en.Grenade;
                                grenade3 = g;
                                var cy2: Int;
                                cy2 = grenade3.cy;
                                var cy3: Float;
                                cy3 = grenade3.cy;
                                var grenade4: en.Grenade;
                                grenade4 = g;
                                var yr2: Float;
                                yr2 = grenade4.yr;
                                var value11: Float;
                                value11 = cy3 + grenade4.yr;
                                var grenade5: en.Grenade;
                                grenade5 = g;
                                var hei2: Float;
                                hei2 = grenade5.hei;
                                var value12: Float;
                                value12 = value11 - 0.020833333333333332 * grenade5.hei;
                                var eCy: Int;
                                eCy = e.cy;
                                var eCy2: Float;
                                eCy2 = e.cy;
                                var eYr: Float;
                                eYr = e.yr;
                                var value13: Float;
                                value13 = eCy2 + e.yr;
                                var eHei: Float;
                                eHei = e.hei;
                                var value14: Float;
                                value14 = value13 - 0.020833333333333332 * e.hei;
                                value8 = value10 * value10 + (value12 - value14) * (value12 - value14);
                            }
                            value7 = Math.sqrt(value8);
                        }
                        value6 = value7 <= cast(inf.props.range, Float);
                    } else {
                        value6 = false;
                    }
                    var tr0_var361_2: Bool;
                    if (value6) {
                        var tr0_rtFlag0:Bool = false; var tr0_rtLimit0:Null<Int> = null; var tr0_rtOwner0:Entity = g; var tr0_var13: Bool; if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) { var tr0_var9: level.LevelMap; if (g._level == null) { tr0_var9 = null; } else { tr0_var9 = g._level.map; } var tr0_eCx: Int = e.cx; var tr0_eCy: Int = e.cy; tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy); } else { tr0_var13 = false; }  if (tr0_var13) { tr0_var361_2 = g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>)); } else { var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0); var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0); var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0); var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0); if (tr0_rtLimit0 != null) { var tr0_var127: Int = tr0_var95; var tr0_var29: Int = tr0_var106; var tr0_var30: Int = tr0_var115; var tr0_var31: Int = tr0_var126; var tr0_var129: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var129 = null; } else { tr0_var129 = tr0_rtOwner0._level.map; } var tr0_var37: Bool; if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var16: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var16 = null; } else { tr0_var16 = tr0_rtOwner0._level.map; } if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) { if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) { if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) { var tr0_rtIndex = tr0_var106 - 1; tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0; } else { tr0_var37 = true; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = true; } var tr0_var40: Bool; if (!tr0_var37) { var tr0_var215: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var215 = null; } else { tr0_var215 = tr0_rtOwner0._level.map; } var tr0_var217: Int = cast(tr0_rtLimit0, Int); var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid; if (tr0_var220 >= tr0_var215.fastSpots.length) { tr0_var40 = false; } else { var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220]; if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; } } } else { tr0_var40 = true; } var tr0_var341: Bool; if (tr0_var40) { var tr0_var231: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var231 = null; } else { tr0_var231 = tr0_rtOwner0._level.map; } var tr0_var44: Bool; if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var35: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var35 = null; } else { tr0_var35 = tr0_rtOwner0._level.map; } if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) { if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) { if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) { var tr0_rtIndex = tr0_var126 - 1; tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0; } else { tr0_var44 = true; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = true; } var tr0_var45: Bool; if (!tr0_var44) { var tr0_var322: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var322 = null; } else { tr0_var322 = tr0_rtOwner0._level.map; } var tr0_var324: Int = cast(tr0_rtLimit0, Int); var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid; if (tr0_var327 >= tr0_var322.fastSpots.length) { tr0_var45 = false; } else { var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327]; if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; } } } else { tr0_var45 = true; } tr0_var341 = !tr0_var45; } else { tr0_var341 = true; } if (tr0_var341) { tr0_var361_2 = false; } else { var tr0_var344: Int = tr0_var126 - tr0_var106; var tr0_var345: Int = tr0_var115 - tr0_var95; var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344); var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345); var tr0_var350: Bool = tr0_var347 > tr0_var349; if (tr0_var350) { tr0_var127 = tr0_var106; tr0_var29 = tr0_var95; tr0_var30 = tr0_var126; tr0_var31 = tr0_var115; } if (tr0_var30 < tr0_var127) { var tr0_var351: Int = tr0_var127; tr0_var127 = tr0_var30; tr0_var30 = tr0_var351; var tr0_var352: Int = tr0_var29; tr0_var29 = tr0_var31; tr0_var31 = tr0_var352; } var tr0_var353: Int = tr0_var30 - tr0_var127; var tr0_var354: Int; var tr0_var354: Int = tr0_var31 - tr0_var29; var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354); var tr0_var356: Int = Math.floor(tr0_var356T); var tr0_var360: Int = Math.floor(tr0_var353 / 2.0); var tr0_var49: Int = tr0_var29; var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1); var tr0_var361: Bool = true; if (tr0_var350) { for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) { var tr0_var364: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var364 = null; } else { tr0_var364 = tr0_rtOwner0._level.map; } var tr0_var58: Bool; if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var397: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var397 = null; } else { tr0_var397 = tr0_rtOwner0._level.map; } if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) { if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) { if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) { var tr0_rtIndex = tr0_var362 - 1; tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0; } else { tr0_var58 = true; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = true; } var tr0_var60: Bool; if (!tr0_var58) { var tr0_var451: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var451 = null; } else { tr0_var451 = tr0_rtOwner0._level.map; } var tr0_var453: Int = cast(tr0_rtLimit0, Int); var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid; if (tr0_var456 >= tr0_var451.fastSpots.length) { tr0_var60 = false; } else { var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456]; if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; } } } else { tr0_var60 = true; } if (!tr0_var60) { tr0_var361 = false; break; } var tr0_var471: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var471; if (tr0_var471 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } else { for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) { var tr0_var480: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var480 = null; } else { tr0_var480 = tr0_rtOwner0._level.map; } var tr0_var571: Bool; if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var516: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var516 = null; } else { tr0_var516 = tr0_rtOwner0._level.map; } if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) { if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) { if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) { var tr0_rtIndex = tr0_var49 - 1; tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0; } else { tr0_var571 = true; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = true; } var tr0_var581: Bool; if (!tr0_var571) { var tr0_var573: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var573 = null; } else { tr0_var573 = tr0_rtOwner0._level.map; } var tr0_var575: Int = cast(tr0_rtLimit0, Int); var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid; if (tr0_var578 >= tr0_var573.fastSpots.length) { tr0_var581 = false; } else { var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578]; if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; } } } else { tr0_var581 = true; } if (!tr0_var581) { tr0_var361 = false; break; } var tr0_var594: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var594; if (tr0_var594 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } tr0_var361_2 = tr0_var361; } } else { var tr0_var598: Int = tr0_var95; var tr0_var599: Int = tr0_var106; var tr0_var600: Int = tr0_var115; var tr0_var601: Int = tr0_var126; var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty); if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) { tr0_var361_2 = false; } else { var tr0_var605: Int = tr0_var126 - tr0_var106; var tr0_var606: Int = tr0_var115 - tr0_var95; var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605); var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606); var tr0_var611: Bool = tr0_var608 > tr0_var610; if (tr0_var611) { tr0_var598 = tr0_var106; tr0_var599 = tr0_var95; tr0_var600 = tr0_var126; tr0_var601 = tr0_var115; } if (tr0_var600 < tr0_var598) { var tr0_var612: Int = tr0_var598; tr0_var598 = tr0_var600; tr0_var600 = tr0_var612; var tr0_var613: Int = tr0_var599; tr0_var599 = tr0_var601; tr0_var601 = tr0_var613; } var tr0_var614: Int = tr0_var600 - tr0_var598; var tr0_var615: Int; var tr0_var615: Int = tr0_var601 - tr0_var599; var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615); var tr0_var619: Int = Math.floor(tr0_var619T); var tr0_var623: Int = Math.floor(tr0_var614 / 2.0); var tr0_var624: Int = tr0_var599; var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1); var tr0_var626: Bool = true; if (tr0_var611) { for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var624, tr0_var630)) { tr0_var626 = false; break; } var tr0_var633: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var633; if (tr0_var633 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } else { for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var640, tr0_var624)) { tr0_var626 = false; break; } var tr0_var643: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var643; if (tr0_var643 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } tr0_var361_2 = tr0_var626; } } }
                    } else {
                        tr0_var361_2 = false;
                    }
                    if (tr0_var361_2) {
                        e.bump((e==null?g.dir:((g.cx+g.xr)*24.0>(e.cx+e.xr)*24.0?-1:1))*0.2,-0.1,null);tool.atk.AttackUtils.createFromHeroAndHit(g,inf.props.power,tierForGrenade,e);
                    }
                }
                var propsRange: Float = cast(inf.props.range, Float);
                var propsPower: Dynamic = inf.props.power;
                var propsPower2:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(propsPower==null) propsPower2=0.0; else switch(Type.typeof(propsPower)){ case TInt,TFloat:propsPower2=cast(propsPower,Float); case TBool:propsPower2=cast(propsPower,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = propsPower; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)propsPower2=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; propsPower2=result; } }else if(fixed)propsPower2=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; propsPower2=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; propsPower2=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: propsPower2=cast(Std.parseInt("0x"+(propsPower==null?null:Std.string(propsPower)).substr(1,999)),Int); default:propsPower2=0.0; } default:propsPower2=0.0; } }
                if (!(0.0 >= propsPower2) && g._level != null) {
                    var n5: Null<Int> = 5;
                    var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = g._level.map.infos.flagsProps;
                    var flag13: Bool;
                    if (null != null) {
                        flag13 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            flag13 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                        } else {
                            if (n5 != null) {
                                flag13 = infosFlagsProps.gameplayFlags & 1 << cast(n5, Int) != 0;
                            } else {
                                if (null != null) {
                                    flag13 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                                } else {
                                    flag13 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                                }
                            }
                        }
                    }
                    if (flag13) {
                        for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                            var value15: Float;
                            if (listCurrentQuadElement == null) {
                                value15 = 99999.0;
                            } else {
                                var value16: Float;
                                if (listCurrentQuadElement == null) {
                                    value16 = 99999.0;
                                } else {
                                    var grenade6: en.Grenade;
                                    grenade6 = g;
                                    var cx8: Int;
                                    cx8 = grenade6.cx;
                                    var cx9: Float;
                                    cx9 = grenade6.cx;
                                    var grenade7: en.Grenade;
                                    grenade7 = g;
                                    var xr5: Float;
                                    xr5 = grenade7.xr;
                                    var value17: Float;
                                    value17 = cx9 + grenade7.xr;
                                    var cx10: Int;
                                    cx10 = listCurrentQuadElement.cx;
                                    var cx11: Float;
                                    cx11 = listCurrentQuadElement.cx;
                                    var xr6: Float;
                                    xr6 = listCurrentQuadElement.xr;
                                    var value18: Float;
                                    value18 = value17 - (cx11 + listCurrentQuadElement.xr);
                                    var grenade8: en.Grenade;
                                    grenade8 = g;
                                    var cy6: Int;
                                    cy6 = grenade8.cy;
                                    var cy7: Float;
                                    cy7 = grenade8.cy;
                                    var grenade9: en.Grenade;
                                    grenade9 = g;
                                    var yr4: Float;
                                    yr4 = grenade9.yr;
                                    var value19: Float;
                                    value19 = cy7 + grenade9.yr;
                                    var grenade10: en.Grenade;
                                    grenade10 = g;
                                    var hei3: Float;
                                    hei3 = grenade10.hei;
                                    var value20: Float;
                                    value20 = value19 - 0.020833333333333332 * grenade10.hei;
                                    var cy8: Int;
                                    cy8 = listCurrentQuadElement.cy;
                                    var cy9: Float;
                                    cy9 = listCurrentQuadElement.cy;
                                    var yr5: Float;
                                    yr5 = listCurrentQuadElement.yr;
                                    var value21: Float;
                                    value21 = cy9 + listCurrentQuadElement.yr;
                                    var hei4: Float;
                                    hei4 = listCurrentQuadElement.hei;
                                    var value22: Float;
                                    value22 = value21 - 0.020833333333333332 * listCurrentQuadElement.hei;
                                    value16 = value18 * value18 + (value20 - value22) * (value20 - value22);
                                }
                                value15 = Math.sqrt(value16);
                            }
                            if (value15 < propsRange) {
                                var grenade11: en.Grenade;
                                grenade11 = g;
                                var intensityFromDist: Float;
                                intensityFromDist = grenade11.getIntensityFromDist(listCurrentQuadElement, propsRange);
                                var value23: Float;
                                value23 = propsPower2 * intensityFromDist;
                                if (propsPower2 * intensityFromDist <= 0.0) {
                                    continue;
                                }
                                var is2: Bool;
                                is2 = true;
                                var grenade12: en.Grenade;
                                grenade12 = g;
                                if (grenade12.parent != null) {
                                    var grenade13: en.Grenade;
                                    grenade13 = g;
                                    var parent: Entity;
                                    parent = grenade13.parent;
                                    is2 = Std.is(grenade13.parent, en.Hero);
                                }
                                if (is2) {
                                    tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value23, null, listCurrentQuadElement);
                                } else {
                                    tool.atk.AttackUtils.createFromMobAndHit(g.parent, value23, null, listCurrentQuadElement);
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
                var value24:Float; if(e32==null) value24=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } value24=Math.sqrt(sq); }
                if (value24<=cast(inf2.props.distance,Float)){
                    e32.setAffectS(106,cast(inf2.props.duration,Float),super.getHighestAffectValue(106),null);
                }
            }
        }
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var gen:Null<Int>=null;var loot:Null<Int>=null;var n6:Null<Int>=3;var meta:Null<Int>=null;var visual:Null<Int>=null;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag14: Bool;
        if (gen != null) {
            flag14 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
        } else {
            if (loot != null) {
                flag14 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
            } else {
                if (n6 != null) {
                    flag14 = infosFlagsProps.gameplayFlags & 1 << cast(n6, Int) != 0;
                } else {
                    if (meta != null) {
                        flag14 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                    } else {
                        if(visual!=null)flag14=infosFlagsProps.visualFlags & 1 << cast(visual,Int)!=0;else flag14=true;
                    }
                }
            }
        }
        if ((flag14 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) && this.elite) {
            var level4: pr.Level = this._level;
            var cx4: Int = this.cx;
            var levelMap2: LevelMap;
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            var groundY: Int = levelMap2.getGroundY(this.cx, this.cy);
            var value25: Null<Float> = 8.0 + Math.random();
            var flag15: Null<Bool> = true;
            if (flag15 == null) {
                flag15 = false;
            }
            (new en.inter.DarknessRemover(level4, cx4, groundY, value25, flag15)).init();
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flag12: Bool;
        if((this._infos.genTags & ((cast 1:Int)<<2))!=0){
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag12=(this._infos.genTags & ((cast 1:Int)<<6))==0;
        } else {
            flag12 = false;
        }
        if (flag12 && this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
            new tool.vote.Praise(GetText.inlineL113(Lang.t, "Le boss a été vaincu !", null));
        }
        var grenade: Bool;
        if (this.affects[30].length <= 0) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            grenade = this._infos.props.immortalityDuration != null;
        } else {
            grenade = false;
        }
        if (grenade && this.lastAtkData != null) {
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
                var room2: Int;
                if (this._level == null) {
                    room2 = -1;
                } else {
                    var levelMap3: LevelMap;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    var cx5: Int = this.cx;
                    var cy3: Int = this.cy;
                    var room=((cx5 >= 0 && cx5 < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei) ?
                    levelMap3.cellToRoom[cx5 + cy3 * levelMap3.wid] : -1);room2=room;
                }
                var room3: Int;
                if (e1._level == null) {
                    room3 = -1;
                } else {
                    var levelMap4: LevelMap;
                    if (e1._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = e1._level.map;
                    }
                    var e1Cx: Int = e1.cx;
                    var e1Cy: Int = e1.cy;
                    var room=((e1Cx >= 0 && e1Cx < levelMap4.wid && e1Cy >= 0 && e1Cy < levelMap4.hei) ?
                    levelMap4.cellToRoom[e1Cx + e1Cy * levelMap4.wid] : -1);room3=room;
                }
                if (room2 == room3 && e1.markerCustomId == "elite") {
                    e1.openFast(e1==null?this.dir:((this.cx+this.xr)*24.0>(e1.cx+e1.xr)*24.0?-1:1),null);
                }
            }
        }
        this.notifyHeroOfDeath();
        var flag16: Bool;
        if (this._team == this._level.teamMob && !this.isTrashMob() && this._level.game.hasGameplayMod(GameplayMod.BloodThirst) && this._level.game.hero != null) {
            var gameHero14: en.Hero = this._level.game.hero;
            flag16 = gameHero14.life > 0 && !gameHero14.destroyed;
        } else {
            flag16 = false;
        }
        if (flag16) {
            var value26: Float = this._level.game.hero.maxLife * this.modBloodthirstHealPercentage;
            var hp: Int = Std.int((value26 > 0.0 ? value26 + 0.5 : (value26 < 0.0 ? value26 - 0.5 : 0.0)));
            new pow.Heal(this._level.game.hero, hp, null, null);
            var gameHero15: en.Hero = this._level.game.hero;
            gameHero15.cd._setF(673185792,this.modBloodthirstHealSuspend*gameHero15.cd.baseFps,true);
        }
        var flag18: Bool;
        if (this.lastAtkData != null) {
            var lastAtkData3: tool.atk.AttackData = this.lastAtkData;
            flag18 = lastAtkData3.source != null && Std.is(lastAtkData3.source, en.Hero);
        } else {
            flag18 = false;
        }
        if (flag18) {
            (cast this.lastAtkData.source : en.Hero).reduceDarkness(this.darknessReductionOnKill);
        }
        if (this._team != this._level.teamHero) {
            var flag19: Bool;
            if (super.hasReceivedAffix("RunSpeedOnKill") && this._level.game.hero != null) {
                var gameHero16: en.Hero = this._level.game.hero;
                flag19 = gameHero16.life > 0 && !gameHero16.destroyed;
            } else {
                flag19 = false;
            }
            if (flag19) {
                var inf1: Rows.AffixRow = Data.affix.byId.get("RunSpeedOnKill");
                this._level.game.hero.setAffectS(70, cast(inf1.props.duration, Float));
            }
            if (super.hasReceivedAffix("HeavyDeathThaw")) {
                var inf1: Rows.AffixRow = Data.affix.byId.get("HeavyDeathThaw");
                for (e32 in this._team.members) {
                    var flag17: Bool;
                    if (e32.life > 0 && !e32.destroyed && Std.is(e32, en.Mob)) {
                        var value27:Float; if(e32==null) value27=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } value27=Math.sqrt(sq); }
                        flag17 = value27 <= cast(inf1.props.radius, Float);
                    } else {
                        flag17 = false;
                    }
                    if (flag17) {
                        e32.setAffectS(133, cast(inf1.props.duration, Float), cast 1, null);
                    }
                }
            }
            var flag20: Bool;
            if (super.hasReceivedAffix("DeathFire") && this._level.game.hero != null) {
                var gameHero17: en.Hero = this._level.game.hero;
                flag20 = gameHero17.life > 0 && !gameHero17.destroyed;
            } else {
                flag20 = false;
            }
            if (flag20) {
                var inf1: Rows.AffixRow = Data.affix.byId.get("DeathFire");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf1.props.radius, Float)), function(n7: Int, __lam1: Int): Void {
                    if (this.sightCheckCase(n7, __lam1, (null:Null<Int>))) {
                        var level2: pr.Level = this._level;
                        var value6: Float = 0.7 + Math.random() * 0.5;
                        var gameHero: en.Hero = this._level.game.hero;
                        var brutalityTier: Int = gameHero.brutalityTier;
                        var survivalTier2: Int = gameHero.survivalTier;
                        var tacticTier2: Int = gameHero.tacticTier;
                        var survivalTier: Int = (tacticTier2 < survivalTier2 ? survivalTier2 : tacticTier2);
                        level2.addAreaAffectS(n7,__lam1,value6*cast(inf1.props.aoeDuration,Float),88,cast(inf1.props.duration,Float),Const.scaleHeroValueToTier(inf1.props.dps,survivalTier<brutalityTier?brutalityTier:survivalTier),null);
                    }
                });
            }
            if (super.hasReceivedAffix("DeathFreeze")) {
                var inf11: Rows.AffixRow = Data.affix.byId.get("DeathFreeze");
                this._level.fx.frostNova((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,cast(inf11.props.radius,Float)*24.0,null);
                for (e32 in this._level.teamMob.members) {
                    var flag21: Bool;
                    if (e32.life > 0 && !e32.destroyed) {
                        var value28:Float; if(e32==null) value28=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } value28=Math.sqrt(sq); }
                        flag21 = value28 <= cast(inf11.props.radius,Float);
                    } else {
                        flag21 = false;
                    }
                    if (flag21 && e32.canBeHitBy(this)) {
                        e32.setAffectS(23, cast(inf11.props.duration, Float));
                    }
                }
            }
            if (this.affects[90].length > 0) {
                var maxDotValue: Float = 0.0;
                var passedDoT=this.affects[90];
                passedDoT.sort(function(p1: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }, p2: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }): Int {
                    var value5: Float = p2.t * p2.val - p1.t * p1.val;
                    return Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                });
                for (e32 in this._level.teamMob.members) {
                    var flag22: Bool;
                    if (e32.life > 0 && !e32.destroyed) {
                        var value29:Float; if(e32==null) value29=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } value29=Math.sqrt(sq); }
                        flag22 = value29 <= this.poisonPropagationRange;
                    } else {
                        flag22 = false;
                    }
                    if (flag22 && e32.canBeHitBy(this)) {
                        for (p in passedDoT) {
                            var countAffect: Int = e32.countAffect(90);
                            if (countAffect >= this.poisonCountLimit) {
                                break;
                            }
                            var poisonDamageRatio:Float=p.val*this.poisonDamageRatio;maxDotValue=maxDotValue<poisonDamageRatio?poisonDamageRatio:maxDotValue;var minTime=this.poisonMinDuration;var len=p.t/60.0;var t:Float=len<minTime?minTime:len;e32.setAffectS(90,t,poisonDamageRatio,null);
                        }
                    }
                }
                if (maxDotValue > 0.0) {
                    var poisonPower=maxDotValue;                Bresenham.iterateDisc(this.cx, this.cy, this.poisonPropagationRange, function(n7: Int, __lam1: Int): Void {
                        if (this.sightCheckCase(n7, __lam1, (null:Null<Int>))) {
                            this._level.addAreaAffectS(n7, __lam1, this.poisonAOEDuration, 90, this.poisonAOEDotDuration, poisonPower, null);
                        }
                    });
                }
            }
            var flag23: Bool;
            if (super.hasReceivedAffix("GlobalShieldOnKill")) {
                flag23=!this._level.game.hero.cd._hasSetF(675282944,0.5*this._level.game.hero.cd.baseFps,false);
            } else {
                flag23 = false;
            }
            if (flag23) {
                this._level.game.hero.setAffectS(28, cast((cast Data.affix.byId.get("GlobalShieldOnKill") : Rows.AffixRow).props.duration, Float));
            }
            if (super.hasReceivedAffix("DeathRoot")) {
                var inf12: Rows.AffixRow = Data.affix.byId.get("DeathRoot");
                this._level.fx.rootNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf12.props.radius, Float) * 24.0, 5290069);
                for (e32 in this._level.teamMob.members) {
                    var value13:Bool;                if (e32.life > 0 && !e32.destroyed && Std.is(e32, en.Mob)) {
                        var value30:Float; if(e32==null) value30=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } value30=Math.sqrt(sq); }
                        value13 = value30 <= cast(inf12.props.radius, Float);
                    } else {
                        value13 = false;
                    }
                    if (value13 && e32.canBeHitBy(this)) {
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
        var value31: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        var flag24: Bool;
        if((value31<0.0?-value31:value31)<=((viewport2.wid>>1)+20:Float)){
            var value32: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            flag24 = (value32 < 0.0 ? -value32 : value32) <= ((viewport2.hei >> 1) + 20 : Float);
        } else {
            flag24 = false;
        }
        var flag25: Bool;
        if (!flag24) {
            var viewport3: Viewport = this._level.viewport;
            flag25 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 >= viewport3.realY + viewport3.hei * 0.5;
        } else {
            flag25 = false;
        }
        if (flag25) {
            this._level.fx.outOfScreenDeath(this, 14688084);
        }
        this.onBodyPartCreated(this.createBodyPart());
        if (super.hasReceivedAffix("DeathWorm") && Math.random() < cast((cast Data.affix.byId.get("DeathWorm") : Rows.AffixRow).props.prct, Float)) {
            var mInf: Rows.MobRow = Data.mob.byId.get("S_HeroWorm");
            var aInf: Rows.AffixRow = Data.affix.byId.get("DeathWorm");
            this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
            var propsPower: Dynamic = aInf.props.power; var propsPower3:Float; { var rng:libs.Rand = null; var fixed:Bool = false; if(propsPower==null) propsPower3=0.0; else switch(Type.typeof(propsPower)){ case TInt,TFloat:propsPower3=cast(propsPower,Float); case TBool:propsPower3=cast(propsPower,Bool)==true ? 1.0 : 0.0; case TClass(cl): switch(cl){ case Array: var a:Array<Float> = propsPower; if(a.length==1){ if(fixed || Cdb.NO_RANDOM)propsPower3=a[0];else { var base=a[0]; var mult:Float; if(rng==null) mult=0.9+Math.random()*0.20000000000000007; else { var u=(rng.seed * 16807.0) % 2147483647.0; rng.seed=u; mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007; } var value = base*mult; var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value; propsPower3=result; } }else if(fixed)propsPower3=(a[0]+a[1])*0.5;else if(rng==null){ var lo=a[0];var hi=a[1]; propsPower3=lo + Math.random()*(hi-lo); }else{ var lo=a[0]; var seed=(rng.seed*16807.0)%2147483647.0; rng.seed=seed; propsPower3=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo); } case String: propsPower3=cast(Std.parseInt("0x"+(propsPower==null?null:Std.string(propsPower)).substr(1,999)),Int); default:propsPower3=0.0; } default:propsPower3=0.0; } }
            var n: Int = Std.int((propsPower3 > 0.0 ? propsPower3 + 0.5 : (propsPower3 < 0.0 ? propsPower3 - 0.5 : 0.0)));
            for(index in 0...n){var tier:Float=(this.brutalityTier+this.survivalTier+this.tacticTier)/3.0;var createSideKick=en.Mob.createSideKick(this._level.game.hero,mInf.id,this.cx,this.cy,Std.int(tier));
                var e2: en.mob.S_HeroWorm = (cast createSideKick : en.mob.S_HeroWorm);
                e2.bump(this.lastAtkData==null?0.0:this.lastAtkData.dirSourceToTarget()*0.1,-0.3,null);
                e2.setDurationS(cast(aInf.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
            }
        }
        var flag26: Bool;
        if (this.affects[89].length > 0 && super.hasReceivedAffix("BleedPropagation") && this._level.game.hero != null) {
            var gameHero18: en.Hero = this._level.game.hero;
            flag26 = gameHero18.life > 0 && !gameHero18.destroyed;
        } else {
            flag26 = false;
        }
        if (flag26) {
            var inf14: Rows.AffixRow = Data.affix.byId.get("BleedPropagation");
            this._level.fx.bloodNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf14.props.radius, Float) * 24.0);
            Splatter.explosion(this);
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventOn((cast loader.loadCache("sfx/env/hit_blood_stack.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            FlashLight.create(this._level,(this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,11141120,60.0,2.5,1.5,null);
            for (e32 in this._team.members) {
                var value13:Bool;            if (e32.life > 0 && !e32.destroyed && Std.is(e32, en.Mob)) {
                    var value33:Float; if(e32==null) value33=99999.0; else{ var sq:Float; if(e32==null) sq=99999.0; else{ var factor:Float=0.020833333333333332; var dx:Float=this.cx+this.xr-(e32.cx+e32.xr); var dy:Float=this.cy+this.yr-factor*this.hei-(e32.cy+e32.yr-factor*e32.hei); sq=dx*dx+dy*dy; } value33=Math.sqrt(sq); }
                    value13 = value33 <= cast(inf14.props.radius, Float);
                } else {
                    value13 = false;
                }
                if (value13) {
                    this._level.fx.bleeding((e32.cx+e32.xr)*24.0,(e32.cy+e32.yr)*24.0-e32.hei*0.5,e32.dir);
                    var gameHero19: en.Hero = this._level.game.hero;
                    var brutalityTier: Int = gameHero19.brutalityTier;
                    var survivalTier3: Int = gameHero19.survivalTier;
                    var tacticTier3: Int = gameHero19.tacticTier;
                    var survivalTier4: Int;
                    if (tacticTier3 < survivalTier3) {
                        survivalTier4 = survivalTier3;
                    } else {
                        survivalTier4 = tacticTier3;
                    }
                    e32.setAffectS(89,cast(inf14.props.duration,Float),Const.scaleHeroValueToTier(inf14.props.dps,survivalTier4<brutalityTier?brutalityTier:survivalTier4),null);
                }
            }
        }
        var value13:Bool;    if (!this.isTrashMob()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            value13=(this._infos.genTags & ((cast 1:Int)<<12))==0;
        } else {
            value13 = false;
        }
        if (value13) {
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
                var enumParam:String;            switch (itemKind2) {
                    case Weapon(enumParam2547):
                        enumParam = enumParam2547;
                    case Active(enumParam2548):
                        enumParam = enumParam2548;
                    case Talisman(enumParam2549):
                        enumParam = enumParam2549;
                    case BagItem(enumParam2550):
                        enumParam = enumParam2550;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2551):
                        enumParam = enumParam2551;
                    case PreciousLoot(enumParam2552):
                        enumParam = enumParam2552;
                    case Meta(enumParam2553):
                        enumParam = enumParam2553;
                    case Perk(enumParam2554):
                        enumParam = enumParam2554;
                    case Skin(enumParam2555):
                        enumParam = enumParam2555;
                    case Head(enumParam2556):
                        enumParam = enumParam2556;
                    case Aspect(enumParam2557):
                        enumParam = enumParam2557;
                    case BossRushStatueUnlock(enumParam2558):
                        enumParam = enumParam2558;
                }
                if (enumParam == "Pokecharge") {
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
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var grenade: Bool;
                    if(e1.life>0 && !e1.destroyed && e1.canBeHitBy(this)){
                        var tr0_rtFlag0:Bool = false; var tr0_rtLimit0:Null<Int> = null; var tr0_rtOwner0:Entity = g1; var tr0_var13: Bool; if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) { var tr0_var9: level.LevelMap; if (g1._level == null) { tr0_var9 = null; } else { tr0_var9 = g1._level.map; } var tr0_eCx: Int = e1.cx; var tr0_eCy: Int = e1.cy; tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy); } else { tr0_var13 = false; }  if (tr0_var13) { grenade = g1.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || g1.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>)); } else { var tr0_var95: Int = Std.int((g1.cx + g1.xr) * 24.0 / 24.0); var tr0_var106: Int = Std.int(((g1.cy + g1.yr) * 24.0 - g1.hei * 0.5) / 24.0); var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0); var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0); if (tr0_rtLimit0 != null) { var tr0_var127: Int = tr0_var95; var tr0_var29: Int = tr0_var106; var tr0_var30: Int = tr0_var115; var tr0_var31: Int = tr0_var126; var tr0_var129: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var129 = null; } else { tr0_var129 = tr0_rtOwner0._level.map; } var tr0_var37: Bool; if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var16: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var16 = null; } else { tr0_var16 = tr0_rtOwner0._level.map; } if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) { if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) { if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) { var tr0_rtIndex = tr0_var106 - 1; tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0; } else { tr0_var37 = true; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = false; } } else { tr0_var37 = true; } var tr0_var40: Bool; if (!tr0_var37) { var tr0_var215: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var215 = null; } else { tr0_var215 = tr0_rtOwner0._level.map; } var tr0_var217: Int = cast(tr0_rtLimit0, Int); var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid; if (tr0_var220 >= tr0_var215.fastSpots.length) { tr0_var40 = false; } else { var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220]; if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; } } } else { tr0_var40 = true; } var tr0_var341: Bool; if (tr0_var40) { var tr0_var231: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var231 = null; } else { tr0_var231 = tr0_rtOwner0._level.map; } var tr0_var44: Bool; if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var35: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var35 = null; } else { tr0_var35 = tr0_rtOwner0._level.map; } if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) { if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) { if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) { var tr0_rtIndex = tr0_var126 - 1; tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0; } else { tr0_var44 = true; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = false; } } else { tr0_var44 = true; } var tr0_var45: Bool; if (!tr0_var44) { var tr0_var322: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var322 = null; } else { tr0_var322 = tr0_rtOwner0._level.map; } var tr0_var324: Int = cast(tr0_rtLimit0, Int); var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid; if (tr0_var327 >= tr0_var322.fastSpots.length) { tr0_var45 = false; } else { var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327]; if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; } } } else { tr0_var45 = true; } tr0_var341 = !tr0_var45; } else { tr0_var341 = true; } if (tr0_var341) { grenade = false; } else { var tr0_var344: Int = tr0_var126 - tr0_var106; var tr0_var345: Int = tr0_var115 - tr0_var95; var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344); var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345); var tr0_var350: Bool = tr0_var347 > tr0_var349; if (tr0_var350) { tr0_var127 = tr0_var106; tr0_var29 = tr0_var95; tr0_var30 = tr0_var126; tr0_var31 = tr0_var115; } if (tr0_var30 < tr0_var127) { var tr0_var351: Int = tr0_var127; tr0_var127 = tr0_var30; tr0_var30 = tr0_var351; var tr0_var352: Int = tr0_var29; tr0_var29 = tr0_var31; tr0_var31 = tr0_var352; } var tr0_var353: Int = tr0_var30 - tr0_var127; var tr0_var354: Int; var tr0_var354: Int = tr0_var31 - tr0_var29; var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354); var tr0_var356: Int = Math.floor(tr0_var356T); var tr0_var360: Int = Math.floor(tr0_var353 / 2.0); var tr0_var49: Int = tr0_var29; var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1); var tr0_var361: Bool = true; if (tr0_var350) { for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) { var tr0_var364: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var364 = null; } else { tr0_var364 = tr0_rtOwner0._level.map; } var tr0_var58: Bool; if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var397: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var397 = null; } else { tr0_var397 = tr0_rtOwner0._level.map; } if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) { if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) { if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) { var tr0_rtIndex = tr0_var362 - 1; tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0; } else { tr0_var58 = true; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = false; } } else { tr0_var58 = true; } var tr0_var60: Bool; if (!tr0_var58) { var tr0_var451: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var451 = null; } else { tr0_var451 = tr0_rtOwner0._level.map; } var tr0_var453: Int = cast(tr0_rtLimit0, Int); var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid; if (tr0_var456 >= tr0_var451.fastSpots.length) { tr0_var60 = false; } else { var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456]; if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; } } } else { tr0_var60 = true; } if (!tr0_var60) { tr0_var361 = false; break; } var tr0_var471: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var471; if (tr0_var471 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } else { for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) { var tr0_var480: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var480 = null; } else { tr0_var480 = tr0_rtOwner0._level.map; } var tr0_var571: Bool; if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) { if (tr0_rtFlag0) { var tr0_var516: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var516 = null; } else { tr0_var516 = tr0_rtOwner0._level.map; } if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) { if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) { if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) { var tr0_rtIndex = tr0_var49 - 1; tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0; } else { tr0_var571 = true; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = false; } } else { tr0_var571 = true; } var tr0_var581: Bool; if (!tr0_var571) { var tr0_var573: level.LevelMap; if (tr0_rtOwner0._level == null) { tr0_var573 = null; } else { tr0_var573 = tr0_rtOwner0._level.map; } var tr0_var575: Int = cast(tr0_rtLimit0, Int); var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid; if (tr0_var578 >= tr0_var573.fastSpots.length) { tr0_var581 = false; } else { var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578]; if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; } } } else { tr0_var581 = true; } if (!tr0_var581) { tr0_var361 = false; break; } var tr0_var594: Int = tr0_var360 - tr0_var356; tr0_var360 = tr0_var594; if (tr0_var594 < 0) { tr0_var49 += tr0_var50; tr0_var360 += tr0_var353; } } } grenade = tr0_var361; } } else { var tr0_var598: Int = tr0_var95; var tr0_var599: Int = tr0_var106; var tr0_var600: Int = tr0_var115; var tr0_var601: Int = tr0_var126; var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g1.isPositionEmptyWithoutOneWay : g1.isPositionEmpty); if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) { grenade = false; } else { var tr0_var605: Int = tr0_var126 - tr0_var106; var tr0_var606: Int = tr0_var115 - tr0_var95; var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605); var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606); var tr0_var611: Bool = tr0_var608 > tr0_var610; if (tr0_var611) { tr0_var598 = tr0_var106; tr0_var599 = tr0_var95; tr0_var600 = tr0_var126; tr0_var601 = tr0_var115; } if (tr0_var600 < tr0_var598) { var tr0_var612: Int = tr0_var598; tr0_var598 = tr0_var600; tr0_var600 = tr0_var612; var tr0_var613: Int = tr0_var599; tr0_var599 = tr0_var601; tr0_var601 = tr0_var613; } var tr0_var614: Int = tr0_var600 - tr0_var598; var tr0_var615: Int; var tr0_var615: Int = tr0_var601 - tr0_var599; var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615); var tr0_var619: Int = Math.floor(tr0_var619T); var tr0_var623: Int = Math.floor(tr0_var614 / 2.0); var tr0_var624: Int = tr0_var599; var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1); var tr0_var626: Bool = true; if (tr0_var611) { for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var624, tr0_var630)) { tr0_var626 = false; break; } var tr0_var633: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var633; if (tr0_var633 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } else { for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) { if (!tr0_var61(tr0_var640, tr0_var624)) { tr0_var626 = false; break; } var tr0_var643: Int = tr0_var623 - tr0_var619; tr0_var623 = tr0_var643; if (tr0_var643 < 0) { tr0_var624 += tr0_var625; tr0_var623 += tr0_var614; } } } grenade = tr0_var626; } } }
                    } else {
                        grenade = false;
                    }
                    var flag27: Bool;
                    if (grenade) {
                        var value34: Float;
                        if (e1 == null) {
                            value34 = 99999.0;
                        } else {
                            var value35: Float;
                            if (e1 == null) {
                                value35 = 99999.0;
                            } else {
                                var g1_2: en.gr.EnemyGrenade;
                                g1_2 = g1;
                                var cx4: Int;
                                cx4 = g1_2.cx;
                                var cx5: Float;
                                cx5 = g1_2.cx;
                                var g1_3: en.gr.EnemyGrenade;
                                g1_3 = g1;
                                var xr3: Float;
                                xr3 = g1_3.xr;
                                var value36: Float;
                                value36 = cx5 + g1_3.xr;
                                var e1Cx6: Int;
                                e1Cx6 = e1.cx;
                                var e1Cx7: Float;
                                e1Cx7 = e1.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e1.xr;
                                var value37: Float;
                                value37 = value36 - (e1Cx7 + e1.xr);
                                var g1_4: en.gr.EnemyGrenade;
                                g1_4 = g1;
                                var cy4: Int;
                                cy4 = g1_4.cy;
                                var cy5: Float;
                                cy5 = g1_4.cy;
                                var g1_5: en.gr.EnemyGrenade;
                                g1_5 = g1;
                                var yr3: Float;
                                yr3 = g1_5.yr;
                                var flag6: Float;
                                flag6 = cy5 + g1_5.yr;
                                var g1_6: en.gr.EnemyGrenade;
                                g1_6 = g1;
                                var hei2: Float;
                                hei2 = g1_6.hei;
                                var value38: Float;
                                value38 = flag6 - 0.020833333333333332 * g1_6.hei;
                                var e1Cy6: Int;
                                e1Cy6 = e1.cy;
                                var e1Cy7: Float;
                                e1Cy7 = e1.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e1.yr;
                                var value39: Float;
                                value39 = e1Cy7 + e1.yr;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var value40: Float;
                                value40 = value38 - (value39 - 0.020833333333333332 * e1.hei);
                                value35 = value37 * value37 + value40 * value40;
                            }
                            value34 = Math.sqrt(value35);
                        }
                        flag27 = value34 <= this.modDeathGrenadeRadius;
                    } else {
                        flag27 = false;
                    }
                    if (flag27) {
                        var g1_7: en.gr.EnemyGrenade = g1;
                        var this2: en.Mob = this;
                        var modDeathGrenadeDamage: Float = this2.modDeathGrenadeDamage;
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(g1_7, this2.modDeathGrenadeDamage, null);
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
        var flag: Bool;
        var flesh12: Null<Int>;
        var bytes: hl.Bytes;
        var brightnessInt: Int;
        var flesh13: Null<Int>;
        var bytes2: hl.Bytes;
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this.useBodyParts && (!this.disableDeathSplatter || this.forceBodyPart)) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = this._infos.flesh1 != null;
        } else {
            flag = false;
        }
        if (flag) {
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
                bytes = new hl.Bytes(8);
                bytes.setI32(0 << 2, cast(flesh12, Int));
                brightnessInt = Color.brightnessInt(cast(this._infos.flesh1, Int), -0.3);
                bytes.setI32(0 + 1 << 2, brightnessInt);
                bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(bytes, 2), (this.sprScaleX + this.sprScaleY) * 0.5, null, null, null, null, null, null);
            } else {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                flesh13 = this._infos.flesh1;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                bytes2 = new hl.Bytes(8);
                bytes2.setI32(0 << 2, cast(flesh13, Int));
                bytes2.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
                bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(bytes2, 2), (this.sprScaleX + this.sprScaleY) * 0.5, null, null, null, null, null, null);
            }
        }
        return bodyPartArray;
    }

    public function canBeNecromanced(): Bool {
        var flag: Bool;
        if (this._team == this._level.teamMob) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = !cast(this._infos.props.cannotBeNecromanced, Bool);
        } else {
            flag = false;
        }
        if (flag) {
            if (this.affects[79].length <= 0) {
                return (pr.Level.inlineL41(this._level.entitiesByClass, 47958) : Array<Entity>).length > 0;
            }
        }
        return false;
    }

    public function createNecromancySpot(): Void {
        var level2: pr.Level = this._level;
        var lastStablePtCx: Int = this.lastStablePt.cx;
        var lastStablePtCy: Int = this.lastStablePt.cy;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        (new en.NecromancySpot(level2, lastStablePtCx, lastStablePtCy, this._infos.id)).init();
    }

    public function reduceHeroInfection(): Void {
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        if (!user.br_hasInfection()) {
            return;
        }
        var flag: Bool;
        if (this._team == this._level.teamMob && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            flag = !(gameHero.life > 0 && !gameHero.destroyed);
        } else {
            flag = true;
        }
        if (flag || this.isTrashMob()) {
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
        var flag: Bool;
        if (a.hitResult == HitResult.Block) {
            if (this.affects[28].length > 0) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var value: Float;
                value = 0.1 * this.cd.baseFps;
                var flag2: Bool;
                if (cd2.fastCheck.exists(513802240)) {
                    flag2 = true;
                } else {
                    cd2._setF(513802240, value, false);
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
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
            var carrier: Entity = (a.carrier != null ? a.carrier : a.source);
            if (carrier != null) {
                var carrier2: Entity = (a.carrier != null ? a.carrier : a.source);
                if (Std.is(carrier2, en.Bullet)) {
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
        var str: String;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        var value7: Float;
        var value8: Float;
        var flag: Bool;
        var n: Int;
        var ang: Float;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var flag5: Bool;
        var flag6: Bool;
        var carrier: Entity;
        var carrier2: Entity;
        var f: Float;
        var user: User;
        super.onDamage(a);
        var flag7: Bool;
        if (this.affects[60].length > 0) {
            var lifeRatio: Float = super.getLifeRatio();
            var propsPrct: Float = cast((cast Data.item.byId.get("Pokecharge") : Rows.ItemRow2).props.prct, Float);
            if (propsPrct >= lifeRatio) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var value9: Float;
                value9 = 99999.0 * this.cd.baseFps;
                var flag8: Bool;
                if (cd2.fastCheck.exists(564133888)) {
                    flag8 = true;
                } else {
                    cd2._setF(564133888, value9, false);
                    flag8 = false;
                }
                flag7 = !flag8;
            } else {
                flag7 = false;
            }
        } else {
            flag7 = false;
        }
        if (flag7) {
            var i: tool.InventItem = tool.InventItem.fromItem("Pokecharge", null);
            Boot.ME.slowMo(1.5, 0.33, null, null);
            var gameLog: LogManager = this._level.game.log;
            var langT: GetText = Lang.t;
            var rtNeutral: Bool = false;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case Active(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case Talisman(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case BagItem(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case __D_Passive:
                    str = "";
                case Consumable(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case PreciousLoot(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case Meta(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case Perk(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case Skin(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case Head(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case Aspect(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
                case BossRushStatueUnlock(_):
                    var rtName = i.getOnlyName(rtNeutral);
                    var rtSuffix: String;
                    if (i.hasLevels()) {
                        rtSuffix = (" " : LocaleString).add(i.getNameSuffix());
                    } else {
                        rtSuffix = "";
                    }
                    str = (rtName : LocaleString).add(rtSuffix);
            }
            var inlineL113: String = GetText.inlineL113(langT, "Utilisez ::name:: !", { _name: str });
            var iKind2: tool.InventItemKind = i.kind;
            var tile: h2d.Tile = switch (iKind2) {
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
            gameLog.text(inlineL113, 16777088, tile, null);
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
                        value = 99999.0;
                    } else {
                        if (h == null) {
                            value2 = 99999.0;
                        } else {
                            value3 = this.cx + this.xr - (h.cx + h.xr);
                            value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    if (closestHero == null) {
                        value5 = 99999.0;
                    } else {
                        if (closestHero == null) {
                            value6 = 99999.0;
                        } else {
                            value7 = this.cx + this.xr - (closestHero.cx + closestHero.xr);
                            value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (closestHero.cy + closestHero.yr - 0.020833333333333332 * closestHero.hei);
                            value6 = value7 * value7 + value8 * value8;
                        }
                        value5 = Math.sqrt(value6);
                    }
                    flag = value < value5;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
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
            var game: pr.Game = this._level.game;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            game.addScore(this, this._infos.score * (this.elite ? this.scoreModeEliteValue : 1));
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
            flag2 = 0 >= 0 && sprLib.groups.exists("breach") && (sprLib.groups.get("breach") : LibGroup).frames.length > 0;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var anim: AnimManager = this.spr.get_anim();
            flag3 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "breach");
        } else {
            flag3 = false;
        }
        if (flag3 && !this.cd.fastCheck.exists(580911104)) {
            this.spr.get_anim().playOverlap("breach", 1.5);
        }
        if (this.allowHitOverlapAnims && a.dmgType == DamageType.Physical && a.hitResult != HitResult.Critical) {
            var sprLib2: SpriteLib = this.spr.lib;
            flag4 = 0 >= 0 && sprLib2.groups.exists("hit") && (sprLib2.groups.get("hit") : LibGroup).frames.length > 0;
        } else {
            flag4 = false;
        }
        if (flag4) {
            var anim2: AnimManager = this.spr.get_anim();
            flag5 = !(!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "hit");
        } else {
            flag5 = false;
        }
        if (flag5 && !this.cd.fastCheck.exists(171966464) && !this.cd.fastCheck.exists(580911104)) {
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
            var value10: Float = Math.random() * 0.1 * this.getDiminishingFactor(8, 5, 10, null);
            this.setAffectS(9, value10);
        }
        if (a.dmgType != DamageType.Physical && a.dmgType != DamageType.PhysicalAffect) {
            flag6 = false;
        } else {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag6 = this._infos.props.noHitDistort != true;
        }
        if (flag6) {
            this.hitDistort = 1.0;
        }
        this.checkForBreach(a);
        this._level.game.trackDmg(this.type, a.finalDmg);
        if (this.life > 0) {
            if (a.carrier != null) {
                carrier = a.carrier;
            } else {
                carrier = a.source;
            }
            if (carrier != null) {
                if (this.affects[133].length <= 0) {
                    if (this.affects[24].length <= 0 && !this.aiLocked() && !a.hasTag(4)) {
                        if (a.carrier != null) {
                            carrier2 = a.carrier;
                        } else {
                            carrier2 = a.source;
                        }
                        ang = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((carrier2.cy + carrier2.yr) * 24.0 - carrier2.hei * 0.5), (this.cx + this.xr) * 24.0 - (carrier2.cx + carrier2.xr) * 24.0);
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
                        user = null;
                    } else {
                        user = this._level.game.user;
                    }
                    if (user.br_getDifficulty() >= 1) {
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
            var breachDamage: Float = m.breachDamage;
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var n: Int = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0)));
            var value: Float = 1.0 + a.breachBonus;
            m.breachDamage = breachDamage + n * (value < 0.0 ? 0.0 : (value > 10.0 ? 10.0 : value)) * (this.elite ? 0.08 : 1.0 - breachResistance);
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
            var enumIndex: Int = Type.enumIndex(a.dmgType);
            var snd: hxd.res.Sound;
            switch (enumIndex) {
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
                    var propsPrct4: Float;
                    if (propsPrct == null) {
                        propsPrct4 = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(propsPrct);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                propsPrct4 = cast(propsPrct, Float);
                            case TBool:
                                propsPrct4 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = cast cast propsPrct;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        propsPrct4 = trR1_var15[0];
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
                                        propsPrct4 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        propsPrct4 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            propsPrct4 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            propsPrct4 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPrct4 = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                            default:
                                propsPrct4 = 0.0;
                        }
                    }
                    var pct = Const.scaleValueToTier(propsPrct4, hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                    var aBaseDmg: Dynamic = a.baseDmg;
                    var rpUnused1:libs.Rand = null;
                    var aBaseDmg3:Float;
                    if(aBaseDmg==null) aBaseDmg3=0.; else switch(Type.typeof(aBaseDmg)){
                        case TInt,TFloat: aBaseDmg3 = cast(aBaseDmg,Float);
                        case TBool: aBaseDmg3 = cast(aBaseDmg,Bool) == true ? 1.0:0.0;
                        case TClass(Array):
                            var vals:Array<Float>=aBaseDmg;
                            aBaseDmg3= vals.length==1 ? vals[0] : (vals[0]+vals[1])*0.5;
                        case TClass(String):
                            aBaseDmg3=cast(Std.parseInt("0x"+(aBaseDmg==null?null:Std.string(aBaseDmg)).substr(1,999)),Int);
                        default: aBaseDmg3=0.;
                    }
                    var dmg=aBaseDmg3*(a.hitResult==HitResult.Critical?a.critMul:1.0);
                    var cap=cast(inf.commonProps.scaledValueCap,Float);
                    var cap2= cap < pct ? cap : pct;
                    pct = cap2 * dmg;
                    var value2: Float = this._level.game.hero.maxLife * pct;
                    var n2: Int;
                    if (value2 > 0.0) {
                        var n3: Int = Std.int(value2 + 0.5);
                        n2 = (n3 < value2 ? n3 + 1 : n3);
                    } else {
                        if (value2 < 0.0) {
                            var n4: Int = Std.int(value2 - 0.5);
                            n2 = (n4 < value2 ? n4 + 1 : n4);
                        } else {
                            n2 = 0;
                        }
                    }
                    new pow.Heal(hero, n2, cast 1, 0.2);
                }
            }
            if (hero.life < hero.maxLife && hero.inventory.hasItem("P_SpeedHeal") && hero.hasAnySpeedBuff()) {
                inf = Data.item.byId.get("P_SpeedHeal");
                var propsPrct2: Null<Float> = inf.props.prct;
                var trR1_var2: libs.Rand = null;
                var trR1_var3: Bool = false;
                var propsPrct5: Float;
                if (propsPrct2 == null) {
                    propsPrct5 = 0.0;
                } else {
                    var trR1_typeof2: Type.ValueType = Type.typeof(propsPrct2);
                    switch (trR1_typeof2) {
                        case TInt, TFloat:
                            propsPrct5 = cast(propsPrct2, Float);
                        case TBool:
                            propsPrct5 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR1_var15: Array<Float> = cast cast propsPrct2;
                            if (trR1_var15.length == 1) {
                                if (trR1_var3 || Cdb.NO_RANDOM) {
                                    propsPrct5 = trR1_var15[0];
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
                                    propsPrct5 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                }
                            } else {
                                if (trR1_var3) {
                                    propsPrct5 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                } else {
                                    if (trR1_var2 == null) {
                                        var trR1_var94: Float = trR1_var15[0];
                                        var trR1_var100: Float = trR1_var15[1];
                                        propsPrct5 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                    } else {
                                        var trR1_var110: Float = trR1_var15[0];
                                        var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                        trR1_var2.seed = trR1_var118;
                                        propsPrct5 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPrct5 = cast(Std.parseInt("0x" + (propsPrct2 == null ? null : Std.string(propsPrct2)).substr(1, 999)), Int);
                        default:
                            propsPrct5 = 0.0;
                    }
                }
                var pct = Const.scaleValueToTier(propsPrct5, hero.getRelevantPerkTier(inf.id), cast(inf.commonProps.customScaling, Float));
                var aBaseDmg2: Dynamic = a.baseDmg;
                var rpUnused2:libs.Rand = null;
                var aBaseDmg4:Float;
                if(aBaseDmg2==null) aBaseDmg4=0.; else switch(Type.typeof(aBaseDmg2)){
                    case TInt,TFloat: aBaseDmg4 = cast(aBaseDmg2,Float);
                    case TBool: aBaseDmg4 = cast(aBaseDmg2,Bool) == true ? 1.0:0.0;
                    case TClass(Array):
                        var vals:Array<Float>=aBaseDmg2;
                        aBaseDmg4= vals.length==1 ? vals[0] : (vals[0]+vals[1])*0.5;
                    case TClass(String):
                        aBaseDmg4=cast(Std.parseInt("0x"+(aBaseDmg2==null?null:Std.string(aBaseDmg2)).substr(1,999)),Int);
                    default: aBaseDmg4=0.;
                }
                var dmg=aBaseDmg4*(a.hitResult==HitResult.Critical?a.critMul:1.0);
                var cap=cast(inf.commonProps.scaledValueCap,Float);
                var cap3= cap < pct ? cap : pct;
                pct = cap3 * dmg;
                var value3: Float = this._level.game.hero.maxLife * pct;
                var n5: Int;
                if (value3 > 0.0) {
                    var n6: Int = Std.int(value3 + 0.5);
                    n5 = (n6 < value3 ? n6 + 1 : n6);
                } else {
                    if (value3 < 0.0) {
                        var n7: Int = Std.int(value3 - 0.5);
                        n5 = (n7 < value3 ? n7 + 1 : n7);
                    } else {
                        n5 = 0;
                    }
                }
                new pow.Heal(hero, n5, cast 1, 0.2);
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
                    var                 value = this._level.game.hero.maxLife * pct;
                    var n8: Int;
                    if (value > 0.0) {
                        var n9: Int = Std.int(value + 0.5);
                        n8 = (n9 < value ? n9 + 1 : n9);
                    } else {
                        if (value < 0.0) {
                            var n10: Int = Std.int(value - 0.5);
                            n8 = (n10 < value ? n10 + 1 : n10);
                        } else {
                            n8 = 0;
                        }
                    }
                    new pow.Heal(hero, n8, 0.1, 0.1);
                }
            }
        }
        if (hero.inventory.hasItem("P_ManyMobsAround")) {
            inf = Data.item.byId.get("P_ManyMobsAround");
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            var         value = Const.scaleHeroValueToTier(inf.props.duration, this._level.game.hero.getRelevantPerkTier(inf.id));
            var d: Float = (commonPropsScaledValueCap < value ? commonPropsScaledValueCap : value);
            d = d * (0.2 + 0.8*this.getDiminishingFactor(10,2,15,null)); this.setAffectS(133,d,inf.props.count,null);
        }
        if (this._team == this._level.teamMob && hero.life > 0 && !hero.destroyed && hero.inventory.hasItem("P_DmgKill")) {
            inf = Data.item.byId.get("P_DmgKill");
            this._level.game.hero.setAffectS(132, cast(inf.props.duration, Float), cast 1, null);
            this._level.game.hero.resetAllAffectToTime(132, cast(inf.props.duration, Float));
            var count: Int = this._level.game.hero.countAffect(132);
            inf = Data.item.byId.get("P_DmgKill");
            var value4: Float = (cast(inf.props.prct, Float) + cast(inf.commonProps.customScaling, Float) * this._level.game.hero.getRelevantPerkTier("P_DmgKill")) * count;
            var gameHud: HUD = this._level.game.hud;
            if (count == 0) {
                gameHud.comboCount.reset();
            } else {
                gameHud.comboCount.setValue(count, 1.0 + value4);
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
                var value5: Float = (count - 1) * 0.5;
                lAudio3.playEventAt(loadCache3, (gameHero3.cx + gameHero3.xr) * 24.0, (gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5, 1.0, 1.0 + (value5 < 0.0 ? 0.0 : (value5 > 12.0 ? 12.0 : value5)), null);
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
            var value6: Null<Float> = 0.3;
            var value7: Null<Float> = 1.5;
            if (value7 == null) {
                value7 = 0.1;
            }
            if (value6 == null) {
                value6 = 0.35;
            }
            this._level.fx.customMask(10027008, cast(value6, Float), 0.04, cast(value7, Float), cast(value7, Float) * 1.5, null);
            var level2: pr.Level = this._level;
            var value8: Float = (this.cx + this.xr)*24.0;
            var value9: Float = Math.random() * 10.0;
            var value10: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value11: Float = -10.0 + Math.random() * 20.0;
            var value12: Float = Math.PI * 2.0;
            Splatter.directionalLarge(level2, value8 + value9, value10 + value11, Math.random() * value12, 150.0 + Math.random() * 100.0);
            var level4: pr.Level = this._level;
            var value13: Float = (this.cx + this.xr)*24.0;
            var value14: Float = Math.random() * 10.0;
            var value15: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value16: Float = -10.0 + Math.random() * 20.0;
            var value17: Float = Math.PI * 2.0;
            Splatter.directionalLarge(level4, value13 + value14, value15 + value16, Math.random() * value17, 150.0 + Math.random() * 100.0);
            var level5: pr.Level = this._level;
            var value18: Float = (this.cx + this.xr)*24.0;
            var value19: Float = Math.random() * 10.0;
            var value20: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value21: Float = -10.0 + Math.random() * 20.0;
            var value22: Float = Math.PI * 2.0;
            Splatter.directionalLarge(level5, value18 + value19, value20 + value21, Math.random() * value22, 150.0 + Math.random() * 100.0);
            var level3: pr.Level = this._level;
            var value23: Float = (this.cx + this.xr)*24.0;
            var value24: Float = Math.random() * 10.0;
            var value25: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value26: Float = -10.0 + Math.random() * 20.0;
            var value27: Float = Math.PI * 2.0;
            Splatter.directionalLarge(level3, value23 + value24, value25 + value26, Math.random() * value27, 150.0 + Math.random() * 100.0);
            var level6: pr.Level = this._level;
            var value28: Float = (this.cx + this.xr)*24.0;
            var value29: Float = Math.random() * 10.0;
            var value30: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value31: Float = -10.0 + Math.random() * 20.0;
            var value32: Float = Math.PI * 2.0;
            Splatter.directionalLarge(level6, value28 + value29, value30 + value31, Math.random() * value32, 150.0 + Math.random() * 100.0);
            var level7: pr.Level = this._level;
            var value33: Float = (this.cx + this.xr)*24.0;
            var value34: Float = Math.random() * 10.0;
            var value35: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value36: Float = -10.0 + Math.random() * 20.0;
            var value37: Float = Math.PI * 2.0;
            Splatter.directionalLarge(level7, value33 + value34, value35 + value36, Math.random() * value37, 150.0 + Math.random() * 100.0);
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
            var play: AnimManager = this.spr.get_anim().play("breach", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 1.25;
            }
        }
        Boot.ME.slowMo(0.05, 0.3, null, null);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (!this.isUnconscious() && Std.is(e, en.Hero) && e.life > 0 && !e.destroyed && e._targetable && super.isOpponent(e)) {
            if (e.affects[48].length <= 0 && e.hasRepelling) {
                var flag: Bool;
                if (!this.cd.fastCheck.exists(591396864) && !e.cd.fastCheck.exists(69206016) && !this.cd.fastCheck.exists(69206016)) {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    flag = this._infos.props.noContactAttack != true;
                } else {
                    flag = false;
                }
                if (flag && !this._level.game.hasCinematic() && e.get_weight() * e.getAdjustedWeightFactor(this) < 99999.0) {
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
                    var flag2: Bool;
                    if (m != this && m != e && !m.isOutOfGame) {
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var value: Float;
                        value = (eCx2 + e.xr) * 24.0;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var value2: Float;
                        value2 = (eCy2 + e.yr) * 24.0;
                        var eHei: Float;
                        eHei = e.hei;
                        var value3: Float;
                        value3 = value2 - e.hei * 0.5;
                        var mCx: Int;
                        mCx = m.cx;
                        var mCx2: Float;
                        mCx2 = m.cx;
                        var mXr: Float;
                        mXr = m.xr;
                        var value4: Float;
                        value4 = (mCx2 + m.xr) * 24.0;
                        var mCy: Int;
                        mCy = m.cy;
                        var mCy2: Float;
                        mCy2 = m.cy;
                        var mYr: Float;
                        mYr = m.yr;
                        var value5: Float;
                        value5 = (mCy2 + m.yr) * 24.0;
                        var mHei: Float;
                        mHei = m.hei;
                        var value6: Float;
                        value6 = m.hei * 0.5;
                        flag2 = Math.sqrt((value - value4) * (value - value4) + (value3 - (value5 - value6)) * (value3 - (value5 - value6))) < 48.0;
                    } else {
                        flag2 = false;
                    }
                    var tr0_var361_2: Bool;
                    if (flag2) {
                        var flag3: Bool;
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
                            tr0_var361_2 = e.sightCheckCase(m.cx - 1, m.cy, (null : Null<Int>)) || e.sightCheckCase(m.cx + 1, m.cy, (null : Null<Int>));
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
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? e.isPositionEmptyWithoutOneWay : e.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        tr0_var361_2 = false;
                    }
                    if (tr0_var361_2) {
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
                    var flag: Bool;
                    if (super.hasReceivedAffix("IceBleed") && this._level.game.hero != null) {
                        var gameHero: en.Hero;
                        gameHero = this._level.game.hero;
                        flag = gameHero.life > 0 && !gameHero.destroyed;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var inf: Rows.AffixRow;
                        inf = Data.affix.byId.get("IceBleed");
                        var gameHero2: en.Hero;
                        gameHero2 = this._level.game.hero;
                        var brutalityTier: Int;
                        brutalityTier = gameHero2.brutalityTier;
                        var survivalTier: Int;
                        survivalTier = gameHero2.survivalTier;
                        var tacticTier: Int;
                        tacticTier = gameHero2.tacticTier;
                        var survivalTier3: Int = (tacticTier < survivalTier ? survivalTier : tacticTier);
                        this.setAffectS(89, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, (survivalTier3 < brutalityTier ? brutalityTier : survivalTier3)), null);
                    }
                }
            }
        }
        if (x == 133 && isActive && super.hasReceivedAffix("ThawArea")) {
            var r: Null<Float> = (cast Data.affix.byId.get("ThawArea") : Rows.AffixRow).props.radius;
            this._level.fx.frostNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(r, Float) * 24.0, null);
            for (e in this._team.members) {
                var flag2: Bool;
                if (e != this && Std.is(e, en.Mob) && e.canBeHitBy(this) && e.life > 0 && !e.destroyed) {
                    var value: Float;
                    if (e == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (e == null) {
                            value2 = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var value3: Float;
                            value3 = this.cx + this.xr - (e.cx + e.xr);
                            var value4: Float;
                            value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag2 = value <= cast(r, Float);
                } else {
                    flag2 = false;
                }
                if (flag2) {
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
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        if (levelMap2.hasColl(x, y + 1)) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            flag = !(levelMap.hasColl(x, y));
        } else {
            flag = false;
        }
        if (flag && this.sightCheckCase(x, y, (null : Null<Bool>), null)) {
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
        var value: Float = (0.3 + Math.random() * 0.04999999999999999) * ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) * pow_;
        e.bump(value, 0.0, null);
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
        var value: Float = 0.5;
        var slowFactor: Float;
        if (!this.spr.get_anim().hasOverlapAnim()) {
            if (this.affects[133].length > 0) {
                slowFactor = this.get_slowFactor();
            } else {
                slowFactor = 1.0;
            }
        } else {
            slowFactor = 1.0;
        }
        return value * slowFactor * (this.affects[24].length > 0 ? 0.05 : 1.0);
    }

    public override function postUpdate(): Void {
        if (this.affects[48].length > 0 && !this.invisibilitySuspended()) {
            var value: Float = (pr.Game.ME.hero != null && pr.Game.ME.hero.inventory.hasEquipedAffix("SeeInvisible") ? 0.5 : 0.0);
            @:bypassAccessor this.invisibilityAlpha = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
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
        var flag: Bool = this.elite && this.affects[33].length <= 0 && !this.cd._hasSetS(501219328, 0.06, false);
        if (flag) {
            if (this.affects[48].length <= 0) {
                this._level.fx.elite(this, this.affects[34].length > 0);
            }
        }
        var flag2: Bool;
        if (this.parent != null) {
            var parent4: Entity = this.parent;
            flag2 = parent4.life > 0 && !parent4.destroyed;
        } else {
            flag2 = false;
        }
        var flag3: Bool = flag2 && Std.is(this.parent, en.mob.Necromant) && this.affects[79].length > 0 && !this.cd._hasSetS(503316480, 0.4, false);
        if (flag3) {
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
            var glowOuterColor: Null<Int> = parent2._infos.glowOuterColor;
            var parent3: en.mob.Necromant = (cast this.parent : en.mob.Necromant);
            if (parent3._infos == null) {
                parent3._infos = Data.mob.byId.get(parent3.type);
            }
            var glowInnerColor: Null<Int> = parent3._infos.glowInnerColor;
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
            var colorStart: Null<Int> = glowOuterColor;
            var colorEnd: Null<Int> = glowInnerColor;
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
            var rnd2: Float = rnd(1.0, 3.0);
            var step: Float = ConstGRID * rnd2;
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
                    var value2: Float = sqrt(dist(x - lx, ly - y)) + step * 0.5 + rnd(0.0, 4.0);
                    p.scaleX = value2 / p.t.width;
                    p.scaleY = rnd(1.0, 1.5, true);
                    p.rotation = ang + rnd(0.0, 0.02, true);
                    p.set_lifeS(rnd(0.2, 0.3));
                    var value3: Float = j * (0.2 * i / n);
                    p.set_delayS(value3);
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
                var lifeBar: LifeBar = this.lifeBar;
                lifeBar.visible = false;
                lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
                for (line in lifeBar.lines) {
                    line.visible = lifeBar.visible;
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
        var frames: Float = Math.ffloor(this.moveWalkPause * this.getMovePauseMul() * cooldown.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1686110208);
        if (get2 != null && frames < get2.frames && false) {} else {
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(1686110208, frames);
                    cd2.fastCheck.set(1686110208, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function fallSplashDamage(dmg: Float, radius: Float): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        if (this._team != this._level.teamMob) {
            return;
        }
        if (dmg <= 0.0) {
            return;
        }
        var members: Array<Entity> = cast this._team.members;
        for (e in members) {
            var flag: Bool;
            if (e != this) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var cx2: Int;
                    cx2 = this.cx;
                    var cx3: Float;
                    cx3 = this.cx;
                    var xr2: Float;
                    xr2 = this.xr;
                    var value2: Float;
                    value2 = (cx3 + this.xr) * 24.0;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cy3: Float;
                    cy3 = this.cy;
                    var yr2: Float;
                    yr2 = this.yr;
                    var value3: Float;
                    value3 = (cy3 + this.yr) * 24.0;
                    var hei2: Float;
                    hei2 = this.hei;
                    var value4: Float;
                    value4 = value3 - this.hei * 0.5;
                    var eCx: Int;
                    eCx = e.cx;
                    var eCx2: Float;
                    eCx2 = e.cx;
                    var eXr: Float;
                    eXr = e.xr;
                    var value5: Float;
                    value5 = (eCx2 + e.xr) * 24.0;
                    var eCy: Int;
                    eCy = e.cy;
                    var eCy2: Float;
                    eCy2 = e.cy;
                    var eYr: Float;
                    eYr = e.yr;
                    var value6: Float;
                    value6 = (eCy2 + e.yr) * 24.0;
                    var eHei: Float;
                    eHei = e.hei;
                    var value7: Float;
                    value7 = value6 - e.hei * 0.5;
                    value = (value2 - value5) * (value2 - value5) + (value4 - value7) * (value4 - value7);
                }
                flag = value <= radius * radius;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var flag3: Bool;
                if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                    flag3 = false;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var eCx3: Int;
                    eCx3 = e.cx;
                    var eCy3: Int;
                    eCy3 = e.cy;
                    if (eCx3 >= 0 && eCx3 < levelMap.wid && eCy3 >= 0 && eCy3 < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag3 = levelMap.collisions[eCx3 + eCy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag3 = true;
                    }
                }
                if (flag3) {
                    var eCx4: Int;
                    eCx4 = e.cx;
                    var n: Int;
                    n = e.cx - 1;
                    var eCy4: Int;
                    eCy4 = e.cy;
                    flag2 = this.sightCheckCase(n, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var n2: Int;
                    n2 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var value8: Float;
                    value8 = (cy5 + this.yr) * 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var n3: Int;
                    n3 = Std.int((value8 - this.hei * 0.5) / 24.0);
                    var eCx5: Int;
                    eCx5 = e.cx;
                    var eCx6: Float;
                    eCx6 = e.cx;
                    var eXr2: Float;
                    eXr2 = e.xr;
                    var n4: Int;
                    n4 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                    var eCy5: Int;
                    eCy5 = e.cy;
                    var eCy6: Float;
                    eCy6 = e.cy;
                    var eYr2: Float;
                    eYr2 = e.yr;
                    var value9: Float;
                    value9 = (eCy6 + e.yr) * 24.0;
                    var eHei2: Float;
                    eHei2 = e.hei;
                    var n5: Int;
                    n5 = Std.int((value9 - e.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = n5;
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var levelMap3: LevelMap;
                        var flag4: Bool;
                        if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                            var flag5: Bool;
                            if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag5 = levelMap2.collisions[n2 + n3 * levelMap2.wid] & 1 != 0;
                            } else {
                                flag5 = true;
                            }
                            if (flag5) {
                                var wid5: Int;
                                wid5 = levelMap2.wid;
                                if (levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag) {
                                        if (this._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = this._level.map;
                                        }
                                        if ((n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0)) {
                                            if (levelMap3.hasColl(n2, n3 + 1)) {
                                                flag4 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                            } else {
                                                flag4 = true;
                                            }
                                        } else {
                                            flag4 = false;
                                        }
                                    } else {
                                        flag4 = false;
                                    }
                                } else {
                                    flag4 = true;
                                }
                            } else {
                                flag4 = true;
                            }
                        } else {
                            if (pickFlag) {
                                if (this._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = this._level.map;
                                }
                                if ((n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) && (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        flag4 = ({ var probeY: Int = n3 - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        }
                        var flag6: Bool;
                        if (!flag4) {
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = levelMap4.wid;
                            var n10: Int;
                            n10 = n2 + n3 * levelMap4.wid;
                            if (n10 >= levelMap4.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n10];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap6: LevelMap;
                            var flag8: Bool;
                            if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                var flag9: Bool;
                                if (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) {
                                    var wid7: Int;
                                    wid7 = levelMap5.wid;
                                    flag9 = levelMap5.collisions[n4 + n5 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag9 = true;
                                }
                                if (flag9) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    if (levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = this._level.map;
                                            }
                                            if ((n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0)) {
                                                if (levelMap6.hasColl(n4, n5 + 1)) {
                                                    flag8 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                } else {
                                                    flag8 = true;
                                                }
                                            } else {
                                                flag8 = false;
                                            }
                                        } else {
                                            flag8 = false;
                                        }
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (this._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = this._level.map;
                                    }
                                    if ((n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) && (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            flag8 = ({ var probeY: Int = n5 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag8 = true;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            }
                            var flag10: Bool;
                            if (!flag8) {
                                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = levelMap7.wid;
                                var n11: Int;
                                n11 = n4 + n5 * levelMap7.wid;
                                if (n11 >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n11];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            flag7 = !flag10;
                        } else {
                            flag7 = true;
                        }
                        if (flag7) {
                            flag2 = false;
                        } else {
                            var n12: Int;
                            n12 = n5 - n3;
                            var n13: Int;
                            n13 = n4 - n2;
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var n15: Int;
                            n15 = (n13 < 0 ? -n13 : n13);
                            var flag11: Bool;
                            flag11 = n14 > n15;
                            if (flag11) {
                                n6 = n3;
                                n7 = n2;
                                n8 = n5;
                                n9 = n4;
                            }
                            if (n8 < n6) {
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var n18: Int;
                            n18 = n8 - n6;
                            var n19: Int;
                            n19 = n9 - n7;
                            var n20: Int;
                            var n21: Int = (n19 < 0 ? -n19 : n19);
                            n20 = Math.floor(n21);
                            var n22: Int;
                            n22 = Math.floor(n18 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag12: Bool;
                            flag12 = true;
                            if (flag11) {
                                var n25: Int;
                                n25 = n8 + 1;
                                for (i in n6...n25) {
                                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap9: LevelMap;
                                    var flag13: Bool;
                                    if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag14: Bool;
                                        if (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag14 = levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag14 = true;
                                        }
                                        if (flag14) {
                                            var wid10: Int;
                                            wid10 = levelMap8.wid;
                                            if (levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = this._level.map;
                                                    }
                                                    if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                        if (levelMap9.hasColl(n23, i + 1)) {
                                                            flag13 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                        } else {
                                                            flag13 = true;
                                                        }
                                                    } else {
                                                        flag13 = false;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            flag13 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = this._level.map;
                                            }
                                            if ((n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) && (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0)) {
                                                if (levelMap9.hasColl(n23, i + 1)) {
                                                    flag13 = ({ var probeY: Int = i - 1; n23 >= 0 && n23 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n23 + probeY * levelMap9.wid] & 512 != 0; });
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    }
                                    var flag15: Bool;
                                    if (!flag13) {
                                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = levelMap10.wid;
                                        var n26: Int;
                                        n26 = n23 + i * levelMap10.wid;
                                        if (n26 >= levelMap10.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n26];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n27: Int;
                                    n27 = n22 - n20;
                                    n22 = n27;
                                    if (n27 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            } else {
                                var n28: Int;
                                n28 = n8 + 1;
                                for (i2 in n6...n28) {
                                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap12: LevelMap;
                                    var flag16: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                        var flag17: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) {
                                            var wid12: Int;
                                            wid12 = levelMap11.wid;
                                            flag17 = levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag17 = true;
                                        }
                                        if (flag17) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag) {
                                                    if (this._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = this._level.map;
                                                    }
                                                    if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                        if (levelMap12.hasColl(i2, n23 + 1)) {
                                                            flag16 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                        } else {
                                                            flag16 = true;
                                                        }
                                                    } else {
                                                        flag16 = false;
                                                    }
                                                } else {
                                                    flag16 = false;
                                                }
                                            } else {
                                                flag16 = true;
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            if (this._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = this._level.map;
                                            }
                                            if ((i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) && (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0)) {
                                                if (levelMap12.hasColl(i2, n23 + 1)) {
                                                    flag16 = ({ var probeY: Int = n23 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                } else {
                                                    flag16 = true;
                                                }
                                            } else {
                                                flag16 = false;
                                            }
                                        } else {
                                            flag16 = false;
                                        }
                                    }
                                    var flag18: Bool;
                                    if (!flag16) {
                                        var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = levelMap13.wid;
                                        var n29: Int;
                                        n29 = i2 + n23 * levelMap13.wid;
                                        if (n29 >= levelMap13.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n29];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag12 = false;
                                        break;
                                    }
                                    var n30: Int;
                                    n30 = n22 - n20;
                                    n22 = n30;
                                    if (n30 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            }
                            flag2 = flag12;
                        }
                    } else {
                        var n31: Int;
                        n31 = n2;
                        var n32: Int;
                        n32 = n3;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5)) {
                            var n35: Int;
                            n35 = n5 - n3;
                            var n36: Int;
                            n36 = n4 - n2;
                            var n37: Int;
                            n37 = (n35 < 0 ? -n35 : n35);
                            var n38: Int;
                            n38 = (n36 < 0 ? -n36 : n36);
                            var flag19: Bool;
                            flag19 = n37 > n38;
                            if (flag19) {
                                n31 = n3;
                                n32 = n2;
                                n33 = n5;
                                n34 = n4;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var n41: Int;
                            n41 = n33 - n31;
                            var n42: Int;
                            n42 = n34 - n32;
                            var n43: Int;
                            var n44: Int = (n42 < 0 ? -n42 : n42);
                            n43 = Math.floor(n44);
                            var n45: Int;
                            n45 = Math.floor(n41 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag20: Bool;
                            flag20 = true;
                            if (flag19) {
                                var n48: Int;
                                n48 = n33 + 1;
                                for (i3 in n31...n48) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n49: Int;
                                    n49 = n45 - n43;
                                    n45 = n49;
                                    if (n49 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            } else {
                                var n50: Int;
                                n50 = n33 + 1;
                                for (i4 in n31...n50) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag20 = false;
                                        break;
                                    }
                                    var n51: Int;
                                    n51 = n45 - n43;
                                    n45 = n51;
                                    if (n51 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            }
                            flag2 = flag20;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                tool.atk.AttackUtils.createFromHeroAndHit(this, dmg, null, e);
                var eCd: tool.Cooldown;
                eCd = e.cd;
                var eCd2: tool.Cooldown;
                eCd2 = e.cd;
                var frames: Float;
                frames = Math.ffloor(0.1 * e.cd.baseFps * 1000.0) / 1000.0;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                fastCheck2 = eCd.fastCheck;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = eCd.fastCheck.get(65011712);
                if (get2 != null && frames < get2.frames && false) {
                    continue;
                }
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        var cdList: Array<tool.Cooldown.ToolCdInst>;
                        cdList = cast eCd.cdList;
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(65011712, frames);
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
                    var fastCheck: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(65011712);
                    this.lockAiS(((fastCheck == null ? 0.0 : fastCheck.frames)) / this.cd.baseFps + 0.5);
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
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        return frames / this.cd.baseFps;
    }

    public function lockAiF(frames: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames2: Float = Math.ffloor(frames * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
        if (get2 != null && frames2 < get2.frames) {
            return;
        }
        if (frames2 <= 0.0 && get2 != null) {
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        } else {
            if (get2 != null) {
                get2.frames = frames2;
            } else {
                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(54525952, frames2);
                cd2.fastCheck.set(54525952, cdInst);
                cd2.cdList.push(cdInst);
            }
        }
    }

    public function lockAiS(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(54525952);
        if (get2 != null && frames < get2.frames) {
            return;
        }
        if (frames <= 0.0 && get2 != null) {
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        } else {
            if (get2 != null) {
                get2.frames = frames;
            } else {
                var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(54525952, frames);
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
        var baseMoveSpeedMul: Float = this.baseMoveSpeedMul;
        var slowFactor: Float = (this.affects[133].length > 0 ? this.get_slowFactor() : 1.0);
        var timeDistorsionFactor: Float = (this.affects[24].length > 0 ? this.timeDistorsionFactor : 1.0);
        var flag: Bool = this.elite && this.affects[34].length > 0;
        var value: Float = (this._level.game.infection.mobsSpeedMultiplier.isActive && !this.elite ? this._level.game.infection.mobsSpeedMultiplier.value : 1.0);
        var speedmultiplier: Float = (this.cd.fastCheck.exists(58720256) ? pow.Taunt.SPEEDMULTIPLIER : 1.0);
        return baseMoveSpeedMul * slowFactor * timeDistorsionFactor * (flag ? 1.8 : 1.0) * value * speedmultiplier;
    }

    public function getAttackDamageGlobalMul(): Float {
        return (this.cd != null && this.cd.fastCheck.exists(18874368) ? 0.0 : 1.0);
    }

    public function getMovePauseMul(): Float {
        var value: Float = this.baseMovePauseMul * (this.elite ? 0.6 : 1.0);
        var value2: Float = (this.affects[133].length > 0 ? 1.0 / this.get_slowFactor() : 0.0);
        return value * value2;
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        if (Std.is(e, en.Hero) && this._team == e._team) {
            return false;
        }
        if (Std.is(e, en.Mob)) {
            var value: Float;
            if (super.get_pf() == null) {
                value = 0.0;
            } else {
                var value2: Float;
                value2 = this.cx + this.xr - super.get_pf().left;
                value = (value2 < 0.0 ? -value2 : value2);
            }
            var flag: Bool;
            if (!(1.0 >= value)) {
                var value3: Float;
                if (super.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = this.cx + this.xr;
                    var pf: Platform;
                    pf = super.get_pf();
                    var value5: Float;
                    value5 = value4 - (pf.left + pf.wid - 1 + 1);
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                flag = value3 <= 1.0;
            } else {
                flag = true;
            }
            if (flag) {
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
        var value: Float = (6.5 + Math.random() * 3.5) * cd3.baseFps;
        if (cd2.fastCheck.exists(314572800)) {
            return true;
        }
        cd2._setF(314572800, value, false);
        return false;
    }

    public function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            this.setAttackTarget(this.nemesisTarget);
            this.move.goto(this.nemesisTarget.cx, this.cy);
            return;
        }
        if (this.aTarget != null && this.aTarget.canBeDetected()) {
            var flag: Bool;
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var aTarget: Entity;
                aTarget = this.aTarget;
                if (aTarget._level != null) {
                    var levelMap4: LevelMap;
                    if (aTarget._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = aTarget._level.map;
                    }
                    if (levelMap4 != null) {
                        var levelMap5: LevelMap;
                        if (aTarget._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = aTarget._level.map;
                        }
                        var cx3: Int;
                        cx3 = aTarget.cx;
                        var n2: Int;
                        n2 = aTarget.cy + 1;
                        var levelMap6: LevelMap;
                        var cx4: Int;
                        var cy2: Int;
                        if ((levelMap5.hasColl(cx3, n2)) && aTarget.yr >= (aTarget._level == null ? null : aTarget._level.map).getGroundYr(aTarget.cx, aTarget.cy, aTarget.xr, aTarget.yr) && aTarget.dy == 0.0) {
                            flag2 = true;
                        } else {
                            if (!aTarget.ignoreSlopes && Math.abs(aTarget.dy) < 0.1) {
                                if (aTarget._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = aTarget._level.map;
                                }
                                cx4 = aTarget.cx;
                                cy2 = aTarget.cy;
                                flag2 = cx4 >= 0 && cx4 < levelMap6.wid && cy2 >= 0 && cy2 < levelMap6.hei && levelMap6.collisions[cx4 + cy2 * levelMap6.wid] & 512 != 0;
                            } else {
                                flag2 = false;
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            if (flag2 && (!this.move.hasTarget() || this.canUpdateMove()) && !this.move.goto(this.aTarget.cx, this.aTarget.cy)) {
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
            var flag: Bool;
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null && !this.ignoreSlopes) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var flag3: Bool;
                if (this.yr == 1.0) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var n: Int;
                    n = this.cx + this.dir;
                    var cy3: Int;
                    cy3 = this.cy;
                    if (n >= 0 && n < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei) {
                        if (levelMap3.hasCollEq(n, cy3, 225, 1)) {
                            var flag4: Bool;
                            if (n >= 0 && n < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei) {
                                if (levelMap3.collisions[n + cy3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, cy3 + 1)) {
                                        flag4 = n >= 0 && n < levelMap3.wid && cy3 - 1 >= 0 && cy3 - 1 < levelMap3.hei && levelMap3.collisions[n + (cy3 - 1) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                            flag3 = !flag4;
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = true;
                }
                var flag5: Bool;
                if (!flag3) {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var n2: Int;
                    n2 = this.cx + this.dir;
                    var cy4: Int;
                    cy4 = this.cy;
                    flag5 = n2 >= 0 && n2 < levelMap4.wid && cy4 >= 0 && cy4 < levelMap4.hei && levelMap4.collisions[n2 + cy4 * levelMap4.wid] & 32 != 0;
                } else {
                    flag5 = true;
                }
                if (!flag5) {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    flag2 = levelMap5.collisions[this.cx + (this.cy + 1) * levelMap5.wid] & 128 != 0;
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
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
                var flag6: Bool;
                if (this.dir == 1) {
                    var cx4: Int;
                    cx4 = this.cx;
                    var pf2: Platform;
                    pf2 = super.get_pf();
                    flag6 = cx4 >= pf2.left + pf2.wid - 1 - this.pfEndMinDist || this.isNearSpikes();
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    this.setDirDelayed(-this.dir);
                }
            }
            var move: tool.AutoMove = this.move;
            var n3: Int;
            if (this.dir == -1) {
                n3 = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf3: Platform;
                pf3 = super.get_pf();
                n3 = pf3.left + pf3.wid - 1 - this.pfEndMinDist;
            }
            move.goto(n3, super.get_pf().walkY);
            var wid: Int = super.get_pf().wid;
            if (this.minPfSize >= wid) {
                var pf4: Platform;
                pf4 = super.get_pf();
                var lMap3: LevelMap;
                lMap3 = pf4.lMap;
                var n4: Int;
                n4 = pf4.left - 1;
                var walkY2: Int;
                walkY2 = pf4.walkY;
                var flag7: Bool;
                if (!(lMap3.hasColl(n4, walkY2))) {
                    var lMap2: LevelMap;
                    lMap2 = pf4.lMap;
                    var n5: Int;
                    n5 = pf4.left - 1;
                    var n6: Int;
                    n6 = pf4.walkY + 1;
                    flag7 = !(lMap2.hasColl(n5, n6));
                } else {
                    flag7 = false;
                }
                var flag8: Bool;
                if (flag7) {
                    var cx5: Int;
                    cx5 = this.cx;
                    var left3: Int;
                    left3 = super.get_pf().left;
                    if (left3 + this.pfEndMinDist >= cx5) {
                        if (this._level != null) {
                            var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                            if (levelMap6 != null) {
                                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                var cx6: Int;
                                cx6 = this.cx;
                                var n7: Int;
                                n7 = this.cy + 1;
                                var levelMap8: LevelMap;
                                var cx: Int;
                                var cy: Int;
                                if ((levelMap7.hasColl(cx6, n7)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                                    flag8 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            levelMap8 = null;
                                        } else {
                                            levelMap8 = this._level.map;
                                        }
                                        cx = this.cx;
                                        cy = this.cy;
                                        flag8 = cx >= 0 && cx < levelMap8.wid && cy >= 0 && cy < levelMap8.hei && levelMap8.collisions[cx + cy * levelMap8.wid] & 512 != 0;
                                    } else {
                                        flag8 = false;
                                    }
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = false;
                    }
                } else {
                    flag8 = false;
                }
                if (flag8 && this.setDirDelayed(-1)) {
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
                var n8: Int;
                n8 = pf5.left + pf5.wid - 1 + 1;
                var walkY3: Int;
                walkY3 = pf5.walkY;
                var flag9: Bool;
                if (!(lMap4.hasColl(n8, walkY3))) {
                    var lMap5: LevelMap;
                    lMap5 = pf5.lMap;
                    var n9: Int;
                    n9 = pf5.left + pf5.wid - 1 + 1;
                    var n10: Int;
                    n10 = pf5.walkY + 1;
                    flag9 = !(lMap5.hasColl(n9, n10));
                } else {
                    flag9 = false;
                }
                var flag10: Bool;
                if (flag9) {
                    var cx7: Int;
                    cx7 = this.cx;
                    var pf: Platform;
                    pf = super.get_pf();
                    flag10 = cx7 >= pf.left + pf.wid - 1 - this.pfEndMinDist;
                } else {
                    flag10 = false;
                }
                var flag11: Bool;
                if (flag10) {
                    if (this._level != null) {
                        var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                        if (levelMap9 != null) {
                            var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                            var cx8: Int;
                            cx8 = this.cx;
                            var n11: Int;
                            n11 = this.cy + 1;
                            var levelMap11: LevelMap;
                            var cx9: Int;
                            var cy5: Int;
                            if ((levelMap10.hasColl(cx8, n11)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                                flag11 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = this._level.map;
                                    }
                                    cx9 = this.cx;
                                    cy5 = this.cy;
                                    flag11 = cx9 >= 0 && cx9 < levelMap11.wid && cy5 >= 0 && cy5 < levelMap11.hei && levelMap11.collisions[cx9 + cy5 * levelMap11.wid] & 512 != 0;
                                } else {
                                    flag11 = false;
                                }
                            }
                        } else {
                            flag11 = false;
                        }
                    } else {
                        flag11 = false;
                    }
                } else {
                    flag11 = false;
                }
                if (flag11 && this.setDirDelayed(1)) {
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
        var n: Int;
        var levelMap: LevelMap;
        var n2: Int;
        var flag: Bool;
        var fastSpot: SpotFlags;
        var n3: Int;
        var n4: Int = Std.int(this.radius / 24.0) + 1;
        for (i in 0...n4) {
            n = Std.int(this.hei / 24.0) + 1;
            for (j in 0...n) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                n2 = this.cx + (i + 1) * this.dir + (this.cy - j) * levelMap.wid;
                if (n2 >= levelMap.fastSpots.length) {
                    flag = false;
                } else {
                    fastSpot = levelMap.fastSpots[n2];
                    var spotK2: Int = 17;
                    if (fastSpot != null && (spotK2 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK2 != 0) { flag = true; } else { flag = false; }
                }
                if (flag) {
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
        var flag: Bool;
        if (this.canTeleportNow() && !this.get_flying()) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && !this.aiLocked() && !this.moveBlocked() && this.aTarget.canBeDetected() && super.get_pf() != this.aTarget.get_pf()) {
            var aTarget3: Entity = this.aTarget;
            var value: Float;
            if (aTarget3 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget3 == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag2 = value <= 30.0;
        } else {
            flag2 = false;
        }
        if (flag2 && this.aggrTeleport.isReady() && !this.cd._hasSetF(318767104, 0.45 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(320864256)) {
            var aTarget4: Entity = this.aTarget;
            var roomAt: Room;
            if (aTarget4._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap;
                levelMap = (aTarget4._level == null ? null : aTarget4._level.map);
                roomAt = levelMap.getRoomAt(aTarget4.cx, aTarget4.cy);
            }
            var flag3: Bool;
            if (roomAt != null) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var roomAt2: Room;
                if (aTarget2._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap;
                    levelMap2 = (aTarget2._level == null ? null : aTarget2._level.map);
                    roomAt2 = levelMap2.getRoomAt(aTarget2.cx, aTarget2.cy);
                }
                flag3 = roomAt2.rType == "SpecialPauseGameTime";
            } else {
                flag3 = false;
            }
            if (flag3) {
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
            for (i in 0...dhElementsCount) {
                if (!dh.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all = dh.all[i];
                    var score: Float;
                    score = all.score;
                    var gameCd: Cooldown;
                    gameCd = (this : Mob)._level.game.cd;
                    var levelMap3: LevelMap;
                    levelMap3 = ((this : Mob)._level == null ? null : (this : Mob)._level.map);
                    var n: Int;
                    n = 83886080 | (cast(dh.all[i].item, Int) + (this : Mob).aTarget.get_pf().walkY * levelMap3.wid & 4194303);
                    all.score = score + (gameCd.fastCheck.exists(n) ? -20.0 : 0.0);
                }
            }
            for (i2 in 0...dh.elementsCount) {
                if (!dh.all[i2].out) {
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = dh.all[i2];
                    all2.score += (cast(dh.all[i2].item, Int) == (this : Mob).aTarget.cx ? -10.0 : 0.0);
                }
            }
            for (i3 in 0...dh.elementsCount) {
                if (!dh.all[i3].out) {
                    var n2: Int;
                    n2 = (cast(dh.all[i3].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all3 = dh.all[i3];
                    all3.score += ((n2 < 0 ? -n2 : n2) < 3 ? -5.0 : 0.0);
                }
            }
            for (i4 in 0...dh.elementsCount) {
                if (!dh.all[i4].out) {
                    var item: Int;
                    item = cast(dh.all[i4].item, Int);
                    var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all4 = dh.all[i4];
                    all4.score += ((this : Mob).aTarget.dir == -1 && (this : Mob).aTarget.cx < item || (this : Mob).aTarget.dir == 1 && item < (this : Mob).aTarget.cx ? 3.0 : 0.0);
                }
            }
            for (i5 in 0...dh.elementsCount) {
                if (!dh.all[i5].out) {
                    var n3: Int;
                    n3 = (cast(dh.all[i5].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all5 = dh.all[i5];
                    all5.score += -(n3 < 0 ? -n3 : n3);
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                if (this.btTarget == null) {
                    this.btTarget = new tool.CPoint(0, 0);
                }
                var btTarget: tool.CPoint;
                btTarget = this.btTarget;
                var walkY2: Int;
                walkY2 = this.aTarget.get_pf().walkY;
                btTarget.cx = cast(x1, Int);
                btTarget.cy = walkY2;
                var inf: Rows.MobSkillRow;
                inf = this.getEliteSkillInfos("aggressiveTeleport");
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + -2 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + -1 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + 1 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                this._level.game.cd._setCd(83886080 | (this.btTarget.cx + 2 + this.btTarget.cy * (this._level == null ? null : this._level.map).wid & 4194303), cast(inf.props.stayDuration, Float) * this._level.game.cd.baseFps, false, null);
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    var flag4: Bool;
                    if (!this.cd.fastCheck.exists(322961408) && e != this && e.life > 0 && !e.destroyed && e.aTarget == null && this._level.game.infection.mobTpWithNeighbourRange.isActive) {
                        var value5: Float;
                        if (e == null) {
                            value5 = 99999.0;
                        } else {
                            var value6: Float;
                            if (e == null) {
                                value6 = 99999.0;
                            } else {
                                var value7: Float;
                                value7 = this.cx + this.xr - (e.cx + e.xr);
                                var value8: Float;
                                value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                value6 = value7 * value7 + value8 * value8;
                            }
                            value5 = Math.sqrt(value6);
                        }
                        flag4 = value5 < this._level.game.infection.mobTpWithNeighbourRange.value;
                    } else {
                        flag4 = false;
                    }
                    if (flag4) {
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
        var dir: Int;
        if (this.etTarget.cx > this.cx) {
            dir = 1;
        } else {
            if (this.cx > this.etTarget.cx) {
                dir = -1;
            } else {
                dir = this.dir;
            }
        }
        var dir2: Int = (dir < 0 ? -1 : 1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.setPosCase(this.etTarget.cx, this.etTarget.cy, null, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_tp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.interruptRunningEliteSkills();
    }

    public function eliteTeleportAi(): Void {
        var this2: en.Mob = this;
        if (super.get_pf() == null || this.aTarget == null || this.aTarget.get_pf() == null) {
            return;
        }
        var flag: Bool;
        if (this.canTeleportNow() && !this.get_flying() && super.get_pf() != this.aTarget.get_pf()) {
            var aTarget: Entity = this.aTarget;
            var value: Float;
            if (aTarget == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 40.0;
        } else {
            flag = false;
        }
        if (flag && this.eTeleport.isReady() && !this.cd._hasSetF(325058560, 0.3 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(111149056)) {
            var pfCells: Array<Int> = ([] : Array<Int>);
            var pf: Platform = this.aTarget.get_pf();
            var x: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (x.hasNext()) {
                var x2: Int;
                x2 = x.next();
                pfCells.push(x2);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all = dh.all[i];
                    all.score += (cast(dh.all[i].item, Int) == this2.aTarget.cx ? -10.0 : 0.0);
                }
            }
            for (i2 in 0...dh.elementsCount) {
                if (!dh.all[i2].out) {
                    var n: Int;
                    n = (cast(dh.all[i2].item, Int) : Int) - this2.aTarget.cx;
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = dh.all[i2];
                    all2.score += ((n < 0 ? -n : n) < 3 ? -5.0 : 0.0);
                }
            }
            for (i3 in 0...dh.elementsCount) {
                if (!dh.all[i3].out) {
                    var item: Int;
                    item = cast(dh.all[i3].item, Int);
                    var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all3 = dh.all[i3];
                    all3.score += (this2.aTarget.dir == -1 && this2.aTarget.cx < item || this2.aTarget.dir == 1 && item < this2.aTarget.cx ? 3.0 : 0.0);
                }
            }
            for (i4 in 0...dh.elementsCount) {
                if (!dh.all[i4].out) {
                    var n2: Int;
                    n2 = (cast(dh.all[i4].item, Int) : Int) - this2.aTarget.cx;
                    var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all4 = dh.all[i4];
                    all4.score += -(n2 < 0 ? -n2 : n2);
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                if (this.etTarget == null) {
                    this.etTarget = new tool.CPoint(0, 0);
                }
                var etTarget: tool.CPoint;
                etTarget = this.etTarget;
                var walkY2: Int;
                walkY2 = this.aTarget.get_pf().walkY;
                etTarget.cx = cast(x1, Int);
                etTarget.cy = walkY2;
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
        var flag: Bool;
        if (this.canTeleportNow() && !this.get_flying()) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && !this.aiLocked() && !this.moveBlocked() && this.aTarget.canBeDetected() && super.get_pf() != this.aTarget.get_pf()) {
            var aTarget: Entity = this.aTarget;
            var value: Float;
            if (aTarget == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag2 = value <= 30.0;
        } else {
            flag2 = false;
        }
        if (flag2 && this.aggrTeleport.isReady() && !this.cd._hasSetF(318767104, 0.45 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(320864256)) {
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
            for (i in 0...dhElementsCount) {
                if (!dh.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all = dh.all[i];
                    var score: Float;
                    score = all.score;
                    var gameCd: Cooldown;
                    gameCd = (this : Mob)._level.game.cd;
                    var levelMap: LevelMap;
                    levelMap = ((this : Mob)._level == null ? null : (this : Mob)._level.map);
                    var n: Int;
                    n = 83886080 | (cast(dh.all[i].item, Int) + (this : Mob).aTarget.get_pf().walkY * levelMap.wid & 4194303);
                    all.score = score + (gameCd.fastCheck.exists(n) ? -20.0 : 0.0);
                }
            }
            for (i2 in 0...dh.elementsCount) {
                if (!dh.all[i2].out) {
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = dh.all[i2];
                    all2.score += (cast(dh.all[i2].item, Int) == (this : Mob).aTarget.cx ? -10.0 : 0.0);
                }
            }
            for (i3 in 0...dh.elementsCount) {
                if (!dh.all[i3].out) {
                    var n2: Int;
                    n2 = (cast(dh.all[i3].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all3 = dh.all[i3];
                    all3.score += ((n2 < 0 ? -n2 : n2) < 3 ? -5.0 : 0.0);
                }
            }
            for (i4 in 0...dh.elementsCount) {
                if (!dh.all[i4].out) {
                    var item: Int;
                    item = cast(dh.all[i4].item, Int);
                    var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all4 = dh.all[i4];
                    all4.score += ((this : Mob).aTarget.dir == -1 && (this : Mob).aTarget.cx < item || (this : Mob).aTarget.dir == 1 && item < (this : Mob).aTarget.cx ? 3.0 : 0.0);
                }
            }
            for (i5 in 0...dh.elementsCount) {
                if (!dh.all[i5].out) {
                    var n3: Int;
                    n3 = (cast(dh.all[i5].item, Int) : Int) - (this : Mob).aTarget.cx;
                    var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all5 = dh.all[i5];
                    all5.score += -(n3 < 0 ? -n3 : n3);
                }
            }
            var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x1 != null) {
                if (this.btTarget == null) {
                    this.btTarget = new tool.CPoint(0, 0);
                }
                var btTarget: tool.CPoint;
                btTarget = this.btTarget;
                var walkY2: Int;
                walkY2 = this.aTarget.get_pf().walkY;
                btTarget.cx = cast(x1, Int);
                btTarget.cy = walkY2;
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
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.8;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(7379394, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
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
        var value: Float = ((this : en.Mob).sprScaleX + (this : en.Mob).sprScaleY) * 0.5;
        (this : en.Mob).sprScaleX = (this : en.Mob).sprScaleY = value + 0.25;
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
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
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
            var flag: Bool;
            if (nearestDoor != null) {
                var value: Float;
                if (door == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (this.cx + this.xr) * 24.0;
                    var value3: Float;
                    value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value4: Float;
                    value4 = (door.cx + door.xr) * 24.0;
                    var value5: Float;
                    value5 = (door.cy + door.yr) * 24.0 - door.hei * 0.5;
                    value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
                }
                var value6: Float;
                if (nearestDoor == null) {
                    value6 = 99999.0;
                } else {
                    var value7: Float;
                    value7 = (this.cx + this.xr) * 24.0;
                    var value8: Float;
                    value8 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value9: Float;
                    value9 = (nearestDoor.cx + nearestDoor.xr) * 24.0;
                    var value10: Float;
                    value10 = (nearestDoor.cy + nearestDoor.yr) * 24.0 - nearestDoor.hei * 0.5;
                    value6 = Math.sqrt((value7 - value9) * (value7 - value9) + (value8 - value10) * (value8 - value10));
                }
                flag = value < value6;
            } else {
                flag = true;
            }
            if (flag) {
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
        var flag: Bool;
        if (e.cy >= this.cy - 2 && e.cy <= this.cy + 1) {
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= d;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var seeThroughOneWays: Bool = this.seeThroughOneWays(e);
            var hasColl: Bool;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = this.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var n: Int;
                n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (seeThroughOneWays) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rtIndex = n2 - 1;
                                        flag3 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if (seeThroughOneWays) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                    if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n3, n4 + 1)) {
                                            var rtIndex = n4 - 1;
                                            flag6 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag2 = false;
                    } else {
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag8: Bool;
                        flag8 = n13 > n14;
                        if (flag8) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var n17: Int;
                        n17 = n7 - n5;
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        var n20: Int = (n18 < 0 ? -n18 : n18);
                        n19 = Math.floor(n20);
                        var n21: Int;
                        n21 = Math.floor(n17 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap;
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var levelMap9: LevelMap;
                                var flag10: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (seeThroughOneWays) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag10 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var n25: Int;
                                    n25 = n22 + i * levelMap10.wid;
                                    if (n25 >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n25];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var n26: Int;
                                n26 = n21 - n19;
                                n21 = n26;
                                if (n26 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        } else {
                            var n27: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap;
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var levelMap12: LevelMap;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (seeThroughOneWays) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var n28: Int;
                                    n28 = i2 + n22 * levelMap13.wid;
                                    if (n28 >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n28];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n21 - n19;
                                n21 = n29;
                                if (n29 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag2 = flag9;
                    }
                } else {
                    var n30: Int;
                    n30 = n;
                    var n31: Int;
                    n31 = n2;
                    var n32: Int;
                    n32 = n3;
                    var n33: Int;
                    n33 = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    if (seeThroughOneWays) {
                        isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                    } else {
                        isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                    }
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag2 = false;
                    } else {
                        var n34: Int;
                        n34 = n4 - n2;
                        var n35: Int;
                        n35 = n3 - n;
                        var n36: Int;
                        n36 = (n34 < 0 ? -n34 : n34);
                        var n37: Int;
                        n37 = (n35 < 0 ? -n35 : n35);
                        var flag14: Bool;
                        flag14 = n36 > n37;
                        if (flag14) {
                            n30 = n2;
                            n31 = n;
                            n32 = n4;
                            n33 = n3;
                        }
                        if (n32 < n30) {
                            var n38: Int;
                            n38 = n30;
                            n30 = n32;
                            n32 = n38;
                            var n39: Int;
                            n39 = n31;
                            n31 = n33;
                            n33 = n39;
                        }
                        var n40: Int;
                        n40 = n32 - n30;
                        var n41: Int;
                        n41 = n33 - n31;
                        var n42: Int;
                        var n43: Int = (n41 < 0 ? -n41 : n41);
                        n42 = Math.floor(n43);
                        var n44: Int;
                        n44 = Math.floor(n40 / 2.0);
                        var n45: Int;
                        n45 = n31;
                        var n46: Int;
                        n46 = (n31 < n33 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            var n47: Int;
                            for (i3 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                    flag15 = false;
                                    break;
                                }
                                var n48: Int;
                                n48 = n44 - n42;
                                n44 = n48;
                                if (n48 < 0) {
                                    n45 += n46;
                                    n44 += n40;
                                }
                            }
                        } else {
                            var n49: Int;
                            for (i4 in n30...(n32 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                    flag15 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n44 - n42;
                                n44 = n50;
                                if (n50 < 0) {
                                    n45 += n46;
                                    n44 += n40;
                                }
                            }
                        }
                        flag2 = flag15;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        var levelMap14: LevelMap;
        if (flag2) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            return !(levelMap14.hasColl(eCx2, eCy2));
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
            var team: tool.Team = this._team;
            o = team.opponentsIterator.reset(team);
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
                var value: Float;
                if (o1E == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (o1E == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (o1E.cx + o1E.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (o1E.cy + o1E.yr - 0.020833333333333332 * o1E.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (this.threatDistanceAttack >= value && o1.e.canBeDetected()) {
                    this.setAttackTarget(o1.e);
                    break;
                }
            }
        }
    }

    public override function canBeDetected(): Bool {
        var flag: Bool;
        if (super.canBeDetected() && !this.hidden) {
            flag = this.cd != null && this.cd.fastCheck.exists(46137344);
        } else {
            return false;
        }
        return !flag;
    }

    public function canBeRevealedBy(h: en.Hero): Bool {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var flag: Bool;
        var value4: Float;
        var value5: Float;
        var value6: Float;
        if (h.canBeDetected()) {
            if (h.get_pf() == super.get_pf()) {
                if (h == null) {
                    value = 99999.0;
                } else {
                    value2 = this.cx + this.xr - (h.cx + h.xr);
                    value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    value = value2 * value2 + value3 * value3;
                }
                flag = value <= 81.0;
            } else {
                flag = false;
            }
        } else {
            return false;
        }
        if (!flag) {
            if (h == null) {
                value4 = 99999.0;
            } else {
                value5 = this.cx + this.xr - (h.cx + h.xr);
                value6 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                value4 = value5 * value5 + value6 * value6;
            }
        } else {
            return true;
        }
        return value4 <= 25.0;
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
            var flag: Bool;
            if (this._level.game.user.br_hasAggressiveMobs() && this.nemesisTarget == null && this.aTarget != null && this._team == this._level.teamMob && this._level.game.hero != null) {
                var gameHero: en.Hero = this._level.game.hero;
                flag = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag && this._level.game.hero.canBeDetected()) {
                var gameHero2: en.Hero = this._level.game.hero;
                var value: Float;
                if (gameHero2 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (gameHero2 == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                        var value4: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag2 = value <= 9.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.setNemesisTarget(this._level.game.hero);
            }
            var flag3: Bool;
            if (this.aTarget != this.nemesisTarget && this.nemesisTarget != null) {
                var nemesisTarget: Entity = this.nemesisTarget;
                flag3 = nemesisTarget.life > 0 && !nemesisTarget.destroyed;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                if (!this.nemesisTarget.canBeDetected()) {
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    flag4 = this._infos.genTags & 1 << 2 != 0;
                } else {
                    flag4 = true;
                }
            } else {
                flag4 = false;
            }
            if (flag4) {
                this.setNemesisTarget(this.nemesisTarget);
            }
            if (this.elite) {
                this.setAffectS(49, 1.0);
            }
        }
        if (!this.destroyed && !this.isUnconscious()) {
            if (this.delayedVolte != null) {
                if (!this.aiLocked()) {
                    var delayedVolte: { var dir: Int; var tf: Int; };
                    delayedVolte = this.delayedVolte;
                    delayedVolte.tf--;
                    if (this.delayedVolte.tf <= 0) {
                        var dir2: Int = (this.delayedVolte.dir >= 0 ? 1 : -1);
                        if (this.onDirChange != null && this.dir != dir2) {
                            this.onDirChange(dir2);
                        }
                        @:bypassAccessor this.dir = dir2;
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
                    var flag5: Bool;
                    if (this.elite) {
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        flag5 = this._infos.genTags & 1 << 7 == 0;
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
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
        var flag6: Bool;
        if (this.affects[15].length > 0) {
            flag6 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag6 = false;
        }
        if (flag6 && !this.cd.fastCheck.exists(331350016)) {
            var cd2: tool.Cooldown = this.cd;
            var ctlRate = this.cd;
            cd2._setF(331350016, (0.3 + Math.random() * 0.5) * ctlRate.baseFps, false);
            super.recoil(this.dir * (1.0 + Math.random()));
        }
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var hasColl: Bool;
        if (this._infos.genTags & 1 << 2 == 0 && this.collisionMode != CollisionMode.None && this.collisionMode != CollisionMode.IgnoreWalls) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx3: Int = this.cx;
            var cy2: Int = this.cy;
            hasColl = levelMap.hasColl(cx3, cy2);
        } else {
            hasColl = false;
        }
        if (hasColl && !this.canCrawlThrought(this.cx, this.cy)) {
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
        var flag7: Bool;
        if (this.cd.fastCheck.exists(333447168)) {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            var cx4: Int = this.cx;
            var cy3: Int = this.cy;
            flag7 = !(levelMap2.hasColl(cx4, cy3));
        } else {
            flag7 = false;
        }
        if (flag7) {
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
        var flag8: Bool;
        if (this.get_flying()) {
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            var cx5: Int = this.cx;
            var cy4: Int = this.cy;
            flag8 = !(levelMap3.hasColl(cx5, cy4));
        } else {
            flag8 = false;
        }
        if (flag8) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            lastStablePt.cx = this.cx;
            lastStablePt.cy = this.cy;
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
            var level2: pr.Level = this._level;
            var cx6: Int = this.cx;
            var cy5: Int = this.cy;
            var ctlMap9831 = level2.map;
            var fastAoeAcces: tool.LevelAreaAffect = (cx6 >= 0 && cx6 < ctlMap9831.wid && cy5 >= 0 && cy5 < ctlMap9831.hei ? level2.fastAoeAccess[cx6 + cy5 * level2.map.wid] : null);
            if (fastAoeAcces != null) {
                var level3: pr.Level = this._level;
                var cx7: Int = this.cx;
                var cy6: Int = this.cy;
                var ctlMap10151 = level3.map;
                var fastAoeAcces2: tool.LevelAreaAffect = (cx7 >= 0 && cx7 < ctlMap10151.wid && cy6 >= 0 && cy6 < ctlMap10151.hei ? level3.fastAoeAccess[cx7 + cy6 * level3.map.wid] : null);
                fastAoeAcces2.applyTo(this);
            }
            var level4: pr.Level = this._level;
            var cx8: Int = this.cx;
            var n: Int = this.cy - 1;
            var ctlMap10483 = level4.map;
            var fastAoeAcces3: tool.LevelAreaAffect = (cx8 >= 0 && cx8 < ctlMap10483.wid && n >= 0 && n < ctlMap10483.hei ? level4.fastAoeAccess[cx8 + n * level4.map.wid] : null);
            if (fastAoeAcces3 != null) {
                var level5: pr.Level = this._level;
                var cx9: Int = this.cx;
                var n2: Int = this.cy - 1;
                var ctlMap10821 = level5.map;
                var fastAoeAcces4: tool.LevelAreaAffect = (cx9 >= 0 && cx9 < ctlMap10821.wid && n2 >= 0 && n2 < ctlMap10821.hei ? level5.fastAoeAccess[cx9 + n2 * level5.map.wid] : null);
                fastAoeAcces4.applyTo(this);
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
        for (item in Bresenham.getDisc(cellX, cellY, pawRadius)) {
            var flag: Bool;
            if (self.sightCheckCase(item.x, item.y, (null : Null<Int>))) {
                var levelMap: LevelMap = (self._level == null ? null : self._level.map);
                var x2: Int = item.x;
                var y2: Int = item.y;
                flag = !(levelMap.hasColl(x2, y2));
            } else {
                flag = false;
            }
            var hasColl: Bool;
            if (flag) {
                var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                var x3: Int = item.x;
                var n: Int = item.y - 1;
                var hasColl2: Bool;
                if (!(levelMap2.hasColl(x3, n))) {
                    var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                    var x4: Int = item.x;
                    var n2: Int = item.y + 1;
                    hasColl2 = levelMap3.hasColl(x4, n2);
                } else {
                    hasColl2 = true;
                }
                var hasColl3: Bool;
                if (!hasColl2) {
                    var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
                    var n3: Int = item.x + 1;
                    var y3: Int = item.y;
                    hasColl3 = levelMap4.hasColl(n3, y3);
                } else {
                    hasColl3 = true;
                }
                if (!hasColl3) {
                    var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                    var n4: Int = item.x - 1;
                    var y4: Int = item.y;
                    hasColl = levelMap5.hasColl(n4, y4);
                } else {
                    hasColl = true;
                }
            } else {
                hasColl = false;
            }
            if (hasColl) {
                pts.push(item);
            }
        }
        if (ang == null) {
            ang = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
            var value: Float = Math.PI / 2.0;
            var value2: Float = cast(ang, Float) + Math.random() * value * (Std.random(2) * 2 - 1);
            ang = value2;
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
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var hasColl: Bool;
        var levelMap4: LevelMap;
        var hasColl2: Bool;
        var levelMap5: LevelMap;
        var hasColl3: Bool;
        var flag2: Bool;
        var pts: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
        for (item3 in Bresenham.getDisc(this.cx, this.cy, pawRadius)) {
            if (self.sightCheckCase(item3.x, item3.y, (null : Null<Int>))) {
                if (self._level == null) {
                    levelMap = null;
                } else {
                    levelMap = self._level.map;
                }
                var x2: Int = item3.x;
                var y2: Int = item3.y;
                flag = !(levelMap.hasColl(x2, y2));
            } else {
                flag = false;
            }
            if (!(flag)) {
                hasColl3 = false;
            } else {
                if (self._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = self._level.map;
                }
                var x3: Int = item3.x;
                var n: Int = item3.y - 1;
                if (!(levelMap2.hasColl(x3, n))) {
                    if (self._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = self._level.map;
                    }
                    var x4: Int = item3.x;
                    var n2: Int = item3.y + 1;
                    hasColl = levelMap3.hasColl(x4, n2);
                } else {
                    hasColl = true;
                }
                if (!hasColl) {
                    if (self._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = self._level.map;
                    }
                    var n3: Int = item3.x + 1;
                    var y3: Int = item3.y;
                    hasColl2 = levelMap4.hasColl(n3, y3);
                } else {
                    hasColl2 = true;
                }
                if (!hasColl2) {
                    if (self._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = self._level.map;
                    }
                    var n4: Int = item3.x - 1;
                    var y4: Int = item3.y;
                    hasColl3 = levelMap5.hasColl(n4, y4);
                } else {
                    hasColl3 = true;
                }
            }
            if (hasColl3) {
                pts.push(item3);
            }
        }
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
        for (i in 0...dh.elementsCount) {
            if (!dh.all[i].out) {
                var item: h2d.col.IPoint = dh.all[i].item;
                flag2 = (item.x - self.cx) * (item.x - self.cx) + (item.y - self.cy) * (item.y - self.cy) > pawRadius * pawRadius;
            } else {
                flag2 = false;
            }
            if (flag2) {
                dh.all[i].out = true;
            }
        }
        dh.score(function(element) {
            element;
            return Std.random(11);
        });
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt == null) {
            return new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
        return this.snap(pt);
    }

    public function snap(pt: { var x: Int; var y: Int; }): tool.FPoint {
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var ptX: Int = pt.x;
        var n: Int = pt.y - 1;
        if (levelMap.hasColl(ptX, n)) {
            var n2: Int = pt.x * 24;
            var value: Float = Math.random() * 22.0;
            return new tool.FPoint(n2 + (1.0 + value), pt.y * 24 - this.pawGroundOffset);
        }
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        var ptX2: Int = pt.x;
        var n3: Int = pt.y + 1;
        if (levelMap2.hasColl(ptX2, n3)) {
            var n4: Int = pt.x * 24;
            var value2: Float = Math.random() * 22.0;
            return new tool.FPoint(n4 + (1.0 + value2), (pt.y + 1) * 24 + this.pawGroundOffset);
        }
        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
        var n5: Int = pt.x - 1;
        var ptY: Int = pt.y;
        if (levelMap3.hasColl(n5, ptY)) {
            var value3: Float = pt.x * 24 - this.pawGroundOffset;
            var n6: Int = pt.y * 24;
            var value4: Float = Math.random() * 22.0;
            return new tool.FPoint(value3, n6 + (1.0 + value4));
        }
        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
        var n7: Int = pt.x + 1;
        var ptY2: Int = pt.y;
        if (levelMap4.hasColl(n7, ptY2)) {
            var value5: Float = (pt.x + 1) * 24 + this.pawGroundOffset;
            var n8: Int = pt.y * 24;
            var value6: Float = Math.random() * 22.0;
            return new tool.FPoint(value5, n8 + (1.0 + value6));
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
