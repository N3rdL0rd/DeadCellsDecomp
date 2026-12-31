// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Delayer;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class Dooku extends en.mob.Boss implements en.interfaces.BossRushEntity {
    @:generated public static var __eclids: Array<Int> = [35699, 44161, 32068, 38538];

    public var manager: en.DookuManager;
    @:s public var started: Bool = false;
    @:s public var tcx: Int;
    @:s public var tcy: Int;
    public var roomMiddle: tool.CPoint;
    @:s public var lockedDir: Int;
    @:s public var shootGrid: Array<Bool>;
    @:s public var shootGridWid: Int;
    @:s public var shootGridHei: Int;
    public var shootGridPatterns: RandDeck<en.mob.boss.Dooku.Pattern>;
    public var startWithOffset: Bool = false;
    @:s public var battleZoneWid: Int;
    @:s public var battleZoneLeftX: Null<Float>;
    @:s public var battleZoneGroundY: Null<Float>;
    @:s public var magmaBall: Array<Bool>;
    @:s public var magmaBallWid: Int;
    @:s public var magmaBallHei: Int;
    public var magmaBallPatterns: RandDeck<en.mob.boss.Dooku.Pattern>;
    public var grabbedHero: en.Hero = null;
    public var grabAtkFx: HParticle = null;
    public var shootAngInf: Rows.MobSkillRow;
    @:s public var curAction: en.mob.boss.DookuAction = en.mob.boss.DookuAction.Idle;
    @:s public var nextAnticipatedAttack: en.mob.boss.DookuAction;
    @:s public var forcedNextAttack: en.mob.boss.DookuAction;
    public var phaseActions: Array<RandDeck<en.mob.boss.DookuAction>>;
    public var lastAction: en.mob.boss.DookuAction;
    public var speedMultiplier: Float;
    public var levelUptauntsBourvil: Array<String>;
    public var levelUptauntsDooku: Array<String>;
    public var levelUptaunts: Array<String>;
    public var inCombatTauntsBourvil: Array<String>;
    public var inCombatTauntsDooku: Array<String>;
    public var inCombatTaunts: Array<String>;
    public var hitByCatTaunts: Array<String>;
    public var playerUseBatVolleyTaunts: Array<String>;
    public var hitVampireKillerAsBourvilTaunts: Array<String>;
    public var hitVampireKillerAsAnyTaunts: Array<String>;
    public var deathTauntsBourvil: Array<String>;
    public var deathTauntsAlucard: Array<String>;
    public var scarf: tool.ScarfSegment.ScarfManager;
    public var sbDookuFx: HSpriteBatch;
    public var sbDookuFxAdd: HSpriteBatch;
    public var atkFx: HParticle = null;
    public var grabFxAlpha: Tween;
    @:s public var bossRushModifiers: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        if (lvl.game.isBossRush()) {
            dmgTier = Cdb.getMobTier("TopClockTower", lvl.game.user.br_numActivated());
            lifeTier = Cdb.getMobTier("TopClockTower", lvl.game.user.br_numActivated(), true);
        }
        super(lvl, x, y, "Dooku", dmgTier, lifeTier);
        this.hei = 111.60000000000001;
        this.radius = 36.0;
        super.setAffectResist(15, 0.66);
        super.setAffectResist(23, 0.7);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 0.8);
        super.setAffectResist(89, 0.45);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.25);
        super.setAffectResist(91, 0.35);
        super.setAffectResist(9, 1.0);
        this.lootDropDelay = 0.8;
        this.bossLevel = 1;
        this.tcx = this.tcy = -1;
        this.offsetCamY = -96;
        this.useRectHitbox = true;
        this.allowHitOverlapAnims = false;
        this.disableDeathSplatter = true;
        this.bossRushModifiers = { enabled: false, lockMul: 0.0, batSpeedMul: 3.0, projectileTags: [7], magmaBallCd: 0.0, magmaBallSpeed: 0.0, magmaBallDelay: 0.0, fireBallAdditionalDelay: 0.4 };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.Dooku {
        var e: en.mob.boss.Dooku = new en.mob.boss.Dooku(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        this.speedMultiplier = 0.75;
        super.init();
        if (this.manager == null) {
            this.manager = (pr.Level.inlineL41(this._level.entitiesByClass, 23126) : Array<en.DookuManager>)[0];
        }
        this._level.fx.gravityFactor = 1.0;
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var middleM: Marker = roomAt.getMarker("CustomSpot", "middle", false);
        if (middleM != null) {
            this.roomMiddle = new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + middleM.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + middleM.cy);
        }
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.8, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.45, cond: null });
        if (this.phaseActions == null) {
            this.phaseActions = ([] : Array<RandDeck<en.mob.boss.DookuAction>>);
            var phase1Action: RandDeck<en.mob.boss.DookuAction> = new RandDeck(null);
            phase1Action.push(en.mob.boss.DookuAction.ShootGrid);
            phase1Action.push(en.mob.boss.DookuAction.MagmaBall);
            phase1Action.push(en.mob.boss.DookuAction.Cc);
            phase1Action.shuffle();
            this.phaseActions.push(phase1Action);
            var phase2Action: RandDeck<en.mob.boss.DookuAction> = new RandDeck(null);
            phase2Action.push(en.mob.boss.DookuAction.MagmaBall);
            phase2Action.push(en.mob.boss.DookuAction.Cc);
            phase2Action.push(en.mob.boss.DookuAction.Grab);
            phase2Action.push(en.mob.boss.DookuAction.ShootAng);
            phase2Action.shuffle();
            this.phaseActions.push(phase2Action);
            var phase3Action: RandDeck<en.mob.boss.DookuAction> = new RandDeck(null);
            phase3Action.push(en.mob.boss.DookuAction.MagmaBall);
            phase3Action.push(en.mob.boss.DookuAction.Cc);
            phase3Action.push(en.mob.boss.DookuAction.Grab);
            phase3Action.push(en.mob.boss.DookuAction.ShootAng);
            phase3Action.push(en.mob.boss.DookuAction.GroundPillar);
            phase3Action.shuffle();
            this.phaseActions.push(phase3Action);
        }
        this.resetPatterns();
        this.initPatterns("shootGrid", 2, this.shootGridPatterns);
        this.initPatterns("magmaBall", 1, this.magmaBallPatterns);
        var roomAt2: Room;
        if (this._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
        }
        var battleZone: Marker = roomAt2.getMarker("CustomSpot", "battleZone", false);
        if (battleZone != null) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(180355072, 99999.0 * this.cd.baseFps, false);
            this.battleZoneWid = battleZone.width;
            var roomAt3: Room;
            if (this._level == null) {
                roomAt3 = null;
            } else {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
            }
            this.battleZoneLeftX = (roomAt3.x + battleZone.cx : Float);
            var roomAt4: Room;
            if (this._level == null) {
                roomAt4 = null;
            } else {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
            }
            this.battleZoneGroundY = (roomAt4.y + battleZone.cy + battleZone.height - 1 : Float);
        }
        this.levelUptauntsBourvil = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_1 || Dooku phase Up taunt vs Bourvil 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_2 || Dooku phase Up taunt vs Bourvil 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_3 || Dooku phase Up taunt vs Bourvil 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_4 || Dooku phase Up taunt vs Bourvil 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_BOURVIL_5 || Dooku phase Up taunt vs Bourvil 5", null)];
        this.levelUptauntsDooku = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_DOOKU_1 || Dooku phase Up taunt vs Dooku 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_DOOKU_2 || Dooku phase Up taunt vs Dooku 2", null)];
        this.levelUptaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_1 || Dooku taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_2 || Dooku taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_3 || Dooku taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_4 || Dooku taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_5 || Dooku taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_TAUNT_6 || Dooku taunt 6", null)];
        this.inCombatTauntsBourvil = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_1 || Dooku vs bourvil in combat taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_2 || Dooku vs bourvil in combat taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_3 || Dooku vs bourvil in combat taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_4 || Dooku vs bourvil in combat taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_5 || Dooku vs bourvil in combat taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_BOURVIL_TAUNT_6 || Dooku vs bourvil in combat taunt 6", null)];
        this.inCombatTauntsDooku = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_1 || Dooku vs Dooku in combat taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_2 || Dooku vs Dooku in combat taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_3 || Dooku vs Dooku in combat taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_4 || Dooku vs Dooku in combat taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_5 || Dooku vs Dooku in combat taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_DOOKU_TAUNT_6 || Dooku vs Dooku in combat taunt 6", null)];
        this.inCombatTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_1 || Dooku vs any in combat taunt 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_2 || Dooku vs any in combat taunt 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_3 || Dooku vs any in combat taunt 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_4 || Dooku vs any in combat taunt 4", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_5 || Dooku vs any in combat taunt 5", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_COMBAT_TAUNT_6 || Dooku vs any in combat taunt 6", null)];
        this.hitByCatTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_1 || Dooku hit by cat reaction 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_2 || Dooku hit by cat reaction 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_3 || Dooku hit by cat reaction 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_CAT_4 || Dooku hit by cat reaction 4", null)];
        this.playerUseBatVolleyTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_1 || Dooku vs hero use bat volley 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_2 || Dooku vs hero use bat volley 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_3 || Dooku vs hero use bat volley 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HERO_USE_BAT_4 || Dooku vs hero use bat volley 4", null)];
        this.hitVampireKillerAsBourvilTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_1 || Dooku hit by vampire killer as bourvil 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_2 || Dooku hit by vampire killer as bourvil 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_3 || Dooku hit by vampire killer as bourvil 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_BOURVIL_4 || Dooku hit by vampire killer as bourvil 4", null)];
        this.hitVampireKillerAsAnyTaunts = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_1 || Dooku hit by vampire killer as any 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_2 || Dooku hit by vampire killer as any 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_3 || Dooku hit by vampire killer as any 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_HIT_VK_4 || Dooku hit by vampire killer as any 4", null)];
        this.deathTauntsBourvil = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_1 || Dooku kill bourvil 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_2 || Dooku kill bourvil 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_3 || Dooku kill bourvil 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_BOURVIL_DEATH_4 || Dooku kill bourvil 4", null)];
        this.deathTauntsAlucard = [GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_1 || Dooku kill ALUCARD 1", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_2 || Dooku kill ALUCARD 2", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_3 || Dooku kill ALUCARD 3", null), GetText.inlineL113(Lang.t, "DLCP_DOOKU_ALUCARD_DEATH_4 || Dooku kill ALUCARD 4", null)];
        this.lastAction = en.mob.boss.DookuAction.Teleport;
        this.nextAnticipatedAttack = en.mob.boss.DookuAction.ShootGrid;
        this.defeatAchievement = EAchievement.FIGHT_BEAT_DOOKU;
        if (this._level.game.isBossRush()) {
            var id2: String = (this._level.game.bossRush.currentBossRushData.bossData : Data.BossRush_bosses).boss.id;
            if (id2 == "DookuBeast") {
                this.destroy();
            } else {
                this._level.game.bossRush.registerBoss(this);
            }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_016.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_017.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_018.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_text_019.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DookuHumanoid.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DookuHumanoid0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("DookuHumanoid", "default", null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> true);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        if (this.sbDookuFx != null) {
            var sbDookuFx: HSpriteBatch = this.sbDookuFx;
            if (sbDookuFx != null && sbDookuFx.parent != null) {
                sbDookuFx.parent.removeChild(sbDookuFx);
            }
        }
        if (this.sbDookuFxAdd != null) {
            var sbDookuFxAdd: HSpriteBatch = this.sbDookuFxAdd;
            if (sbDookuFxAdd != null && sbDookuFxAdd.parent != null) {
                sbDookuFxAdd.parent.removeChild(sbDookuFxAdd);
            }
        }
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        if (fxDooku != null) {
            if (fxDooku.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbDookuFx = new HSpriteBatch(fxDooku.pages[0], null);
            this.sbDookuFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbDookuFx, Const.DP_FOREGROUND_FX);
            if (fxDooku.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbDookuFxAdd = new HSpriteBatch(fxDooku.pages[0], null);
            this.sbDookuFxAdd.hasRotationScale = true;
            this.sbDookuFxAdd.blendMode = h2d.BlendMode.Add;
            this._level.scroller.addChildAt(this.sbDookuFxAdd, Const.DP_FOREGROUND_FX);
        }
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/DookuHumanoid_tracks.json", hxd.res.Resource); }));
        this.initScarf();
        if (!this.started) {
            this.visible = false;
            this.spr.set_visible(false);
            this.setAffectS(21, 99999.0);
            this.setAffectS(18, 99999.0);
            this.setAffectS(5, 99999.0);
            this.ignoreDetection = true;
        }
    }

    public function initScarf(): Void {
        if (this.scarf != null) {
            this.scarf.dispose();
        }
        this.scarf = tool.ScarfSegment.ScarfManager.create(this, "DookuScarf");
        for (s in this.scarf.scarfs) {
            for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                var segSpr: HSpriteBE;
                segSpr = seg.spr;
                var pivot: SpritePivot;
                pivot = segSpr.pivot;
                pivot.centerFactorX = 0.2;
                pivot.centerFactorY = 0.5;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                segSpr.updateTile();
            }
        }
    }

    public override function setReady(): Void {
        super.setReady();
        this.started = true;
    }

    public override function onBossLevelUp(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(180355072, 2.0 * this.cd.baseFps, false);
        this.interruptSkills();
        this.levelUptaunt();
        this.delayer.addS("onLevelUp", function() {
        if (this.curAction != en.mob.boss.DookuAction.BatVolley) {
            this.forcedNextAttack = en.mob.boss.DookuAction.Teleport;
            this.nextAnticipatedAttack = en.mob.boss.DookuAction.BatVolley;
        }
        this.resetAction();
    }, 1.1);
    }

    public override function postDeserialize(): Void {
        super.postDeserialize();
        if (!this.started) {
            return;
        }
        this.forcedNextAttack = null;
        this.nextAnticipatedAttack = null;
        this.interruptSkills();
        this.resetAction();
    }

    public override function getDamageReduction(ad: tool.atk.AttackData): Float {
        var flag: Bool;
        if (this.curAction != en.mob.boss.DookuAction.BatVolley) {
            var oldSkill: OldSkill = super.getOldSkill("batVolley");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "batVolley";
            }
            flag = Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF > 0.0;
        } else {
            flag = true;
        }
        if (!flag && !this.delayer.hasId("shootBat")) {
            return super.getDamageReduction(ad);
        }
        return 0.2;
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1629487104, 99999.0 * this.cd.baseFps, false);
        super.tryToPreventDeath(a, prevLife);
        this.tw.terminate_(function(): Dynamic {
            return this.spr.alpha;
        }, function(_setV: Dynamic): Void {
            this.spr.alpha = cast(_setV, Float);
        }, false);
        this.life = 1;
        this._level.viewport.track(this, null);
        if (this.manager != null) {
            this.manager.noDamage = this._level.game.hero.shouldGetFlawlessAchievement();
        }
        if (this.grabFxAlpha != null) {
            this.grabFxAlpha.endWithoutCallbacks();
        }
        if (this.grabAtkFx != null) {
            this.grabAtkFx.kill();
        }
        super.lockAiS(99999.0);
        super.closeSay();
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(180355072, 99999.0 * this.cd.baseFps, false);
        this.delayer.cancelById("onLevelUp");
        this.delayer.cancelById("shootExploBall");
        for (i in 0...((cast(this.shootAngInf.props.count, Int) : Int) * 2)) {
            this.delayer.cancelById("shootExploBall" + i);
        }
        this.spr.get_anim().stopWithoutStateAnims(null, null);
        if (this.grabbedHero != null) {
            this.grabbedHero.unlockControls();
            this.grabbedHero.removeAllAffects(80);
            this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
            this.grabbedHero = null;
        }
        this.delayer.cancelEverything();
        this.cd.cdList = new Array();
        this.forcedNextAttack = null;
        this.nextAnticipatedAttack = null;
        super.cleanDOT();
        super.cancelVelocities();
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.removeAllAffects(10);
        super.removeAllAffects(133);
        this.setAffectS(5, 99999.0);
        var gameHero2: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero2 == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (gameHero2 == null) {
                value2 = 99999.0;
            } else {
                var rpHalf = 0.020833333333333332;
                var value3: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var value4: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero2.cy + gameHero2.yr - rpHalf * gameHero2.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value <= 5.0) {
            var gameHero: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            gameHero3.bump((gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)) * (1.0 + Math.random() * 0.19999999999999996), -(0.2 + Math.random() * 0.3), null);
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void { Audio.ME.stopMusic(1.5); }, 0, null);
        gc.cm.__add(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_dracula_death.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 0, null);
        gc.cm.__add(function(): Void {
            this.spr.get_anim().play("death", null, null).stopOnLastFrame().onEnd(() -> gc.cm.signal("next1"));
        }, 0, null);
        gc.cm.__add(function(): Void {
        }, 0, "next1");
        gc.cm.__add(function(): Void { FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16777215, 432.0, cast 4, cast 1, null); }, 0, null);
        gc.cm.__add(function(): Void { this._level.fx.playDookuAnim(this.sbDookuFx, "fxDookuDeath", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 400.79999999999995, this.dir, false, 1.0, cast 1); }, 0, null);
        gc.cm.__add(function(): Void {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.spr.alpha; }, function(rpValue: Dynamic): Void { this.spr.alpha = cast(rpValue, Float); }, cast 1, 0.0, null, 800.0);
            _tween.end(() -> gc.cm.signal("next2"));
        }, 0, null);
        gc.cm.__add(function(): Void {
        }, 0, "next2");
        gc.cm.__add(function(): Void { this.spr.alpha = 0.0; }, 0, null);
        gc.cm.__add(function(): Void { this.spr.set_visible(false); }, 0, null);
        gc.cm.__add(function(): Void { this.visible = false; }, 0, null);
        gc.cm.__add(function(): Void {
        }, 1000, null);
        gc.cm.__add(function(): Void { this.kill(); }, 0, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                e.openAndUnlock(-(e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)));
            }
        } else {
            var managerCd: tool.Cooldown = this.manager.cd;
            managerCd._setF(1671430144, 14.5 * this.manager.cd.baseFps, false);
            var managerCd2: tool.Cooldown = this.manager.cd;
            managerCd2._setF(1673527296, 9.3 * this.manager.cd.baseFps, false);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this._level.game.delayer.addS(null, function() {
        if (this._level.viewport.tracked != this._level.game.hero) {
            this._level.viewport.track(this._level.game.hero, null);
        }
    }, 1.0);
        super.giveAchievements();
    }

    public override function get_headX(): Float {
        return super.get_headX();
    }

    public override function get_headY(): Float {
        return super.get_headY();
    }

    public function get_handTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("thumb3Left");
        }
        return null;
    }

    public function get_handX(): Float {
        var pivotXToGlobal: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        return pivotXToGlobal + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
    }

    public function get_handY(): Float {
        var pivotYToGlobal: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        return pivotYToGlobal + (this.get_handTracks() : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
    }

    public function levelUptaunt(): Void {
        var taunt: String;
        if (!this._level.game.hero.hasSkin(null, "RichterROB") && !this._level.game.hero.hasSkin(null, "Simon") && !this._level.game.hero.hasSkin(null, "Trevor")) {
            if (this._level.game.hero.hasSkin("beheadedDooku", null)) {
                var rtMotionLast291 = this.levelUptauntsDooku.length - 1;
                taunt = this.levelUptauntsDooku[Std.random(rtMotionLast291 + 1)];
            } else {
                var rtMotionLast405 = this.levelUptaunts.length - 1;
                taunt = this.levelUptaunts[Std.random(rtMotionLast405 + 1)];
            }
        } else {
            var rtMotionLast515 = this.levelUptauntsBourvil.length - 1;
            taunt = this.levelUptauntsBourvil[Std.random(rtMotionLast515 + 1)];
        }
        this.sayTaunt(taunt, 5, 8);
    }

    public function sayCombatTaunt(): Void {
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (!this.cd._hasSetF(1675624448, 18.0 * this.cd.baseFps, false)) {
            var taunt: String;
            if (!this._level.game.hero.hasSkin(null, "RichterROB") && !this._level.game.hero.hasSkin(null, "Simon") && !this._level.game.hero.hasSkin(null, "Trevor")) {
                if (this._level.game.hero.hasSkin("beheadedDooku", null)) {
                    taunt = this.inCombatTauntsDooku[Std.random(this.inCombatTauntsDooku.length - 1 + 1)];
                } else {
                    taunt = this.inCombatTaunts[Std.random(this.inCombatTaunts.length - 1 + 1)];
                }
            } else {
                taunt = this.inCombatTauntsBourvil[Std.random(this.inCombatTauntsBourvil.length - 1 + 1)];
            }
            this.sayTaunt(taunt);
        }
    }

    public function deathTaunt(): Void {
        var taunt: String = null;
        if (this._level.game.hero.hasSkin(null, "RichterROB") || this._level.game.hero.hasSkin(null, "Simon") || this._level.game.hero.hasSkin(null, "Trevor")) {
            taunt = this.deathTauntsBourvil[Std.random(this.deathTauntsBourvil.length - 1 + 1)];
        }
        if (this._level.game.hero.hasSkin(null, "Alucard")) {
            taunt = this.deathTauntsAlucard[Std.random(this.deathTauntsAlucard.length - 1 + 1)];
        }
        if (taunt != null) {
            this.sayTaunt(taunt);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var taunt: String;
        var sourceItemKind: tool.InventItemKind;
        var enumParam: String;
        var enumParam2: String;
        var sourceItemKind2: tool.InventItemKind;
        var flag: Bool;
        super.onDamage(a);
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.VampireKiller)) {
            if (!this._level.game.hero.hasSkin(null, "RichterROB") && !this._level.game.hero.hasSkin(null, "Simon") && !this._level.game.hero.hasSkin(null, "Trevor")) {
                var rtMotionLast591 = this.hitVampireKillerAsAnyTaunts.length - 1;
                taunt = this.hitVampireKillerAsAnyTaunts[Std.random(rtMotionLast591 + 1)];
            } else {
                var rtMotionLast723 = this.hitVampireKillerAsBourvilTaunts.length - 1;
                taunt = this.hitVampireKillerAsBourvilTaunts[Std.random(rtMotionLast723 + 1)];
            }
            if (!this.cd._hasSetF(1677721600, 31.0 * this.cd.baseFps, false)) {
                this.sayTaunt(taunt, 5, 10);
            }
        } else {
            if (a.sourceItem != null) {
                sourceItemKind = a.sourceItem.kind;
                switch (sourceItemKind) {
                    case Weapon(enumParam152):
                        enumParam = enumParam152;
                    case Active(enumParam153):
                        enumParam = enumParam153;
                    case Talisman(enumParam154):
                        enumParam = enumParam154;
                    case BagItem(enumParam155):
                        enumParam = enumParam155;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam156):
                        enumParam = enumParam156;
                    case PreciousLoot(enumParam157):
                        enumParam = enumParam157;
                    case Meta(enumParam158):
                        enumParam = enumParam158;
                    case Perk(enumParam159):
                        enumParam = enumParam159;
                    case Skin(enumParam160):
                        enumParam = enumParam160;
                    case Head(enumParam161):
                        enumParam = enumParam161;
                    case Aspect(enumParam162):
                        enumParam = enumParam162;
                    case BossRushStatueUnlock(enumParam163):
                        enumParam = enumParam163;
                }
                enumParam2 = "SpawnCat";
                if (enumParam != "SpawnCat") {
                    sourceItemKind2 = a.sourceItem.kind;
                    switch (sourceItemKind2) {
                        case Weapon(enumParam164):
                            enumParam2 = enumParam164;
                        case Active(enumParam165):
                            enumParam2 = enumParam165;
                        case Talisman(enumParam166):
                            enumParam2 = enumParam166;
                        case BagItem(enumParam167):
                            enumParam2 = enumParam167;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam168):
                            enumParam2 = enumParam168;
                        case PreciousLoot(enumParam169):
                            enumParam2 = enumParam169;
                        case Meta(enumParam170):
                            enumParam2 = enumParam170;
                        case Perk(enumParam171):
                            enumParam2 = enumParam171;
                        case Skin(enumParam172):
                            enumParam2 = enumParam172;
                        case Head(enumParam173):
                            enumParam2 = enumParam173;
                        case Aspect(enumParam174):
                            enumParam2 = enumParam174;
                        case BossRushStatueUnlock(enumParam175):
                            enumParam2 = enumParam175;
                    }
                    flag = enumParam2 == "CatAttack";
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
                var rtMotionLast3825 = this.hitByCatTaunts.length - 1;
                taunt = this.hitByCatTaunts[Std.random(rtMotionLast3825 + 1)];
                if (!this.cd._hasSetF(1679818752, 31.0 * this.cd.baseFps, false)) {
                    this.sayTaunt(taunt, 5, 10);
                }
            }
        }
    }

    public function onHeroUseSkill(item: String): Void {
        if (this.cd.fastCheck.exists(1031798784)) {
            return;
        }
        if (item == "BatVolley") {
            var rtMotionLast = this.playerUseBatVolleyTaunts.length - 1;
            var taunt: String = this.playerUseBatVolleyTaunts[Std.random(rtMotionLast + 1)];
            if (!this.cd._hasSetF(1681915904, 31.0 * this.cd.baseFps, false)) {
                this.sayTaunt(taunt, 5, 10);
            }
        }
    }

    public function sayTaunt(str: String, minWaitTime: Int = 8, maxWaitTime: Int = 16): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1031798784, (minWaitTime + Std.random(maxWaitTime - minWaitTime + 1)) * cd2.baseFps, false);
        super.closeSay();
        super.say(str, 0, 0, 0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.initCCAttack("cc", "cc1", ["atkALoad", "atkAEnd"], ["fxAtkAload", "fxAtkAEnd"], true);
        this.initCCAttack("cc1", "cc2", ["atkBLoad", "atkBEnd"], ["fxAtkBLoad", "fxAtkBEnd"]);
        this.initCCAttack("cc2", null, ["atkCLoad", "atkCEnd"], ["fxAtkCLoad", "fxAtkCEnd"], true);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shootGrid");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
            var dir3: Int;
            atk.playChargeSfx(null, null);
            this.spr.get_anim().play("atkCoatLoad", null, null).stopOnLastFrame();
            var aTarget: Entity = this.aTarget;
            if (aTarget == null) {
                dir3 = this.dir;
            } else {
                var value2: Float = this.cx + this.xr;
                dir3 = ((aTarget.cx + aTarget.xr) * 24.0 < value2 * 24.0 ? -1 : 1);
            }
            var dir4: Int = (dir3 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
            this.lockedDir = this.dir;
            this.sayCombatTaunt();
            return;
        };
        atk.dynOnExecute = function(rtLiftedArg: Float): Void {
            var dir5: Int = (this.lockedDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir5) {
                this.onDirChange(dir5);
            }
            @:bypassAccessor this.dir = dir5;
            this.spr.get_anim().play("atkCoatLoop", null, null).loop(null);
            var dir: Int = this.dir;
            var shootAng: Float = (dir == -1 ? Math.PI : 0.0);
            var speed: Null<Float> = inf.props.speed;
            var spawnSpeed: Null<Float> = inf.props.delay;
            var delayQ: Null<Float> = spawnSpeed;
            var maxDelay: Float = 0.0;
            for (sx in 0...this.shootGridWid) {
                var anyBullet: Bool = false;
                for (sy in 0...this.shootGridHei) {
                    if((cast this.shootGrid:Array<Bool>)[sx+sy*this.shootGridWid]){
                        anyBullet = true;
                        break;
                    }
                }
                if (!anyBullet) {
                    continue;
                }
                var this2: en.mob.boss.Dooku = this;
                var shootGridWid: Int = this2.shootGridWid;
                var delay:Float = (shootGridWid - 1 - sx) * cast(delayQ, Float);
                if (maxDelay < delay) {
                    maxDelay = delay;
                }
                this.delayer.addS("shootBall", function(): Void {
                    var dir6: Int = (this.lockedDir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir6) {
                        this.onDirChange(dir6);
                    }
                    @:bypassAccessor this.dir = dir6;
                    atk.playReleaseSfx(null, null);
                    for(sy in 0...this.shootGridHei){ if((cast this.shootGrid:Array<Bool>)[sx+sy*this.shootGridWid]){
                            var gameController: tool.Controller.ControllerAccess;
                            gameController = this._level.game.controller;
                            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                                gameController.parent.gc.rumble(0.1, 0.1);
                            }
                            var a: tool.atk.AttackData;
                            a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                            this.addBossRushProjectileAttackTags(a);
                            var color: Int;
                            color = (this.bossRushModifiers.enabled ? 4482815 : 16737860);
                            var b: en.bu.DookuFireBall;
                            b = new en.bu.DookuFireBall(this, a, shootAng, cast(speed, Float), color, this.bossRushModifiers.enabled);
                            b.init();
                            b.dx = this.dir * (cast(speed, Float) / 30.0);
                            b.dy = 0.0;
                            b.initOrigin((this.cx + this.xr) * 24.0 + this.dir * cast(inf.props.x, Float), (this.cy - this.shootGridHei + sy + 1.3) * 24.0);
                            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                            b.maxDist = 840.0;
                            b.tail = en.BulletTail.Line(color, 1.0, null);
                            var bSpr: HSprite;
                            bSpr = b.spr;
                            bSpr.scaleX = 1.0;
                            bSpr.scaleY = 1.0;
                            b.ignoreWalls = true;
                        }
                    }
                }, delay);
            }
            this.delayer.addS("shootBall", function(){
                var value3: Float;
                this.lockAiS(inf.lockAiAfter);
                this.spr.get_anim().play("atkCoatEnd", null, null);
                this.resetAndWait(inf.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, maxDelay + (this.bossRushModifiers.enabled ? this.bossRushModifiers.fireBallAdditionalDelay : 0.0));
        };
        atk.dynOnInterrupt = function(_arg): Void { this.delayer.cancelById("shootBall"); };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("magmaBall");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontCircle(inf1.radius, null, null);
        atk1.dynOnChargeStart = () -> {
            var dir3: Int;
            atk1.playChargeSfx(null, null);
            this.spr.get_anim().play("atkCoatLoad", null, null).stopOnLastFrame();
            var aTarget: Entity = this.aTarget;
            if (aTarget == null) {
                dir3 = this.dir;
            } else {
                var value2: Float = this.cx + this.xr;
                dir3 = ((aTarget.cx + aTarget.xr) * 24.0 < value2 * 24.0 ? -1 : 1);
            }
            var dir4: Int = (dir3 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir4) {
                this.onDirChange(dir4);
            }
            @:bypassAccessor this.dir = dir4;
            this.lockedDir = this.dir;
            this.sayCombatTaunt();
            return;
        };
        atk1.dynOnExecute = (inf) -> {
            this.spr.get_anim().play("atkCoatLoop", null, null).loop(null);
            var dir7: Int = (this.lockedDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir7) {
                this.onDirChange(dir7);
            }
            @:bypassAccessor this.dir = dir7;
            var dir: Int = this.dir;
            var shootAng:Float = dir == -1 ? Math.PI : 0.0;
            var speed: Null<Float> = inf1.props.speed;
            var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
            var spawnSpeed:Null<Float> = bossRushModifiers2.enabled?this.bossRushModifiers.magmaBallDelay:inf1.props.delay;
            var delayQ:Null<Float> = spawnSpeed;
            var maxDelay: Float = 0.0;
            for (sx in 0...this.magmaBallWid) {
                var anyBullet:Bool=false;
                for(sy in 0...this.magmaBallHei){ if((cast this.magmaBall:Array<Bool>)[sx+sy*this.magmaBallWid]){
                        anyBullet = true;
                        break;
                    }
                }
                if (!anyBullet) {
                    continue;
                }
                var this3: en.mob.boss.Dooku = this;
                var magmaBallWid: Int = this3.magmaBallWid;
                var delay:Float = (magmaBallWid - 1 - sx) * cast(delayQ, Float);
                if (maxDelay < delay) {
                    maxDelay = delay;
                }
                this.delayer.addS("shootMagmaBall", function(): Void {
                    var dir8: Int = (this.lockedDir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir8) {
                        this.onDirChange(dir8);
                    }
                    @:bypassAccessor this.dir = dir8;
                    atk1.playReleaseSfx(null, null);
                    for (sy in 0...this.magmaBallHei) {
                        if((cast this.magmaBall:Array<Bool>)[sx+sy*this.magmaBallWid]){
                            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
                            a.addTag(9);
                            this.addBossRushProjectileAttackTags(a);
                            var b: en.bu.DookuMagmaBall = new en.bu.DookuMagmaBall(this, a, shootAng, cast(speed, Float), 14880512);
                            b.init();
                            var bossRushModifiers2: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; };
                            bossRushModifiers2 = this.bossRushModifiers;
                            if (bossRushModifiers2.enabled) {
                                b.spr.adjustColor(cast { hue: (-1.7:Null<Float>) });
                            }
                            b.dx = this.dir * (cast(speed, Float) / 30.0);
                            b.dy = 0.0;
                            b.initOrigin((this.cx + this.xr) * 24.0 + this.dir * cast(inf1.props.x, Float), (this.cy - this.magmaBallHei + sy + 0.8) * 24.0);
                            this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                            b.maxDist = 840.0;
                            b.tail = en.BulletTail.Line(16737860, 1.0, null);
                            var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                                gameController.parent.gc.rumble(0.2, 0.2);
                            }
                            b.ignoreWalls = true;
                            var baseDx: Float = b.dx;
                            var _tween:Tween=this.tw.create_(function():Dynamic{return b.dx;}, function(_setV:Dynamic):Void{b.dx=cast(_setV,Float);},baseDx,cast(this.bossRushModifiers.enabled ? this.bossRushModifiers.magmaBallSpeed : ((inf1.props.max:Null<Float>)),Float)*(baseDx>0?1:baseDx<0?-1:0),null,cast(inf1.props.duration,Float)*1000.0);
                            b.speedTween = _tween;
                        }
                    }
                }, delay);
            }
            var waitTime: Float = inf1.lockAiAfter;
            var bossRushModifiers3: { var batSpeedMul: Float; var enabled: Bool; var fireBallAdditionalDelay: Float; var lockMul: Float; var magmaBallCd: Float; var magmaBallDelay: Float; var magmaBallSpeed: Float; var projectileTags: Array<Int>; } = this.bossRushModifiers;
            if (bossRushModifiers3.enabled) {
                var bossRushModifiersMagmaBallCd: Float = this.bossRushModifiers.magmaBallCd;
                if (bossRushModifiersMagmaBallCd > 0.0) {
                    waitTime = this.bossRushModifiers.magmaBallCd;
                }
            }
            this.delayer.addS("shootMagmaBall", function(): Void {
                this.lockAiS(waitTime);
                this.spr.get_anim().play("atkCoatEnd", null, null);
                this.resetAndWait(waitTime*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, maxDelay);
            return;
        };
        atk1.dynOnInterrupt = function(_arg): Void { this.delayer.cancelById("shootMagmaBall"); };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("batVolley");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, null, null);
        var propsCount2: Int = cast(inf2.props.count, Int);
        var list: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            list[propsCount2 - 1] = cast(null, Int);
        }
        var spawnOrder: Array<Int> = list;
        var i:Int=0; var propsCount=inf2.props.count;
        while(i<cast(propsCount,Int)){var j=i++;
            spawnOrder[j]=j;
        }
        atk2.dynOnChargeStart = () -> {
            atk2.playChargeSfx(null, null);
            this.spr.get_anim().play("atkBatVolleyLoad", null, null).play("atkBatVolleyLoop", 99999, true);
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            @:bypassAccessor this.dir = 1;
            return;
        };
        atk2.dynOnExecute = function(inf: Float): Void {
            var positive:Int=1;if(this.onDirChange!=null && this.dir!=positive) this.onDirChange(positive);@:bypassAccessor this.dir=positive;
            Lib.shuffleVector(cast (spawnOrder), Std.random);
            var spawnSpeed: Null<Float> = inf2.props.delay;
            var delayQ: Null<Float> = spawnSpeed;
            var maxDelay: Float = 0.0;
            var waveFrequencyTween: Null<Float> = inf2.props.width;
            var yOffset: Float = 14.399999999999999;
            for (sx in 0...Std.int(cast(inf2.props.count, Int))) {
                var inf7: Rows.MobSkillRow;
                inf7 = inf2;
                var props2: Rows.MobSkillRowProps;
                props2 = inf7.props;
                var speed: Null<Float> = props2.speed;
                var inf8: Rows.MobSkillRow;
                inf8 = inf2;
                var props3: Rows.MobSkillRowProps;
                props3 = inf8.props;
                var delay:Float = ((Std.int(cast(props3.count, Int)) : Int) - 1 - sx) * cast(spawnSpeed, Float);
                if (maxDelay < delay) {
                    maxDelay = delay;
                }
                this.delayer.addS("shootBat", () -> {
                    if (this.onDirChange != null && this.dir != 1) {
                        this.onDirChange(1);
                    }
                    @:bypassAccessor this.dir = 1;
                    atk2.playReleaseSfx(null, null);
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
                    var b: en.bu.DookuBatBullet = this.manager.dookuBatManager.createBat(this, a, 0.0, cast(speed, Float), 1, inf2.props.height, inf2.props.width);
                    var bBack: en.bu.DookuBatBullet = this.manager.dookuBatManager.createBat(this, a, Math.PI, cast(speed, Float), -1, inf2.props.height, inf2.props.width);
                    var diffHeight: Float = (cast(inf2.props.range, Int) - spawnOrder[sx] * (cast(inf2.props.range, Int) / cast(inf2.props.count, Int)) - cast(inf2.props.y, Float)) * 24.0;
                    bBack.sprite.scaleX = -1.0 * cast(inf2.props.distance, Float);
                    bBack.sprite.scaleY = cast(inf2.props.distance, Float);
                    b.sprite.scaleX = cast(inf2.props.distance, Float);
                    b.sprite.scaleY = cast(inf2.props.distance, Float);
                    var dir9: Float = 24.0 * cast(inf2.props.x, Float);
                    b.setPosPixel((b.cx + b.xr) * 24.0 + 12.0 + Std.random(Std.int(dir9)), (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight + yOffset);
                    var value4: Float = 24.0 * cast(inf2.props.x, Float);
                    bBack.setPosPixel((bBack.cx + bBack.xr) * 24.0 + (cast -48) + Std.random(Std.int(value4)), (bBack.cy + bBack.yr) * 24.0 - bBack.hei * 0.5 + diffHeight + yOffset);
                    return;
                }, delay);
            }
            this.delayer.addS("shootBat", function() {
                var value3: Float;
                this.lockAiS(inf2.lockAiAfter);
                this.spr.get_anim().play("atkBatVolleyEnd", null, null);
                this.resetAndWait(inf2.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, maxDelay);
        };
        atk2.dynOnInterrupt = function(_arg): Void { this.delayer.cancelById("shootBat"); };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("shadowStep");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addSurroundingCircle(inf3.radius);
        atk3.canUse = () -> this.cd.fastCheck.exists(39845888);
        if (this.bossLevel >= 3) {
            atk3.chargeMul = this.speedMultiplier;
        }
        atk3.dynOnChargeStart = function(): Void {
            atk3.playChargeSfx(null, null);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.spr.alpha; }, function(inf: Dynamic): Void { this.spr.alpha = cast(inf, Float); }, cast 1, 0.0, null, inf3.charge * atk3.chargeMul * 1000.0);
            this.setAffectS(5, inf3.charge * atk3.chargeMul + 1.0);
            var play: AnimManager = this.spr.get_anim().play("atkSoulDrainLoad", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
            }
            this.bump(cast(inf3.props.bump, Float) * this.dir, 0.0, true);
        };
        atk3.dynOnExecute = function(inf: Float): Void {
            var tw2: Tweenie = this.tw;
            var fn2: (Void -> Dynamic) = function(): Dynamic { return this.spr.alpha; };
            var fn: (Void -> Float) = fn2;
            var _tween: Tween = tw2.create_(fn,function(inf: Dynamic): Void { this.spr.alpha = cast(inf, Float); },cast 0,1.0, null,cast(inf3.props.duration, Float) * atk3.chargeMul * 1000.0);
            this.spr.get_anim().stopWithStateAnims();
            this.setPosCase(this.tcx, this.tcy, null, null);
            atk3.playReleaseSfx(null, null);
            this.resetAction();
            var aTarget: Entity = this.aTarget;
            var dir10 = aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1);
            var dir11: Int = (dir10 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir11) {
                this.onDirChange(dir11);
            }
            @:bypassAccessor this.dir = dir11;
            this.removeAllAffects(5);
            this.setAffectS(5, cast(inf3.props.duration, Float) * atk3.chargeMul * 0.4);
        };
        atk3.dynOnInterrupt = function(_arg: Float) {
            this.removeAllAffects(5);
            if (this.curAction != en.mob.boss.DookuAction.Idle) {
                this.resetAndWait(cast 1);
            }
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.addSurroundingCircle(inf4.radius);
        atk4.canUse = () -> this.cd.fastCheck.exists(39845888);
        atk4.dynOnChargeStart = function(): Void {
            atk4.playChargeSfx(null, null);
            this.spr.get_anim().play("tpLoad", null, null).play("tpLoop", 1, true);
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16777215, 432.0, cast 4, inf4.charge, null);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.spr.alpha; }, function(inf: Dynamic): Void { this.spr.alpha = cast(inf, Float); }, cast 1, 0.0, null, inf4.charge * 1000.0);
            this._level.fx.playDookuAnim(this.sbDookuFx, "fxDookuTp", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk4.getCastSpeed());
        };
        atk4.dynOnExecute = (inf) -> {
            this.spr.alpha = 1.0;
            this.setPosCase(this.tcx, this.tcy, null, null);
            atk4.playReleaseSfx(null, null);
            if(this.nextAnticipatedAttack == en.mob.boss.DookuAction.BatVolley){
                var positive:Int=1;if(this.onDirChange!=null && this.dir!=positive) this.onDirChange(positive);@:bypassAccessor this.dir=positive;
            } else {
                var aTarget:Entity=this.aTarget; var dir12:Int=((aTarget==null ? this.dir:((this.cx+this.xr)*24.0>(aTarget.cx+aTarget.xr)*24.0?-1:1))>=0 ? 1:-1);
                if (this.onDirChange != null && this.dir != dir12) {
                    this.onDirChange(dir12);
                }
                @:bypassAccessor this.dir = dir12;
            }
            this.spr.get_anim().play("tpEnd", null, null);
            this.resetAndWait(inf4.lockAiAfter);
            return;
        };
        atk4.dynOnInterrupt = function(_arg: Float) {
            if (this.curAction != en.mob.boss.DookuAction.Idle) {
                this.resetAndWait(cast 1);
            }
        };
        this.shootAngInf = super.getOldSkillInfos("shoot");
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(this.shootAngInf);
        atk5.addFrontCircle(this.shootAngInf.radius, false, null);
        atk5.dynOnChargeStart = function(): Void { this.sayCombatTaunt(); };
        atk5.dynOnCharging = (r) -> {};
        atk5.dynOnAttackAnim = () -> {};
        atk5.dynOnExecute = function(atk: Float): Void {
            var play: AnimManager = this.spr.get_anim().play("atkFireRays", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(this.shootAngInf.execAnimSpd, Float);
            }
            atk5.playReleaseSfx(null, null);
            for (i in 0...cast(this.shootAngInf.props.count, Int)) {
                this.delayer.addS("shootExploBall"+i, function(){
                    var shootAng: Float;
                    var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                    if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                        gameController.parent.gc.rumble(0.05, 0.05);
                    }
                    var bulletAng: Float = i / cast(this.shootAngInf.props.count, Int) * (cast(this.shootAngInf.props.ang, Float) * 0.01745329238);
                    var dir: Int = this.dir;
                    if (dir == -1) {
                        shootAng = 3.0 * Math.PI / 4.0 + bulletAng;
                    } else {
                        shootAng = Math.PI / 4.0 - bulletAng;
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.shootAngInf.power, null);
                    var b: en.bu.DookuExplosiveFireBall = new en.bu.DookuExplosiveFireBall(this, a, shootAng, cast(this.shootAngInf.props.speed, Float), cast(this.shootAngInf.props.duration, Float), 10027008, cast(this.shootAngInf.props.width, Float));
                    b.init();
                    b.initOrigin((this.cx + this.xr) * 24.0 + this.dir * cast(this.shootAngInf.props.x, Float), (this.cy - 2) * 24);
                    var shootFx: HParticle = this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                    var value5: Float = 16777215 >>> 16;
                    var value6: Float = value5 + ((16711680 >>> 16) - value5) * 1.0;
                    shootFx.r = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
                    var value7: Float = 16777215 >>> 8 & 255;
                    var value8: Float = value7 + ((16711680 >>> 8 & 255) - value7) * 1.0;
                    shootFx.g = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
                    var value9: Float = 16777215 & 255;
                    var value11: Float = value9 + ((16711680 & 255) - value9) * 1.0;
                    shootFx.b = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
                    b.maxDist = 840.0;
                    b.tail = en.BulletTail.Line(16737860, 1.0, null);
                    var bSpr: HSprite = b.spr;
                    bSpr.scaleX = 1.0;
                    bSpr.scaleY = 1.0;
                    b.ignoreWalls = true;
                    return;
                }, cast(this.shootAngInf.props.delay, Float)*(i+1));
            }
            this.delayer.addS("shootExploBall", function() {
                this.resetAndWait(this.shootAngInf.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }, cast(this.shootAngInf.props.delay, Float) * (cast(this.shootAngInf.props.count, Int) + 3));
        };
        atk5.dynOnInterrupt = function(r: Float) {
            var propsCount: Null<Int> = this.shootAngInf.props.count;
            for (i in 0...cast(propsCount, Int)) {
                this.delayer.cancelById("shootExploBall" + i);
            }
        };
        var inf = super.getOldSkillInfos("pillar");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk6.addFrontCircle(inf.radius, false, null);
        atk6.dynOnChargeStart = function(): Void { this.sayCombatTaunt(); };
        atk6.dynOnCharging = (r) -> {};
        atk6.dynOnAttackAnim = () -> {};
        atk6.dynOnExecute = function(rtLiftedArg: Float): Void {
            this.sayCombatTaunt();
            var play: AnimManager = this.spr.get_anim().play("hitGround", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            var baseWidPos: Float = 0.0;
            while(baseWidPos < this.battleZoneWid){
                var inf8: Int;
                var battleZoneLeftX: Float;
                if (this.battleZoneLeftX != null) {
                    battleZoneLeftX = cast(this.battleZoneLeftX, Float);
                    battleZoneLeftX += baseWidPos;
                    inf8 = Std.int(battleZoneLeftX);
                } else {
                    battleZoneLeftX = cast(this.battleZoneLeftX, Float);
                    battleZoneLeftX += this.cx;
                    inf8 = Std.int(battleZoneLeftX);
                }
                var battleZoneGroundY: Int = (this.battleZoneGroundY != null ? Std.int(cast(this.battleZoneGroundY, Float)) : this.cy);
                (new en.DookuGroundPillar(this, "pillar", inf8, battleZoneGroundY, cast(inf.props.height, Float), cast(inf.props.width, Float), cast(inf.props.delay, Float))).init();
                baseWidPos += cast(inf.props.distance, Float);
            }
            this.delayer.addS("shake", function() {
                this._level.viewport.shakeS(1.0, 1.0, 0.5);
                atk6.playReleaseSfx(null, null);
            }, cast(inf.props.delay, Float));
            this.resetAndWait(inf.lockAiAfter);
        };
        atk6.dynOnInterrupt = (r) -> {};
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("grab");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        atk7.addFrontCircle(inf5.radius, false, cast(inf5.props.distance, Float) * this.dir);
        atk7.canUseOn = (e) -> Std.is(e, en.Hero);
        atk7.dynOnChargeStart = () -> {
            var play: AnimManager = this.spr.get_anim().play("atkSoulDrainCharge", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length-1].speed = cast(inf5.chargeAnimSpd, Float)*(this.bossLevel>=3 ? 1.0+(1.0-this.speedMultiplier):1.0);
            }
            play.stopOnLastFrame();
            this.setAffectS(5, inf5.charge * 1.2);
            this.setAffectS(80, inf5.charge * 1.2);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1669332992, inf5.charge * 1.5 * this.cd.baseFps, false);
            return;
        };
        atk7.dynOnExecute = (inf) -> {
            var value10: Float;
            var dir9: Int;
            atk7.playReleaseSfx(null, null);
            if(this.nemesisTarget==null || !Std.is(this.nemesisTarget,en.Hero))return;
            this._level.viewport.shakeS(0.3, 1.0, 0.5);
            var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                gameController.parent.gc.rumble(0.3, 0.2);
            }
            var areaTouch: Bool = atk7.getTouchingAreaFor(this.nemesisTarget) != null;
            var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, 0, null);
            attackData.addTag(7);
            if (areaTouch) {
                tool.atk.AttackUtils.hit(attackData, this.nemesisTarget);
            }
            if(!areaTouch || attackData.hitResult==HitResult.Miss){        this.spr.get_anim().play("atkSoulDrainMissed", null, null).play("idle", 99999, true); this.resetAndWait(inf5.lockAiAfter*(this.bossLevel>=3?this.speedMultiplier:1.0));return;}
            this.spr.get_anim().play("atkSoulDrainGrab", null, null).play("atkSoulDrainGrabLoop", 99999, true);
            atk7.playHitSfx(null, null);
            var hero: en.Hero = (cast this.nemesisTarget : en.Hero);
            this.grabbedHero = hero;
            var grabbedHero2: en.Hero = this.grabbedHero;
            var grabbedHero3: en.Hero = this.grabbedHero;
            var value12 = this==null?grabbedHero3.dir: ((grabbedHero3.cx+grabbedHero3.xr)*24.0 > (this.cx+this.xr)*24.0?-1:1);
            dir9 = (value12 >= 0 ? 1 : -1);
            if (grabbedHero2.onDirChange != null && grabbedHero2.dir != dir9) {
                grabbedHero2.onDirChange(dir9);
            }
            @:bypassAccessor grabbedHero2.dir = dir9;
            this.grabbedHero.spr.get_anim().play("Choke", null, null).loop(null);
            var lockTime: Float = this.getOldSkillInfos("soulEater").charge + inf5.lockAiAfter + 0.1;
            this.grabbedHero.lockControlsS(lockTime);
            this.grabbedHero.setAffectS(80, lockTime);
            this.setDepth(Const.DP_ROOM_MAIN);
            this.forcedNextAttack = en.mob.boss.DookuAction.SoulEater;
            this.resetAndWait(inf5.lockAiAfter);
            return;
        };
        atk7.dynOnInterrupt = (inf) -> {
            var value15: Float;
            if (this.grabbedHero != null) {
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero.unlockControls();
                this.forcedNextAttack = null;
                this.grabbedHero.spr.get_anim().stopWithStateAnims();
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
                this.grabbedHero = null;
                this.resetAndWait(inf5.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            }
            return;
        };
        var inf6: Rows.MobSkillRow = super.getOldSkillInfos("soulEater");
        var atk8: tool.skill.OldMobSkill = super.createOldMobSkill(inf6);
        var ticksDone:Int=0;
        atk8.dynOnChargeStart=function():Int{
            atk8.playChargeSfx(null, null);
            atk8.playHitSfx(null, null);
            var fx2: Fx = this._level.fx;
            var sbDookuFx: HSpriteBatch = this.sbDookuFx;
            var dir7: Float = this.cx + this.xr;
            var value13: Float = this.cy + this.yr;
            var dir: Int = this.dir;
            var castSpeed: Float = atk8.getCastSpeed();
            this.grabAtkFx = fx2.playDookuAnim(sbDookuFx, "fxAtkSoulDrain", dir7 * 24.0, value13 * 24.0, dir, true, 1000, 1.0, castSpeed);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.grabAtkFx.a; }, function(atk: Dynamic): Void { this.grabAtkFx.a = cast(atk, Float); }, cast 0, 1.0, null, 500.0);
            this.grabFxAlpha = _tween;
            ticksDone = 0;
            return 0;
        };
        atk8.dynOnCharging = (inf) -> {
            var dir5: String;
            var value14: Float;
            var value4: Float;
            if (this.grabbedHero == null) {
                atk8.interrupt();
                return;
            }
            this.sayCombatTaunt();
            this.grabbedHero.dx = 0.0;
            this.grabbedHero.dy = 0.0;
            this.grabbedHero.bdx = 0.0;
            this.grabbedHero.bdy = 0.0;
            var tickToDo: Int = Math.ceil(inf * cast(inf6.props.tick, Float));
            while(ticksDone < tickToDo){
                var n: Int = Std.int(this.maxLife * cast(inf6.props.life, Float));
                this.heal(n);
                var power: Dynamic = inf6.power;
                var dmg:Float;
                {
                    var rng:libs.Rand = null;
                    var fixed:Bool = false;
                    if(power==null) dmg=0.0; else switch(Type.typeof(power)){
                        case TInt,TFloat:dmg=cast(power,Float);
                        case TBool:dmg=cast(power,Bool)==true ? 1.0 : 0.0;
                        case TClass(cl):
                            switch(cl){
                                case Array:
                                    var a:Array<Float> = power;
                                    if(a.length==1){
                                        if(fixed || Cdb.NO_RANDOM)dmg=a[0];else {
                                            var base=a[0];
                                            var mult:Float;
                                            if(rng==null) mult=0.9+Math.random()*0.20000000000000007;
                                            else {
                                                var u=(rng.seed * 16807.0) % 2147483647.0;
                                                rng.seed=u;
                                                mult=0.9 + ((Std.int(u) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value = base*mult;
                                            var result:Float = Type.typeof(a[0])==Type.ValueType.TInt ? (Std.int(value>0 ? value+0.5 : value<0 ? value-0.5 : 0.0):Float) : value;
                                            dmg=result;
                                        }
                                    }else if(fixed)dmg=(a[0]+a[1])*0.5;else if(rng==null){
                                        var lo=a[0];var hi=a[1]; dmg=lo + Math.random()*(hi-lo);
                                    }else{
                                        var lo=a[0];
                                        var seed=(rng.seed*16807.0)%2147483647.0;
                                        rng.seed=seed;
                                        dmg=lo+((Std.int(seed)&1073741823):Int)%10007/10007.0*(a[1]-lo);
                                    }
                                case String: dmg=cast(Std.parseInt("0x"+(power==null?null:Std.string(power)).substr(1,999)),Int);
                                default:dmg=0.0;
                            }
                        default:dmg=0.0;
                    }
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, this.grabbedHero);
                ticksDone++;
            }
            return;
        };
        atk8.dynOnAttackAnim = () -> {};
        atk8.dynOnChargeComplete = function(): Void {
            if (this.grabbedHero == null) {
                atk8.interrupt();
                return;
            }
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.grabAtkFx.a; }, function(inf: Dynamic): Void { this.grabAtkFx.a = cast(inf, Float); }, cast 1, 0.0, null, 300.0);
            this.grabFxAlpha = _tween;
            this.grabFxAlpha.onEnd = function(): Void { this.grabAtkFx.kill(); };
            atk8.playReleaseSfx(null, null);
            this.grabbedHero.unlockControls();
            this.spr.get_anim().play("atkSoulDrainEnd", null, null).play("idle", 99999, true);
            this.grabbedHero.spr.get_anim().stopWithStateAnims();
            this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
            this.grabbedHero.removeAllAffects(80);
            this.grabbedHero = null;
            this.resetAndWait(inf6.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
        };
        var dir6: ((Float) -> Int) = (this_) -> {
            this.resetAndWait(inf6.lockAiAfter*(this.bossLevel>=3 ? this.speedMultiplier : 1.0));
            if (this.grabbedHero != null) {
                this.grabbedHero.unlockControls();
                this.grabbedHero.spr.get_anim().stopWithStateAnims();
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
            }
            this.grabbedHero = null;
            return ticksDone=1000;
        };
        var dir13: ((Float) -> Void);
        dir13 = dir6;
        atk8.dynOnInterrupt = dir13;
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        this.bossRushModifiers.enabled = true;
        this.bossRushModifiers.magmaBallCd = bossRushProps.cd != null ? cast(bossRushProps.cd, Float) : 0.0;
        this.bossRushModifiers.magmaBallDelay = bossRushProps.delay != null ? cast(bossRushProps.delay, Float) : 0.0;
        this.bossRushModifiers.magmaBallSpeed = bossRushProps.speed != null ? cast(bossRushProps.speed, Float) : 0.0;
        this.bossRushModifiers.fireBallAdditionalDelay = bossRushProps.lock != null ? cast(bossRushProps.lock, Float) : 0.0;
        super.setColorMap("DookuHumanoid", "bossRushHard", null);
        this.phaseActions[1].remove(en.mob.boss.DookuAction.ShootAng);
        this.phaseActions[1].push(en.mob.boss.DookuAction.ShootGrid);
        this.phaseActions[2].remove(en.mob.boss.DookuAction.ShootAng);
        this.phaseActions[2].push(en.mob.boss.DookuAction.ShootGrid);
        for (skill in this.oldSkills) {
            skill.lockControlsAfterUseS = this.adaptLockDuration(skill.lockControlsAfterUseS);
        }
        this.resetPatterns();
        this.initPatterns("shootGrid", 4, this.shootGridPatterns);
        this.initPatterns("magmaBall", 2, this.magmaBallPatterns);
        this.speedMultiplier = 1.0;
    }

    public function adaptLockDuration(duration: Float): Float {
        if (this.bossRushModifiers.enabled) {
            return duration * this.bossRushModifiers.lockMul;
        }
        return duration;
    }

    public function addBossRushProjectileAttackTags(atk: tool.atk.AttackData): Void {
        if (!this.bossRushModifiers.enabled) {
            return;
        }
        for (tag in this.bossRushModifiers.projectileTags) {
            atk.addTag(tag);
        }
    }

    public function resetPatterns(): Void {
        this.shootGridPatterns = new RandDeck(null);
        this.magmaBallPatterns = new RandDeck(null);
    }

    public function initPatterns(name: String, count: Int, deck: RandDeck<en.mob.boss.Dooku.Pattern>): Void {
        var dirPath: String = "textures/dookuPatterns";
        if (this.bossRushModifiers.enabled == true) {
            dirPath = dirPath + "/bossRush";
        }
        var elements: Array<hxd.res.Any> = [];
        for (i in 0...count) {
            elements.push(hxd.Res.load(dirPath + "/" + name + (i + 1) + ".png"));
        }
        for (element in elements) {
            if (!StringTools.startsWith(element.entry.name, name)) {
                continue;
            }
            var image: hxd.res.Image;
            image = element.toImage();
            var pixels: hxd.Pixels;
            pixels = image.getPixels(hxd.PixelFormat.RGBA, null);
            var width: Int;
            width = pixels.width;
            var height: Int;
            height = pixels.height;
            var pattern: en.mob.boss.Dooku.Pattern;
            pattern = new en.mob.boss.Dooku.Pattern(cast ([] : Array<Bool>), width, height);
            for (y in 0...height) {
                for (x in 0...width) {
                    var pixel: Int;
                    pixel = pixels.getPixel(x, y);
                    var pixelCol: Int;
                    pixelCol = 16777216 + pixel;
                    var b: Bool;
                    b = false;
                    if (pixelCol == 0) {
                        b = true;
                    }
                    pattern.grid.push(b);
                }
            }
            deck.push(pattern);
            pixels.dispose();
        }
        deck.shuffle();
    }

    public function initCCAttack(ccAtk: String, comboAttack: String, animAtk: Array<String>, fxAtk: Array<String>, dirToHero: Bool = false): tool.skill.OldMobSkill {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos(ccAtk);
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.dynNeedFacing = () -> false;
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        var dir: Int;
        var value6: Float;
        if (dirToHero) {
            var aTarget: Entity = this.aTarget;
            if (aTarget == null) {
                dir = this.dir;
            } else {
                value6 = this.cx + this.xr;
                dir = ((aTarget.cx + aTarget.xr) * 24.0 < value6 * 24.0 ? -1 : 1);
            }
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
        }
        atk.playChargeSfx(null, null);
        if (animAtk != null) {
            this.spr.get_anim().play(animAtk[0], null, null).stopOnLastFrame();
        }
        if (fxAtk != null) {
            this.atkFx = this._level.fx.playDookuAnim(this.sbDookuFx, fxAtk[0], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk.getCastSpeed());
            this._level.fx.attachToEntity(this.atkFx, this, null, null);
        }
        this.sayCombatTaunt();
        return;
    };
        atk.dynOnAttackAnim = () -> {
        if (animAtk != null) {
            this.spr.get_anim().play(animAtk[1], null, null);
        }
        if (this.atkFx != null) {
            this.atkFx.kill();
        }
        if (fxAtk != null) {
            this.atkFx = this._level.fx.playDookuAnim(this.sbDookuFx, fxAtk[1], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk.getCastSpeed());
            this._level.fx.attachToEntity(this.atkFx, this, null, null);
        }
        return;
    };
        atk.dynOnChargeComplete = function(): Void { atk.playReleaseSfx(null, null); };
        atk.dynOnExecute = function(value: Float): Void {
            var value2: Float;
            var value3: Float;
            if (inf.props.bump != null) {
                this.bump(cast(inf.props.bump, Float) * this.dir, 0.0, true);
            }
            if (comboAttack != null) {
                var flag: Bool;
                if (comboAttack == "cc2") {
                    var gameHero: en.Hero;
                    gameHero = this._level.game.hero;
                    var heroDist: Float;
                    if (gameHero == null) {
                        heroDist = 99999.0;
                    } else {
                        var heroSq: Float;
                        if (gameHero == null) {
                            heroSq = 99999.0;
                        } else {
                            var roundtripScale: Float = 0.020833333333333332;
                            var value4: Float;
                            value4 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                            var value5: Float;
                            value5 = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                            heroSq = value4 * value4 + value5 * value5;
                        }
                        heroDist = Math.sqrt(heroSq);
                    }
                    flag = heroDist > inf.radius * 3.5;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.resetAndWait(1.3);
                    var play: AnimManager;
                    play = this.spr.get_anim().play("atkBEndIdle", null, null);
                    if (!play.destroyed && play.stack.length > 0) {
                        play.stack[play.stack.length - 1].speed = 0.75;
                    }
                    return;
                }
                this.queueAttack({
                    var oldSkill: OldSkill = this.getOldSkill(comboAttack);
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + comboAttack;
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill);
                }, false, null);
            } else {
                this.resetAndWait(inf.lockAiAfter * (this.bossLevel >= 3 ? this.speedMultiplier : 1.0), true);
            }
        };
        atk.dynOnTouchEntity = function(this_: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        atk.dynOnInterrupt = function(value: Float): Void {
            this.resetAndWait(inf.lockAiAfter);
        };
        return atk;
    }

    public override function interruptSkills(): Void {
        this.curAction = en.mob.boss.DookuAction.Idle;
        super.interruptSkills();
        super.resetQueuedOldSkill();
        if (this.started) {
            super.removeAllAffects(5);
        }
        this.delayer.cancelById("resetAction");
        this.delayer.cancelById("shootBall");
        this.delayer.cancelById("resetAction");
        this.delayer.cancelById("shootMagmaBall");
        this.delayer.cancelById("shootBat");
        if (this.atkFx != null) {
            this.atkFx.kill();
        }
    }

    public function teleportTo(x: Int, y: Int, force: Bool = false): Bool {
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.tcx = x;
        this.tcy = y;
        var dir: Int;
        if (force) {
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.tcx + 0.5) * 24.0, (this.tcy + 0.5) * 24.0, 16737792);
            if (this.cx < this.tcx) {
                dir = 1;
            } else {
                if (this.tcx < this.cx) {
                    dir = -1;
                } else {
                    dir = this.dir;
                }
            }
        } else {
            return this.startATpAction(s);
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        super.setPosCase(this.tcx, this.tcy, null, null);
        s.playReleaseSfx(null, null);
        this.resetAction();
        return true;
    }

    public function shadowStepTo(x: Int, y: Int): Bool {
        var oldSkill: OldSkill = super.getOldSkill("shadowStep");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shadowStep";
        }
        var s: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.tcx = x;
        this.tcy = y;
        return this.startATpAction(s);
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (this.curAction != en.mob.boss.DookuAction.Teleport && this.curAction != en.mob.boss.DookuAction.ShadowStep && !this.cd.fastCheck.exists(1629487104)) {
            if (this.grabbedHero != null || super.isChargingSkill("shadowStep") || super.isChargingSkill("grab") || this.cd.fastCheck.exists(1669332992)) {
                return;
            }
            if (x != 8 && x != 15 && x != 23) {
                super.setAffectS(x, sec, val, ignoreResist);
            } else {
                var f: Float;
                f = super.getDiminishingFactor(72, 2, 5, (cast 5) * 2.0);
                super.setAffectS(x, sec * f, val, ignoreResist);
            }
            return;
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8 || x == 15 || x == 23) {
            var propsCount: Null<Int> = this.shootAngInf.props.count;
            for (i in 0...cast(propsCount, Int)) {
                this.delayer.cancelById("shootExploBall" + i);
            }
            this.spr.get_anim().stopWithStateAnims();
            if (this.grabbedHero != null) {
                this.grabbedHero.unlockControls();
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
                this.grabbedHero = null;
            }
            this.tw.terminate_(function(): Dynamic {
                return this.spr.alpha;
            }, function(_setV: Dynamic): Void {
                this.spr.alpha = cast(_setV, Float);
            }, false);
            var waitTime: Float = 0.5;
            if (this.bossLevel >= 3) {
                waitTime *= 0.8;
            }
            this.resetAndWait(waitTime);
        }
    }

    public function startATpAction(s: tool.skill.OldMobSkill): Bool {
        if (s.isReady() && !super.isUnconscious()) {
            this.move.stop();
            return s.prepare(null);
        }
        this.resetAction();
        return false;
    }

    public function resetAndWait(waitTime: Float = 2.0, ignoreCancelVel: Bool = false): Void {
        if (this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        if (!ignoreCancelVel) {
            super.cancelVelocities();
        }
        this.interruptSkills();
        super.unlockAi();
        super.checkForLevelUp();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(180355072, waitTime * this.cd.baseFps, false);
    }

    public function resetAction(): Void {
        if (this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        super.cancelVelocities();
        this.interruptSkills();
        super.unlockAi();
        this.pickNextAction();
    }

    public function isLastATpAction(): Bool {
        return this.lastAction == en.mob.boss.DookuAction.Teleport || this.lastAction == en.mob.boss.DookuAction.ShadowStep;
    }

    public function pickNewTeleportAction(): en.mob.boss.DookuAction {
        if (this.bossLevel < 2) {
            return en.mob.boss.DookuAction.Teleport;
        }
        return en.mob.boss.DookuAction.ShadowStep;
    }

    public function actionNeedATp(action: en.mob.boss.DookuAction): Bool {
        return action == en.mob.boss.DookuAction.Cc || action == en.mob.boss.DookuAction.Grab || action == en.mob.boss.DookuAction.BatVolley;
    }

    public function pickNextAction(): Void {
        if (this.curAction != en.mob.boss.DookuAction.Idle || this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        var newAction: en.mob.boss.DookuAction = en.mob.boss.DookuAction.Idle;
        if (this.forcedNextAttack != null) {
            newAction = this.forcedNextAttack;
            this.forcedNextAttack = null;
        } else {
            var phaseDeck: RandDeck<en.mob.boss.DookuAction> = this.phaseActions[this.bossLevel - 1];
            if (this.lastAction != null && !this.isLastATpAction()) {
                newAction = this.pickNewTeleportAction();
            } else {
                if (this.nextAnticipatedAttack != null) {
                    newAction = this.nextAnticipatedAttack;
                } else {
                    newAction = phaseDeck.pop();
                }
                var actionNeedATp: Bool;
                actionNeedATp = this.actionNeedATp(newAction);
                if (actionNeedATp && !this.isLastATpAction()) {
                    newAction = this.pickNewTeleportAction();
                }
            }
            this.nextAnticipatedAttack = phaseDeck.pop();
            if (this.isLastATpAction() && newAction != null) {
                while (this.nextAnticipatedAttack == newAction) {
                    this.nextAnticipatedAttack = phaseDeck.pop();
                }
            }
        }
        this.lastAction = newAction;
        this.setAction(newAction);
    }

    public function setAction(newAction: en.mob.boss.DookuAction): Void {
        this.curAction = newAction;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(180355072);
        if (!this.startAction(newAction)) {
            this.resetAndWait(cast 1);
        }
    }

    public function startAction(action: en.mob.boss.DookuAction): Bool {
        this.move.stop();
        var pattern: en.mob.boss.Dooku.Pattern;
        switch (action) {
            case Idle:
                return false;
            case Cc:
                var oldSkill: OldSkill = super.getOldSkill("cc");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "cc";
                }
                return Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(true, null);
            case ShootGrid:
                pattern = this.shootGridPatterns.pop();
                this.shootGrid = pattern.grid;
                this.shootGridWid = pattern.wid;
                this.shootGridHei = pattern.hei;
                var oldSkill2: OldSkill = super.getOldSkill("shootGrid");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shootGrid";
                }
                return Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case ShootAng:
                var oldSkill3: OldSkill = super.getOldSkill("shoot");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                return Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case GroundPillar:
                var oldSkill4: OldSkill = super.getOldSkill("pillar");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "pillar";
                }
                return Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case MagmaBall:
                pattern = this.magmaBallPatterns.pop();
                this.magmaBall = pattern.grid;
                this.magmaBallWid = pattern.wid;
                this.magmaBallHei = pattern.hei;
                var oldSkill5: OldSkill = super.getOldSkill("magmaBall");
                if (!Std.is(oldSkill5, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "magmaBall";
                }
                return Std.downcast(oldSkill5, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case BatVolley:
                var oldSkill6: OldSkill = super.getOldSkill("batVolley");
                if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "batVolley";
                }
                return Std.downcast(oldSkill6, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case ShadowStep, Teleport:
                var isReady: Bool;
                var canUse: Bool;
                var isReady2: Bool;
                var canUse2: Bool;
                if (super.canTeleportNow()) {
                    var oldSkill7: OldSkill;
                    oldSkill7 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    isReady = Std.downcast(oldSkill7, tool.skill.OldMobSkill).isReady();
                } else {
                    isReady = false;
                }
                if (isReady) {
                    var oldSkill8: OldSkill;
                    oldSkill8 = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    canUse = Std.downcast(oldSkill8, tool.skill.OldMobSkill).canUse();
                } else {
                    canUse = false;
                }
                if (canUse) {
                    var oldSkill9: OldSkill;
                    oldSkill9 = super.getOldSkill("shadowStep");
                    if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "shadowStep";
                    }
                    isReady2 = Std.downcast(oldSkill9, tool.skill.OldMobSkill).isReady();
                } else {
                    isReady2 = false;
                }
                if (isReady2) {
                    var oldSkill10: OldSkill;
                    oldSkill10 = super.getOldSkill("shadowStep");
                    if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "shadowStep";
                    }
                    canUse2 = Std.downcast(oldSkill10, tool.skill.OldMobSkill).canUse();
                } else {
                    canUse2 = false;
                }
                if (canUse2 && this.aTarget != null && !super.moveBlocked() && !this._level.game.hasCinematic()) {
                    var teleportDist: en.mob.boss.TeleportDistance = en.mob.boss.TeleportDistance.FarFromTarget;
                    var avoidDirToBorder: Bool = true;
                    var nextAnticipatedAttack: en.mob.boss.DookuAction = this.nextAnticipatedAttack;
                    if (nextAnticipatedAttack != null) {
                        switch (nextAnticipatedAttack) {
                            case BatVolley:
                                if (this.roomMiddle != null) {
                                    this.shadowStepTo(this.roomMiddle.cx, this.roomMiddle.cy);
                                }
                                return true;
                            case Cc, Grab:
                                teleportDist = en.mob.boss.TeleportDistance.CloseToTarget;
                                avoidDirToBorder = false;
                            default:
                        }
                    }
                    var best: { var x: Int; var y: Int; } = this.pickBestTeleportPoint(teleportDist, avoidDirToBorder, true);
                    if (best != null) {
                        if (this.bossLevel < 2) {
                            return this.teleportTo(best.x, best.y);
                        }
                        return this.shadowStepTo(best.x, best.y);
                    }
                    return false;
                }
                return false;
            case Grab:
                var oldSkill11: OldSkill = super.getOldSkill("grab");
                if (!Std.is(oldSkill11, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grab";
                }
                return Std.downcast(oldSkill11, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case SoulEater:
                var oldSkill12: OldSkill = super.getOldSkill("soulEater");
                if (!Std.is(oldSkill12, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "soulEater";
                }
                return Std.downcast(oldSkill12, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            default:
                return false;
        }
    }

    public function pickBestTeleportPoint(teleportDistance: en.mob.boss.TeleportDistance = en.mob.boss.TeleportDistance.MidDistance, avoidDirToBorder: Bool = true, addRandom: Bool = true): { var x: Int; var y: Int; } {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var h: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, Std.int(inf.radius)) : Array<h2d.col.IPoint>));
        h.remove(function(element1) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var x2: Int;
            x2 = element1.x;
            var y2: Int;
            y2 = element1.y;
            return !(levelMap.hasColl(x2, y2)) ? {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var x3: Int;
                x3 = element1.x;
                var n: Int;
                n = element1.y + 1;
                !(levelMap2.hasColl(x3, n));
            } : true;
        });
        h.remove(function(element2) {
            var levelMap3: LevelMap;
            if (this._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = this._level.map;
            }
            var roomAt: Room;
            roomAt = levelMap3.getRoomAt(element2.x, element2.y);
            return roomAt != null ? !roomAt.hasMarkerAt("CustomSpot", element2.x, element2.y) : true;
        });
        h.remove(function(element3) {
            var value: Float;
            value = this.cx + this.xr;
            var value2: Float;
            value2 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value3: Float;
            value3 = element3.x + 0.5;
            var value4: Float;
            value4 = element3.y + 0.5;
            return Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) < 3.0;
        });
        if (addRandom) {
            h.score(function(element4) {
                element4;
                return Std.random(11);
            });
        }
        if (this.battleZoneLeftX != null) {
            if (avoidDirToBorder) {
                h.remove(function(element5) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) - element5.x) < 7.0 ? {
                        var aTarget2: Entity;
                        aTarget2 = this.aTarget;
                        (element5.x > (aTarget2.cx + aTarget2.xr) * 24.0 ? 1 : -1) == -1;
                    } : false;
                });
                h.remove(function(element6) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) + this.battleZoneWid - element6.x) < 7.0 ? {
                        var aTarget3: Entity;
                        aTarget3 = this.aTarget;
                        (element6.x > (aTarget3.cx + aTarget3.xr) * 24.0 ? 1 : -1) == 1;
                    } : false;
                });
            }
            if (teleportDistance == en.mob.boss.TeleportDistance.FarFromTarget) {
                h.remove(function(element7) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) - element7.x) < 8.0 ? {
                        var aTarget4: Entity;
                        aTarget4 = this.aTarget;
                        (element7.x > (aTarget4.cx + aTarget4.xr) * 24.0 ? 1 : -1) == -1;
                    } : false;
                });
                h.remove(function(element8) {
                    return Math.abs(cast(this.battleZoneLeftX, Float) + this.battleZoneWid - element8.x) < 8.0 ? {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        (element8.x > (aTarget5.cx + aTarget5.xr) * 24.0 ? 1 : -1) == 1;
                    } : false;
                });
            }
        }
        switch (teleportDistance) {
            case CloseToTarget:
                h.score(function(element9) {
                    var x4: Float;
                    x4 = element9.x;
                    var y3: Float;
                    y3 = element9.y;
                    var aTargetCx: Float;
                    aTargetCx = this.aTarget.cx;
                    var aTargetCy: Float;
                    aTargetCy = this.aTarget.cy;
                    var value5: Float;
                    value5 = Math.sqrt((x4 - aTargetCx) * (x4 - aTargetCx) + (y3 - aTargetCy) * (y3 - aTargetCy));
                    var value6: Float;
                    value6 = (value5 < 0.0 ? -value5 : value5);
                    return -(value6 < 0.0 ? 0.0 : (value6 > 15.0 ? 15.0 : value6)) * 5.0;
                });
            case FarFromTarget:
                h.score(function(element10) {
                    var x5: Float;
                    x5 = element10.x;
                    var y4: Float;
                    y4 = element10.y;
                    var aTargetCx2: Float;
                    aTargetCx2 = this.aTarget.cx;
                    var aTargetCy2: Float;
                    aTargetCy2 = this.aTarget.cy;
                    var value7: Float;
                    value7 = Math.sqrt((x5 - aTargetCx2) * (x5 - aTargetCx2) + (y4 - aTargetCy2) * (y4 - aTargetCy2));
                    var value8: Float;
                    value8 = (value7 < 0.0 ? -value7 : value7);
                    return (value8 < 0.0 ? 0.0 : (value8 > 13.0 ? 13.0 : value8)) * 0.7;
                });
            case MidDistance:
                h.score(function(element11) {
                    var x6: Float;
                    x6 = element11.x;
                    var y5: Float;
                    y5 = element11.y;
                    var aTargetCx3: Float;
                    aTargetCx3 = this.aTarget.cx;
                    var aTargetCy3: Float;
                    aTargetCy3 = this.aTarget.cy;
                    var value9: Float;
                    value9 = Math.sqrt((x6 - aTargetCx3) * (x6 - aTargetCx3) + (y5 - aTargetCy3) * (y5 - aTargetCy3));
                    var value10: Float;
                    value10 = (value9 < 0.0 ? -value9 : value9);
                    return (value10 < 0.0 ? 0.0 : (value10 > 12.0 ? 12.0 : value10)) * 0.1;
                });
        }
        return cast h.getBest();
    }

    public override function canLevelUp(): Bool {
        return super.canLevelUp();
    }

    public override function bossLevelUp(): Void {
        super.bossLevelUp();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
    }

    public override function onHorizontalStep(): Void {
        super.onHorizontalStep();
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        if (this.curAction != en.mob.boss.DookuAction.Idle || this.cd.fastCheck.exists(180355072) || this.cd.fastCheck.exists(1629487104)) {
            return;
        }
        if (this.curAction == en.mob.boss.DookuAction.Idle && this.life > 0 && !this.destroyed) {
            this.pickNextAction();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._level.game.hero.isBehind(this) && (this.delayer.hasId("shootMagmaBall") || this.delayer.hasId("shootBall"))) {
            this.spr.get_anim().play("atkCoatEnd", null, null);
            this.resetAndWait(0.5);
        }
        var oldSkill: OldSkill = super.getOldSkill("shadowStep");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "shadowStep";
        }
        var chargeF: Float = Std.downcast(oldSkill, tool.skill.OldMobSkill).chargeF;
        if (chargeF > 0.0 && !this.cd._hasSetF(1688207360, 0.08 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, this.getShadowStepColor(), 0.8, false);
        }
    }

    public function getShadowStepColor(): Int {
        var nextAnticipatedAttack: en.mob.boss.DookuAction = this.nextAnticipatedAttack;
        if (nextAnticipatedAttack == null) {
            return 16763;
        }
        switch (nextAnticipatedAttack) {
            case BatVolley:
                return 11862016;
            case Grab:
                return 5702817;
            default:
                return 16763;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.grabbedHero != null) {
            if (this.get_handTracks() == null) {
                this.grabbedHero.unlockControls();
                this.grabbedHero.spr.get_anim().stopWithStateAnims();
                this.grabbedHero.setDepth(Const.DP_ROOM_MAIN_HERO);
                this.grabbedHero.removeAllAffects(80);
                this.grabbedHero = null;
                return;
            }
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("grab");
            var offsetX: Float = cast(inf.props.x, Float) * 24.0;
            var offsetY: Float = cast(inf.props.y, Float) * 24.0;
            var grabbedHero: en.Hero = this.grabbedHero;
            var dir: Int = (-(this.get_handX() < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (grabbedHero.onDirChange != null && grabbedHero.dir != dir) {
                grabbedHero.onDirChange(dir);
            }
            @:bypassAccessor grabbedHero.dir = dir;
            var newPosX: Float = this.get_handX() + this.grabbedHero.dir * offsetX;
            var newPosY: Float = this.get_handY() + offsetY;
            var newCx: Int = Std.int(newPosX / 24.0);
            var newCy: Int = Std.int(newPosY / 24.0);
            var map: LevelMap = this._level.map;
            if (!(map.hasColl(newCx, newCy))) {
                this.grabbedHero.cx = newCx;
                this.grabbedHero.cy = newCy;
                this.grabbedHero.xr = (newPosX - this.grabbedHero.cx * 24) / 24.0;
                this.grabbedHero.yr = (newPosY - this.grabbedHero.cy * 24) / 24.0;
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbDookuFx != null) {
            var sbDookuFx: HSpriteBatch = this.sbDookuFx;
            if (sbDookuFx != null && sbDookuFx.parent != null) {
                sbDookuFx.parent.removeChild(sbDookuFx);
            }
        }
        if (this.sbDookuFxAdd != null) {
            var sbDookuFxAdd: HSpriteBatch = this.sbDookuFxAdd;
            if (sbDookuFxAdd != null && sbDookuFxAdd.parent != null) {
                sbDookuFxAdd.parent.removeChild(sbDookuFxAdd);
            }
        }
    }

    public override function destroy(): Void {
        this.tw.terminate_(function(): Dynamic {
            return this.spr.alpha;
        }, function(_setV: Dynamic): Void {
            this.spr.alpha = cast(_setV, Float);
        }, false);
        if (this.grabFxAlpha != null) {
            this.grabFxAlpha.endWithoutCallbacks();
        }
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.Dooku.__eclids;
    }
}

class Pattern {
    public var grid: Array<Null<Bool>>;
    public var wid: Int;
    public var hei: Int;

    public function new(grid: Array<Null<Bool>>, wid: Int, hei: Int) {
        this.grid = grid;
        this.wid = wid;
        this.hei = hei;
    }
}
