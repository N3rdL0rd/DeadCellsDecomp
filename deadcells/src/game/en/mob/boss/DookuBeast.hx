// This file has been completely decompiled.
package en.mob.boss;

import achievements.EAchievement;
import cine.dlcp.KillDookuBeastCinem;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.DookuArena;
import ui.Pointer;
import libs.Delayer;
import libs.Process;
import libs.Rand;
import libs.RandDeck;
import libs.RandList;
import libs.StdUtils.ArrayStd;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.Foggy;
import steam.Api;

class DookuBeast extends en.mob.Boss implements en.interfaces.BossRushEntity {
    @:generated public static var __eclids: Array<Int> = [34100, 44161, 32068, 38538];

    public var manager: en.DookuManager;
    public var rseed: Rand;
    public var combatRoom: Room;
    public var baseFlySpot: RandDeck<tool.CPoint>;
    public var maxBattleZoneY: Int;
    public var laserInf: Rows.MobSkillRow;
    public var onHeroLaserInf: Rows.MobSkillRow;
    public var laserTl: RandDeck<Array<{ var pf: Int; var pos: Int; }>>;
    @:s public var headlaserTargetX: Float;
    @:s public var headlaserTargetY: Float;
    @:s public var overrideHeadlaserTargetX: Float;
    @:s public var overrideHeadlaserTargetY: Float;
    @:s public var laserS: Float = 0.0;
    @:s public var actualTl: Array<{ var pf: Int; var pos: Int; }>;
    @:s public var targetIndex: Int;
    @:s public var queueCount: Int;
    @:s public var targetHLPf: en.inter.DookuBreakableFloor;
    @:s public var targetStpPf: en.inter.DookuBreakableFloor;
    public var wallPos: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
    @:s public var onWall: Bool = false;
    @:s public var pickedWallIdx: Int;
    @:s public var basePos: tool.CPoint;
    public var mobSpawnInf: Rows.MobSkillRow;
    public var aerialSpawnPos: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
    public var fireBallInf: Rows.MobSkillRow;
    public var onLastAnimEnd: (Void -> Void);
    @:s public var fireCount: Int;
    public var kindleInf: Rows.MobSkillRow;
    public var anchorPoint: Parallax;
    @:s public var isGoingBg: Bool = false;
    @:s public var isOnBg: Bool = false;
    @:s public var magmaBall: en.mob.boss.dooku.DookuMagmaBall;
    public var cameraYFocusMagmaBall: Float;
    public var skyBallYSpawnPos: Float;
    public var phaseAttackInf: Rows.MobSkillRow;
    public var phaseAttackEndInf: Rows.MobSkillRow;
    public var phasefloatingPlatforms: Array<en.inter.DookuBreakableFloor>;
    public var flashBangMask: { var proc: Process; var spr: HSprite; };
    public var alertGradients: Array<HSprite>;
    public var alertSmokes: Array<HSprite>;
    @:s public var batPickedDir: Int;
    public var batVolleySpawnOrder: Array<Int>;
    public var grabInf: Rows.MobSkillRow;
    @:s public var targetGrabPf: en.inter.DookuBreakableFloor;
    @:s public var grabS: Float = 0.0;
    public var dookuFist: HSprite;
    @:s public var currentBossCells: Int;
    @:s public var hardModeBaseMult: Float;
    @:s public var curAction: en.mob.boss.DookuBeastAction = en.mob.boss.DookuBeastAction.Idle;
    @:s public var nextAnticipatedAttack: en.mob.boss.DookuBeastAction;
    @:s public var forcedNextAttack: en.mob.boss.DookuBeastAction;
    public var phase1Action: RandDeck<en.mob.boss.DookuBeastAction>;
    public var phase2Action: RandDeck<en.mob.boss.DookuBeastAction>;
    public var lastAction: en.mob.boss.DookuBeastAction;
    public var sprite: en.mob.boss.DookuBeastSpr;
    public var floatingPlatforms: Array<en.inter.DookuBreakableFloor>;
    public var stompFxWarningTop: HParticle;
    public var stompFxWarningMid: HParticle;
    public var head: en.mob.boss.dooku.DookuHead;
    public var dookuHeadOffset: Float;
    public var dookuHandOffset: Float;
    public var lvlDisp: DookuArena;
    public var sbDookuFx: HSpriteBatch;
    public var sbDookuFxAdd: HSpriteBatch;
    @:s public var bossRushModifiers: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; };
    public var firePillarCount: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "DookuBeast", dmgTier, lifeTier);
        this.hei = 312.0;
        this.radius = 84.0;
        super.setAffectResist(15, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        super.setAffectResist(9, 1.0);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(91, 0.35);
        this.lootDropDelay = 1.0;
        this.bossLevel = 1;
        this.offsetCamY = -72;
        this.isAlwaysUpdated = true;
        this.allowHitOverlapAnims = false;
        this.useRectHitbox = true;
        this.disableDeathSplatter = true;
        this.disableSplatter = true;
        this.hasRepelling = false;
        this.bossRushModifiers = { enabled: false, lowBatVolleys: ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>), highBatVolleys: ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>), vertBatVolleys: ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>), laserDurationMul: cast 1, laserSpeedMul: cast 1, bigLaserPlatformDestroyDelay: 0.5, bigLaserPlatformMoveMul: cast 1, wallRocksCountMul: cast 1, batVolleyWaveDelay: cast 1, batVolleyCountMul: cast 1, batVolleyHeightMul: cast 1, batVolleyDelayMul: cast 1, grabHeal: false, spawnMobMul: cast 1, phaseAttackFireballMul: cast 1, fireballDelayMul: cast 1, firepillarCountMul: cast 1 };
        this.initLoots();
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.DookuBeast {
        var e: en.mob.boss.DookuBeast = new en.mob.boss.DookuBeast(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function get_wallDir(): Int {
        return (this.pickedWallIdx * 2 - 1) * -1;
    }

    public function get_otherWallIdx(): Int {
        return (this.pickedWallIdx == 0 ? 1 : 0);
    }

    public function get_hardMode(): Bool {
        return this.currentBossCells == 5;
    }

    public function get_diffReduc(): Float {
        if (this.get_hardMode()) {
            return 1.0 / this.hardModeBaseMult;
        }
        return 1.0;
    }

    public function get_diffMult(): Float {
        if (this.get_hardMode()) {
            return this.hardModeBaseMult;
        }
        return 1.0;
    }

    public override function moveBlocked(): Bool {
        return super.moveBlocked() || this.cd.fastCheck.exists(1635778560) || this.isLasering() || this.onWall || super.getChargingOldSkill() != null;
    }

    public override function init(): Void {
        if (this.manager == null) {
            this.manager = (pr.Level.inlineL41(this._level.entitiesByClass, 23126) : Array<en.DookuManager>)[0];
        }
        this.rseed = new Rand(this._level.map.seed);
        this.currentBossCells = this._level.game.user.br_numActivated();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.hardModeBaseMult = cast(this._infos.props.range, Float);
        for (r in this._level.map.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "CustomSpot" && m.customId == "dookuBeastSpawn") {
                    this.combatRoom = r;
                }
            }
        }
        super.init();
        if (!this.manager.noDamage) {
            super.removeFlawlessLoots();
        }
        this.lvlDisp = (cast this._level.game.hero._level.lDisp : DookuArena);
        this.dookuHeadOffset = Std.int(cast 0);
        this.dookuHandOffset = Std.int(cast 72);
        this.floatingPlatforms = ([] : Array<en.inter.DookuBreakableFloor>);
        for (pf in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24137) : Array<en.inter.DookuBreakableFloor>)) {
            this.floatingPlatforms.push(pf);
        }
        this.skyBallYSpawnPos = (this.floatingPlatforms[1].get_floorY() - 30) * 24;
        this.maxBattleZoneY = (this.combatRoom.y + this.combatRoom.hei) * 24;
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.65, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.35, cond: null });
        if (this.phase1Action == null) {
            this.phase1Action = new RandDeck(this.rseed.random);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.HeadLaser);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.WallRocks);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.FireBall);
            this.phase1Action.push(en.mob.boss.DookuBeastAction.KindleFire);
            this.phase1Action.shuffle();
        }
        if (this.phase2Action == null) {
            this.phase2Action = new RandDeck(this.rseed.random);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.BatVolley);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.HeadLaser);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.WallRocks);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.SpawnMobs);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.ScreenFlight);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.FireBall);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.KindleFire);
            this.phase2Action.push(en.mob.boss.DookuBeastAction.Grab);
            this.phase2Action.shuffle();
        }
        for (m in this.combatRoom.markers) {
            if (m.kind == "CustomSpot" && m.customId == "WallGrab") {
                this.wallPos.push(new tool.CPoint(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy));
            }
            if (m.kind == "CustomSpot" && m.customId == "aerialSpawnMob") {
                this.aerialSpawnPos.push(new tool.CPoint(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy));
            }
        }
        if (this.laserTl == null) {
            this.laserTl = new RandDeck(this.rseed.random);
            this.laserTl.push([{ pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }, { pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }]);
            this.laserTl.push([{ pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }, { pf: 2, pos: this.floatingPlatforms[2].get_rightX() + 1 }, { pf: 0, pos: this.floatingPlatforms[0].get_leftX() - 1 }]);
            this.laserTl.shuffle();
        }
        if (this._level.game.hero != null && this._level.game.hero.cd != null) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd._setF(182452224, 99999.0 * this._level.game.hero.cd.baseFps, false);
        }
        this.cameraYFocusMagmaBall = (this.floatingPlatforms[1].get_floorY() - 15) * 24;
        this.defeatAchievement = EAchievement.FIGHT_BEAT_DOOKU_BEAST;
        this.defeatFlawlessAchievement = EAchievement.FIGHT_BEAT_DOOKU_NODAMAGE;
        if (pr.Game.ME.isBossRush()) {
            pr.Game.ME.bossRush.registerBoss(this);
        }
    }

    public function initLoots(): Void {
        if (!this._level.game.get_isInSubMode()) {
            var blueprintAddedCount: Int = 0;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            for (blueprint in this._infos.blueprints) {
                var dlc: String = (cast blueprint : Data.Mob_blueprints).item.dlc;
                var hasDlc: Bool;
                if (dlc != null) {
                    var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc);
                    if (tool.DLC.installMaskCacheDirty) {
                        var mask: Int = 0;
                        var bit: Int = 1;
                        for (id in Type.allEnums(tool.DLCId)) {
                            if (Api.isDlcInstalled(tool.DLC.getSteamId(id))) {
                                mask = mask | bit;
                            }
                            bit = bit << 1;
                        }
                        tool.DLC.installMask = mask;
                        tool.DLC.installMaskCacheDirty = false;
                    }
                    switch (enumFromCdbId) {
                        case RiseOfTheGiant:
                            hasDlc = tool.DLC.installMask & 1 != 0;
                        case BadSeed:
                            hasDlc = tool.DLC.installMask & 2 != 0;
                        case FatalFalls:
                            hasDlc = tool.DLC.installMask & 4 != 0;
                        case TheQueenAndTheSea:
                            hasDlc = tool.DLC.installMask & 8 != 0;
                        case Purple:
                            hasDlc = tool.DLC.installMask & 16 != 0;
                    }
                } else {
                    hasDlc = true;
                }
                if (hasDlc && !(this._level == null ? null : this._level.game.user).itemMeta.hasRevealedItem(blueprint.item) && (this._level == null ? null : this._level.game.user).br_getDifficulty() >= blueprint.minDifficulty) {
                    if ((cast blueprint : Data.Mob_blueprints).rarity.id == "OverrideLimit") {
                        this.pushBlueprintInList(blueprint.item);
                    } else if (blueprintAddedCount == 0) {
                        this.pushBlueprintInList(blueprint.item);
                        blueprintAddedCount++;
                    }
                }
            }
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            for (metaItem in (cast this._infos.metaItems : Array<{ var item: String; var minDifficulty: Int; }>)) {
                if (!this._level.game.hero.inventory.hasAspect() && !(this._level == null ? null : this._level.game.user).itemMeta.hasPermanentItem(metaItem.item) && (this._level == null ? null : this._level.game.user).br_getDifficulty() >= metaItem.minDifficulty) {
                    var item: tool.InventItem = tool.InventItem.fromItem(metaItem.item, null);
                    this.loots.push(LootType.InvItem(item));
                }
            }
        }
        if (this._level.game.isBossRush()) {
            var i: Int = 0;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var cellLoot: Null<Int> = this._infos.props.cellLoot;
            while (i < cast(cellLoot, Int)) {
                i++;
                super.addToLoot(LootType.GenericCell);
            }
        }
    }

    public function pushBlueprintInList(blueprintKind: String): Void {
        super.addToLoot(LootType.Blueprint(blueprintKind), Cdb.itemHasTag(Data.item.byId.get(blueprintKind), "FlawlessBlueprint"));
    }

    public override function onBossLevelUp(): Void {
        if (this.bossLevel == 2) {
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.GoBackground;
            this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
            this.resetAndWait(0.5);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.sprite = new en.mob.boss.DookuBeastSpr(this, 0.0, 0.0);
        var dookuHead: en.mob.boss.dooku.DookuHead = new en.mob.boss.dooku.DookuHead(this._level, Std.int(this.get_headX() / 24.0), Std.int(this.get_headY() / 24.0), this);
        dookuHead.init();
        this.head = dookuHead;
        this.spr.color.w = 0.0;
        this.sprite.anim.blendMode = h2d.BlendMode.None;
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
        this.flashBangMask = this._level.fx.createMask(10092544, null);
        this.flashBangMask.spr.alpha = 0.0;
        if (this.get_hardMode()) {
            this.sprite.baseColor = 3612538;
            var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = this.sprite.glowShader.getGlowData(0);
            glowData.animationSpeed = 0.4;
            super.setGlowData(0, glowData, null);
            this.sprite.glowPower = 2.0;
            this.sprite.resetGlowToBaseColor();
        }
        this.alertGradients = ([] : Array<HSprite>);
        this.alertSmokes = ([] : Array<HSprite>);
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        return [this.sprite.anim, this.head.spr];
    }

    @:analyzer(ignore)
    public override function postDeserialize(): Void {
        super.postDeserialize();
        var enumIndex: Int = Type.enumIndex(this.curAction);
        switch (enumIndex) {
            case 0:
                if (this.isOnBg || this.isGoingBg) {
                    super.setPosPixel(this._level.viewport.x, this._level.viewport.y);
                    this.head.visible = false;
                    this.lvlDisp.dissolveAllFallingObj();
                    var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                        sprite2.anim.state.setAnimationByName(0, "atkInterphase", false);
                    }
                    super.cancelVelocities();
                    this.frict = 0.3;
                    super.disableAllPhysics(true);
                    this.isOnBg = true;
                    this.isGoingBg = false;
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.GoBackground;
                    this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
                    this.resetAction();
                }
            case 1:
                if (!this.isLasering()) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.HeadLaser;
                    this.curAction = en.mob.boss.DookuBeastAction.Idle;
                }
            case 2:
                if (!this.isLasering()) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.OnHeroHeadLaser;
                    this.curAction = en.mob.boss.DookuBeastAction.Idle;
                }
            case 3:
                if (!this.isLasering()) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.TargetedHeadLaser;
                    this.curAction = en.mob.boss.DookuBeastAction.Idle;
                }
            case 4, 5, 7, 8, 9, 14, 16:
                this.forcedNextAttack = this.curAction;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
            case 6:
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(180355072);
                var cd3: tool.Cooldown = this.cd;
                cd3._unsetK(1635778560);
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.GrabWall;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
            case 10:
                if (this.magmaBall == null) {
                    var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                        sprite3.anim.state.setAnimationByName(0, "atkInterphase", false);
                    }
                    this.head.visible = false;
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
                    this.resetAction();
                } else {
                    this.phasefloatingPlatforms = ([] : Array<en.inter.DookuBreakableFloor>);
                    var n: Int = 0;
                    var inlineL41: Array<en.inter.DookuBreakableFloor> = pr.Level.inlineL41(this._level.entitiesByClass, 24137);
                        while (n < inlineL41.length) {
                        var pf: en.inter.DookuBreakableFloor = inlineL41[n];
                        n++;
                        if (pf.customId == "platformTemporaryLittle" || pf.customId == "platformTemporaryMedium" || pf.customId == "platformTemporaryBig") {
                        this.phasefloatingPlatforms.push(pf);
                        }
                    }
                }
            case 11:
                this.head.visible = true;
                this.hasEntityTouchChecks = true;
                this.isOnBg = false;
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.PfStompFromBg;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
                this.resetAndWait(cast 2);
            case 12:
                this.frict = 0.3;
                this.cameraTrackingDisabled = false;
                if (this.nextAnticipatedAttack == en.mob.boss.DookuBeastAction.PhaseAttack) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.GoBackground;
                    this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PhaseAttack;
                }
                this.resetAction();
            case 13:
                if (this.cd.fastCheck.exists(1637875712)) {
                    super.cancelVelocities();
                    this.frict = 1.0;
                    this.dx = cast(this.fireBallInf.props.speed, Float) * this.get_wallDir();
                    var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                        sprite4.anim.state.setAnimationByName(0, "atkFireball", true);
                    }
                this.head.setAndlockSpr((this.dir == 1 ? "dookuHeadRightDownOpen" : "dookuHeadLeftDownOpen"), this.isOnFireballTravel, (this.dir == 1 ? (cast 65:Null<Float>) : (cast 115:Null<Float>)));
                } else {
                    this.frict = 0.3;
                    this.resetAction();
                }
            case 15:
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.BatVolley;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
                this.resetAction();
        }
        if (this.cd.fastCheck.exists(1635778560)) {
            var cd4: tool.Cooldown = this.cd;
            cd4._unsetK(180355072);
            var cd5: tool.Cooldown = this.cd;
            cd5._unsetK(1635778560);
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.GrabWall;
            this.curAction = en.mob.boss.DookuBeastAction.Idle;
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MvFly(this);
        super.disableAllPhysics(true);
        super.get_mvFly().speed = this.baseMoveSpeedMul;
        this.baseFlySpot = new RandDeck(this.rseed.random);
        for (m in this.combatRoom.markers) {
            if (m.kind == "SpawnSpot") {
                this.baseFlySpot.push(new tool.CPoint(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy));
            }
        }
        this.pickNewTarget();
        super.get_mvFly().onTargetReached = this.onFlyTargetReached;
    }

    public function onFlyTargetReached(): Void {
        if (!this.cd.fastCheck.exists(1639972864)) {
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            var rseed: Rand = this.rseed;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            cd3._setF(1639972864, (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 + 0.2) * 2.2 * cd2.baseFps, false);
        }
    }

    public function pickNewTarget(): Void {
        var nextSpot: tool.CPoint = this.baseFlySpot.pop();
        while (this.move.getNextPoint() == nextSpot) {
            nextSpot = this.baseFlySpot.pop();
        }
        this.move.goto(nextSpot.cx, nextSpot.cy);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        super.cancelVelocities();
        Audio.ME.overrideMusicVolume(0.0, 1.0);
        super.setAffectS(5, 99999.0);
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.onWall = false;
        this._level.game.hero.collisionMode = CollisionMode.Normal;
        this.forcedNextAttack = null;
        this.nextAnticipatedAttack = null;
        this.onLastAnimEnd = null;
        for (m in this.combatRoom.markers) {
            if (m.kind == "CustomSpot" && m.customId == "dookuBeastSpawn") {
                this.move.goto(this.combatRoom.x + m.cx, this.combatRoom.y + m.cy);
            }
        }
        this.sprite.anim.blendMode = h2d.BlendMode.Alpha;
        this.delayer.cancelEverything();
        this.cd.cdList = new Array();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1639972864, 99999.0 * this.cd.baseFps, false);
        super.cleanDOT();
        super.cancelVelocities();
        super.removeAllAffects(8);
        super.removeAllAffects(23);
        super.removeAllAffects(15);
        super.removeAllAffects(10);
        super.removeAllAffects(133);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(192937984);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(195035136);
        var cd5: tool.Cooldown = this.cd;
        cd5._unsetK(197132288);
        var cd6: tool.Cooldown = this.cd;
        cd6._unsetK(1642070016);
        var cd7: tool.Cooldown = this.cd;
        cd7._unsetK(1635778560);
        var cd8: tool.Cooldown = this.cd;
        cd8._unsetK(1637875712);
        this.dx = 0.0;
        this.dy = 0.0;
        this.frict = 0.3;
        this.sprite.resetGlowToBaseColor();
        var sprite: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite.dooku.cd == null || !sprite.dooku.cd.fastCheck.exists(1629487104)) {
            sprite.anim.state.setAnimationByName(0, "death", false);
        }
        this.head.visible = false;
        var cd9: tool.Cooldown = this.cd;
        cd9._setF(1629487104, 99999.0 * this.cd.baseFps, false);
        var cd10: tool.Cooldown = this.cd;
        cd10._setF(180355072, 99999.0 * this.cd.baseFps, false);
        var gc: GameCinematic = new GameCinematic();
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.counters.set("killedDookuBeast", 1);
        if (a != null && a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.VampireKiller)) {
            this._level.game.endGameAchievements.push(EAchievement.FEAT_VKILLER_KILL_DOOKU);
        }
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this._level.viewport.shakeReversedS(2.0, 2.0, 3.5), 0, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (e != this) {
                gc.cm.__add(() -> e.kill(), 0, null);
            }
        }
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Dracula_beast_die.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
        gc.cm.__add(function(): Void {
        }, 2000, null);
        gc.cm.__add(function(): Void {
        }, 3000, null);
        gc.cm.__add(() -> Audio.ME.stopMusic(null), 0, null);
        gc.cm.__add(() -> this.lvlDisp.stopThunder(), 0, null);
        gc.cm.__add(() -> this.giveAchievements(), 0, null);
        gc.cm.__add(function(): Void { this._level.game.hero.noDamageDuringBossBattle = null; }, 0, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public override function onDie(): Void {
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var kind: tool.InventItemKind;
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        var isTrainingOrBossRush: Bool = this._level.game.isTraining() || this._level.game.isBossRush();
        for (loot in this.loots) {
            switch ((loot : LootType)) {
                case InvItem(item):
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var itemKind: tool.InventItemKind;
                        itemKind = item.kind;
                        switch (itemKind) {
                            case Weapon(enumParam192):
                                enumParam = enumParam192;
                            case Active(enumParam193):
                                enumParam = enumParam193;
                            case Talisman(enumParam194):
                                enumParam = enumParam194;
                            case BagItem(enumParam195):
                                enumParam = enumParam195;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam196):
                                enumParam = enumParam196;
                            case PreciousLoot(enumParam197):
                                enumParam = enumParam197;
                            case Meta(enumParam198):
                                enumParam = enumParam198;
                            case Perk(enumParam199):
                                enumParam = enumParam199;
                            case Skin(enumParam200):
                                enumParam = enumParam200;
                            case Head(enumParam201):
                                enumParam = enumParam201;
                            case Aspect(enumParam202):
                                enumParam = enumParam202;
                            case BossRushStatueUnlock(enumParam203):
                                enumParam = enumParam203;
                        }
                        item._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item._itemData);
                    if (itemData.group == 9) {
                        enumParam = "BossRune1";
                        if (itemData.id != "BossRune1") {
                            enumParam = "BossRune2";
                            if (itemData.id != "BossRune2") {
                                enumParam = "BossRune3";
                                if (itemData.id != "BossRune3") {
                                    enumParam = "BossRune4";
                                    if (itemData.id != "BossRune4") {
                                        enumParam = "BossRune5";
                                        if (itemData.id == "BossRune5") {
                                            if (!isTrainingOrBossRush) {
                                                kind = item.kind;
                                                switch (kind) {
                                                    case Weapon(enumParam204):
                                                        enumParam = enumParam204;
                                                    case Active(enumParam205):
                                                        enumParam = enumParam205;
                                                    case Talisman(enumParam206):
                                                        enumParam = enumParam206;
                                                    case BagItem(enumParam207):
                                                        enumParam = enumParam207;
                                                    case __D_Passive:
                                                        enumParam = null;
                                                    case Consumable(enumParam208):
                                                        enumParam = enumParam208;
                                                    case PreciousLoot(enumParam209):
                                                        enumParam = enumParam209;
                                                    case Meta(enumParam210):
                                                        enumParam = enumParam210;
                                                    case Perk(enumParam211):
                                                        enumParam = enumParam211;
                                                    case Skin(enumParam212):
                                                        enumParam = enumParam212;
                                                    case Head(enumParam213):
                                                        enumParam = enumParam213;
                                                    case Aspect(enumParam214):
                                                        enumParam = enumParam214;
                                                    case BossRushStatueUnlock(enumParam215):
                                                        enumParam = enumParam215;
                                                }
                                                Main.ME.user.deathItem = enumParam;
                                            }
                                            this.loots.remove(loot);
                                            break;
                                        }
                                    } else {
                                        if (!isTrainingOrBossRush) {
                                            kind = item.kind;
                                            switch (kind) {
                                                case Weapon(enumParam216):
                                                    enumParam = enumParam216;
                                                case Active(enumParam217):
                                                    enumParam = enumParam217;
                                                case Talisman(enumParam218):
                                                    enumParam = enumParam218;
                                                case BagItem(enumParam219):
                                                    enumParam = enumParam219;
                                                case __D_Passive:
                                                    enumParam = null;
                                                case Consumable(enumParam220):
                                                    enumParam = enumParam220;
                                                case PreciousLoot(enumParam221):
                                                    enumParam = enumParam221;
                                                case Meta(enumParam222):
                                                    enumParam = enumParam222;
                                                case Perk(enumParam223):
                                                    enumParam = enumParam223;
                                                case Skin(enumParam224):
                                                    enumParam = enumParam224;
                                                case Head(enumParam225):
                                                    enumParam = enumParam225;
                                                case Aspect(enumParam226):
                                                    enumParam = enumParam226;
                                                case BossRushStatueUnlock(enumParam227):
                                                    enumParam = enumParam227;
                                            }
                                            Main.ME.user.deathItem = enumParam;
                                        }
                                        this.loots.remove(loot);
                                        break;
                                    }
                                } else {
                                    if (!isTrainingOrBossRush) {
                                        kind = item.kind;
                                        switch (kind) {
                                            case Weapon(enumParam228):
                                                enumParam = enumParam228;
                                            case Active(enumParam229):
                                                enumParam = enumParam229;
                                            case Talisman(enumParam230):
                                                enumParam = enumParam230;
                                            case BagItem(enumParam231):
                                                enumParam = enumParam231;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam232):
                                                enumParam = enumParam232;
                                            case PreciousLoot(enumParam233):
                                                enumParam = enumParam233;
                                            case Meta(enumParam234):
                                                enumParam = enumParam234;
                                            case Perk(enumParam235):
                                                enumParam = enumParam235;
                                            case Skin(enumParam236):
                                                enumParam = enumParam236;
                                            case Head(enumParam237):
                                                enumParam = enumParam237;
                                            case Aspect(enumParam238):
                                                enumParam = enumParam238;
                                            case BossRushStatueUnlock(enumParam239):
                                                enumParam = enumParam239;
                                        }
                                        Main.ME.user.deathItem = enumParam;
                                    }
                                    this.loots.remove(loot);
                                    break;
                                }
                            } else {
                                if (!isTrainingOrBossRush) {
                                    kind = item.kind;
                                    switch (kind) {
                                        case Weapon(enumParam240):
                                            enumParam = enumParam240;
                                        case Active(enumParam241):
                                            enumParam = enumParam241;
                                        case Talisman(enumParam242):
                                            enumParam = enumParam242;
                                        case BagItem(enumParam243):
                                            enumParam = enumParam243;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam244):
                                            enumParam = enumParam244;
                                        case PreciousLoot(enumParam245):
                                            enumParam = enumParam245;
                                        case Meta(enumParam246):
                                            enumParam = enumParam246;
                                        case Perk(enumParam247):
                                            enumParam = enumParam247;
                                        case Skin(enumParam248):
                                            enumParam = enumParam248;
                                        case Head(enumParam249):
                                            enumParam = enumParam249;
                                        case Aspect(enumParam250):
                                            enumParam = enumParam250;
                                        case BossRushStatueUnlock(enumParam251):
                                            enumParam = enumParam251;
                                    }
                                    Main.ME.user.deathItem = enumParam;
                                }
                                this.loots.remove(loot);
                                break;
                            }
                        } else {
                            if (!isTrainingOrBossRush) {
                                kind = item.kind;
                                switch (kind) {
                                    case Weapon(enumParam252):
                                        enumParam = enumParam252;
                                    case Active(enumParam253):
                                        enumParam = enumParam253;
                                    case Talisman(enumParam254):
                                        enumParam = enumParam254;
                                    case BagItem(enumParam255):
                                        enumParam = enumParam255;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam256):
                                        enumParam = enumParam256;
                                    case PreciousLoot(enumParam257):
                                        enumParam = enumParam257;
                                    case Meta(enumParam258):
                                        enumParam = enumParam258;
                                    case Perk(enumParam259):
                                        enumParam = enumParam259;
                                    case Skin(enumParam260):
                                        enumParam = enumParam260;
                                    case Head(enumParam261):
                                        enumParam = enumParam261;
                                    case Aspect(enumParam262):
                                        enumParam = enumParam262;
                                    case BossRushStatueUnlock(enumParam263):
                                        enumParam = enumParam263;
                                }
                                Main.ME.user.deathItem = enumParam;
                            }
                            this.loots.remove(loot);
                            break;
                        }
                    }
                default:
            }
        }
        super.onDie();
        if (this.head != null) {
            this.head.destroy();
        }
        if (this.magmaBall != null) {
            this.magmaBall.destroy();
        }
        if (this.alertGradients.length > 0) {
            for (ag in this.alertGradients) {
                if (ag != null && ag.parent != null) {
                    ag.parent.removeChild(ag);
                }
            }
        }
        if (this.alertSmokes.length > 0) {
            for (as in this.alertSmokes) {
                if (as != null && as.parent != null) {
                    as.parent.removeChild(as);
                }
            }
        }
        var flashBangMaskSpr: HSprite = this.flashBangMask.spr;
        if (flashBangMaskSpr != null && flashBangMaskSpr.parent != null) {
            flashBangMaskSpr.parent.removeChild(flashBangMaskSpr);
        }
        this.flashBangMask.proc.destroyed = true;
        this._level.game.data.stopGameTime = true;
        super.giveAchievements();
        if (!isTrainingOrBossRush) {
            this._level.game.endGameLoots = this.loots.copy();
            new KillDookuBeastCinem();
        } else {
            var value: Null<Float> = 0.5;
            var value2: Null<Float> = 0.2;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
            this._level.fx.heavyMobDeath(this, 9987943);
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            en.BodyPart.fromEntity(this, [535815], 2.0, cast 2, null, null, null, null, null);
            en.BodyPart.fromEntity(this, [12271937], 2.0, cast 2, null, null, null, null, null);
            this._level.viewport.cancelShake();
        }
    }

    public override function get_headX(): Float {
        if (this.sprite != null && this.sprite.headBone != null) {
            return this.cx * 24 + this.sprite.headBone.worldX * this.dir + this.xr * 24.0;
        }
        return super.get_headX();
    }

    public override function get_headY(): Float {
        if (this.sprite != null && this.sprite.headBone != null) {
            return this.cy * 24 + this.sprite.headBone.worldY - this.sprite.headBone.y + this.yr * 24.0;
        }
        return super.get_headY();
    }

    public function getJawX(): Float {
        return this.get_headX() + Math.cos(this.head.targetAngle * 0.01745329238) * 24.0 * 1.3;
    }

    public function getJawY(): Float {
        return this.get_headY() + 24.0 + Math.sin(this.head.targetAngle * 0.01745329238) * 24.0 * 1.3;
    }

    public function getLeftHandX(reverseDir: Bool = false): Float {
        var value: Float = this.cx * 24 + this.dookuHandOffset;
        var leftHandBoneWorldX: Float = this.sprite.leftHandBone.worldX;
        var dir: Int = (reverseDir ? -this.dir : this.dir);
        return value + (leftHandBoneWorldX * dir - this.sprite.leftHandBone.x) + this.xr * 24.0;
    }

    public function getLeftHandY(): Float {
        return this.cy * 24 + this.sprite.leftHandBone.worldY - this.sprite.leftHandBone.y + this.yr * 24.0;
    }

    public override function onLeaveMap(): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    @:analyzer(ignore)
    public override function initSkills(): Void {
        super.initSkills();
        this.laserInf = super.getOldSkillInfos("headLaser");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(this.laserInf);
        atk.ignoreInterrupt = true;
        atk.addSurroundingCircle(this.laserInf.radius);
        var announced:Bool=false;    atk.dynOnChargeStart = () -> {
            atk.playChargeSfx(null, null);
            this.sprite.lerpGlowColorTo(16759927, 16730441);
            var cd2: tool.Cooldown = this.cd;
            var frames2: Float = Math.ffloor(this.laserInf.charge * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1614807040);
            if (get2 == null || !(frames2 < get2.frames) || !(false:Bool)) {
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
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1614807040, frames2);
                        cd2.fastCheck.set(1614807040, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            announced = false;
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                sprite2.anim.state.setAnimationByName(0, "atkSmallLaserStart", false);
            }
            return;
        };    atk.dynOnCharging = function(fromMob: Float): Void {
            var announced5: Bool = announced;
            if (!announced5) {
                var chargeF2: Float = atk.chargeF;
                var framesToSec: Float = (chargeF2 > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
                if (framesToSec <= 0.32) {
                    this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                    announced = true;
                }
            }
        };    atk.dynOnExecute = (this_) -> {
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            var baseFps: Float;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite2.anim.state.setAnimationByName(0, "atkSmallLaserLoop", true);
                }
            }
            this.floatingPlatforms[this.actualTl[this.targetIndex].pf].addForce(cast(this.laserInf.props.move, Float));
            var this2: en.mob.boss.DookuBeast = this;
            this2.targetIndex++;
            {    var cd3: tool.Cooldown = this.cd;
                var cd2: tool.Cooldown = this.cd;
                var baseFps:Float=cast(this.laserInf.props.duration,Float)*this.bossRushModifiers.laserDurationMul*(this.get_diffReduc()*1.1)*cd2.baseFps;
                var frames3: Float = Math.ffloor(baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(192937984);
                if (get2 == null || !(frames3 < get2.frames) || !(false:Bool)) {
                    if (frames3 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames3;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(192937984, frames3);
                            cd3.fastCheck.set(192937984, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }}
            {    var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                var duration=cast(this.laserInf.props.duration,Float)*this.bossRushModifiers.laserDurationMul*this.get_diffReduc();
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.05, duration);
                }}
            this._level.viewport.shakeS(1.0, 1.0, 0.5);
            var value: Null<Float> = 0.15;
            var value2: Null<Float> = 0.3;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(16711680, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
            atk.playReleaseSfx(null, null);
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            var e: Event = audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
            e.holdWhile(this.isLasering, true, 0.2, null);
            this.sprite.resetGlowToBaseColor();
            this.head.unlockHead();
            return;
        };
        this.onHeroLaserInf = super.getOldSkillInfos("onHeroHeadLaser");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(this.onHeroLaserInf);
        atk1.ignoreInterrupt = true;
        atk1.addSurroundingCircle(this.onHeroLaserInf.radius);
        var announced1:Bool=false;    atk1.dynOnChargeStart = () -> {
            atk1.playChargeSfx(null, null);
            this.sprite.lerpGlowColorTo(16759927, 16730441, cast 6, cast 15);
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                sprite2.anim.state.setAnimationByName(0, "atkLaserLoad", false);
            }
            var value3: Float = this.headlaserTargetX / 24.0;
            this.head.targetAndLock(Std.int(value3), this._level.game.hero.cy);
            this.head.visible = false;
            announced1 = false;
            return;
        };    atk1.dynOnCharging = (this_) -> {
            var announced5: Bool = announced1;
            if (!announced5) {
                var chargeF2: Float = atk1.chargeF;
                var framesToSec: Float;
                if (chargeF2 > 0.0) {
                    framesToSec = atk1.framesToSec(atk1.chargeF);
                } else {
                    framesToSec = 0.0;
                }
                if (framesToSec <= 0.32) {
                    this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                    announced1 = true;
                }
            }
            return;
        };    atk1.dynOnExecute = function(fromMob: Float): Void {
            this.onLastAnimEnd = function():Void {
                this.head.visible = true;
                var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                var queue11: spine.AnimationState.EventQueue;
                var baseFps2: Float;
                var value4: Float;
                var n: Int;
                var n2: Int;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite3.anim.state.setAnimationByName(0, "atkLaserHit", false);
                    }
                }
                this.onLastAnimEnd = function() {
                    var queue11: Float;
                    var trackEntry: spine.AnimationState.TrackEntry;
                    var n: Int;
                    var n2: Int;
                    var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite2.anim.state.setAnimationByName(0, "idle", true);
                        }
                    }
                    this.onLastAnimEnd = null;
                };
                var headCX=this.headlaserTargetX/24.0; var headCX2=Std.int(headCX);
                var pf: en.inter.DookuBreakableFloor = this.getPfOnXPos(headCX2, false);
                if (pf != null) {
                    pf.addForce(cast(this.onHeroLaserInf.props.move,Float)*this.bossRushModifiers.bigLaserPlatformMoveMul);
                    pf.laserImpactFeedback();
                }
                {        var cd2: tool.Cooldown = this.cd;
                    var baseFps2:Float=cast(this.onHeroLaserInf.props.duration,Float)*this.cd.baseFps;
                    var ctlFrames = Math.ffloor(baseFps2 * 1000.0) / 1000.0;
                    var ctlInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(197132288);
                    if (ctlInst == null || !(ctlFrames < ctlInst.frames) || !(false:Bool)) {
                        if (ctlFrames <= 0.0 && ctlInst != null) {
                            if (ctlInst != null) {
                                cd2.cdList.remove(ctlInst);
                                ctlInst.frames = 0.0;
                                cd2.fastCheck.remove(ctlInst.k);
                            }
                        } else if (ctlInst != null) {
                            ctlInst.frames = ctlFrames;
                        } else {
                            var ctlItem = new tool.Cooldown.ToolCdInst(197132288, ctlFrames);
                            cd2.fastCheck.set(197132288, ctlItem);
                            cd2.cdList.push(ctlItem);
                        }
                    }}
                var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.3, cast(this.onHeroLaserInf.props.duration, Float));
                }
                this._level.viewport.shakeS(2.0, 2.0, cast(this.onHeroLaserInf.props.duration, Float));
                var value6: Null<Float> = 0.45;
                var value8:Null<Float>=cast(this.onHeroLaserInf.props.duration,Float)/1.5;
                if (value8 == null) {
                    value8 = 0.1;
                }
                if (value6 == null) {
                    value6 = 0.35;
                }
                this._level.fx.customMask(16711680, cast(value6, Float), 0.04, cast(value8, Float), cast(value8, Float) * 1.5, null);
                atk1.playReleaseSfx(null, null);
                var audioSource=this._level.lAudio;var soundLoader=hxd.Res.get_loader();         var e: Event = audioSource.playEvent((cast soundLoader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav",hxd.res.Sound):hxd.res.Sound), 0.65, null, null);
                e.holdWhile(this.isLasering, true, 0.2, null);
                this.head.unlockHead();
                this.head.waitSprFor(cast(this.onHeroLaserInf.props.duration, Float));
                var waitFor=cast(this.onHeroLaserInf.props.duration, Float)+this.onHeroLaserInf.lockAiAfter*this.get_diffReduc();this.resetAndWait(waitFor);
                var bossRushModifiers: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; } = this.bossRushModifiers;
                if (bossRushModifiers.enabled) {
                    this.delayer.addS(null, function() {
                        var duration2: Int = Std.int(this.headlaserTargetX / 24.0);
                        var pf: en.inter.DookuBreakableFloor = this.getPfOnXPos(duration2, false);
                        if (pf != null) {
                            pf.killPf(null);
                        }
                    }, this.bossRushModifiers.bigLaserPlatformDestroyDelay);
                    var floatingPlatform: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
                    if (pf != floatingPlatform && this.floatingPlatforms[1].cd.fastCheck.exists(834666496)) {
                        this.floatingPlatforms[1].respawn();
                    }
                }
            };
        };
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("targetHeadLaser");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk2.ignoreInterrupt = true;
        atk2.addSurroundingCircle(inf.radius);
        var announced2:Bool=false;    atk2.dynOnChargeStart = function(): Void {
            if (this.targetHLPf == null) {
                var value9: Float = inf.lockAiAfter * this.get_diffReduc();
                this.resetAndWait(value9);
            } else {
                atk2.playChargeSfx(null, null);
                this.sprite.lerpGlowColorTo(16759927, 16730441);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(1614807040, inf.charge * this.cd.baseFps, false);
                announced2 = false;
            }
        };    atk2.dynOnCharging = (this_) -> {
            var announced5: Bool = announced2;
            if (!announced5) {
                var chargeF2: Float = atk2.chargeF;
                var framesToSec: Float;
                if (chargeF2 > 0.0) {
                    framesToSec = atk2.framesToSec(atk2.chargeF);
                } else {
                    framesToSec = 0.0;
                }
                if (framesToSec <= 0.32) {
                    this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                    announced2 = true;
                }
            }
            return;
        };    atk2.dynOnExecute = function(fromMob: Float): Void {
            var duration2: Float;
            if (this.targetHLPf == null) {
                var waitFor=inf.lockAiAfter*this.get_diffReduc();
                this.resetAndWait(waitFor);
                return;
            }
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            duration2 = cast(inf.props.duration, Float);
            duration2 *= this.get_diffReduc();
            duration2 *= cd3.baseFps;
            var ctlFrames = Math.ffloor(duration2 * 1000.0) / 1000.0;
            var ctlInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(195035136);
            if (ctlInst == null || !(ctlFrames < ctlInst.frames) || !(false:Bool)) {
                if (ctlFrames <= 0.0 && ctlInst != null) {
                    if (ctlInst != null) {
                        cd2.cdList.remove(ctlInst);
                        ctlInst.frames = 0.0;
                        cd2.fastCheck.remove(ctlInst.k);
                    }
                } else if (ctlInst != null) {
                    ctlInst.frames = ctlFrames;
                } else {
                    var ctlItem = new tool.Cooldown.ToolCdInst(195035136, ctlFrames);
                    cd2.fastCheck.set(195035136, ctlItem);
                    cd2.cdList.push(ctlItem);
                }
            }
            this._level.viewport.shakeS(1.0, 1.0, 0.5);
            var value10: Null<Float> = 0.15;
            var value5: Null<Float> = 0.3;
            if (value5 == null) {
                value5 = 0.1;
            }
            if (value10 == null) {
                value10 = 0.35;
            }
            this._level.fx.customMask(16711680, cast(value10, Float), 0.04, cast(value5, Float), cast(value5, Float) * 1.5, null);
            atk2.playReleaseSfx(null, null);
            var audioSource=this._level.lAudio;var soundLoader=hxd.Res.get_loader();         var e: Event = audioSource.playEvent((cast soundLoader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav",hxd.res.Sound):hxd.res.Sound), 0.5, null, null);
            e.holdWhile(this.isLasering, true, 0.2, null);
            this.sprite.resetGlowToBaseColor();
            this.head.unlockHead();
            var value11: Float = cast(inf.props.duration, Float) * this.get_diffReduc();
            var lockAiAfter: Float = inf.lockAiAfter;
            var delayWait=value11+lockAiAfter*this.get_diffReduc(); this.resetAndWait(delayWait);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("screenFlight");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk3.ignoreInterrupt = true;
        atk3.addSurroundingCircle(inf1.radius);
        atk3.chargeMul = this.get_diffReduc();    atk3.dynOnChargeStart = () -> {
            var tPf: en.inter.DookuBreakableFloor = this.getPfOnXPos(this._level.game.hero.cx);
            if (tPf != null) {
                var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                var obtain: spine.AnimationState.TrackEntry;
                var dyn6: Dynamic;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite3.anim.state.setAnimationByName(0, "goUp", false);
                    }
                }
                atk3.playChargeSfx(null, null);
                this.frict = 1.0;
                this.cancelVelocities();
                this.cameraTrackingDisabled = true;
                this.cleanDOT();
                this.removeAllAffects(94);
                for (ammo in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                    if (ammo.snappedEnt != null && Std.is(ammo.snappedEnt, en.Mob)) {
                        ammo.fallFromEntity(true);
                    }
                }
                this.onLastAnimEnd = () -> {
                    var length6: spine.AnimationState.TrackEntry;
                    var dyn6: Int;
                    var nextDir=1;    if (this.onDirChange != null && this.dir != nextDir) {
                        this.onDirChange(nextDir);
                    }
                    @:bypassAccessor this.dir = nextDir;
                    this.onLastAnimEnd = null;
                    this.head.visible = false;
                    this.hei = 60.0;
                    this.radius = 96.0;
                    atk3.playReleaseSfx(null, null);
                    this.stompFxWarningMid=this._level.fx.playDookuAnim(this.sbDookuFx,"fxOutsideWarning/fxOutsideWarning",this._level.viewport.x-this._level.viewport.wid/2.0+96.0,(tPf==this.floatingPlatforms[1]?tPf.attractPoint.cy+3:tPf.attractPoint.cy)*24,1);
                    @:bypassAccessor this.stompFxWarningMid.rotation = -Math.PI / 2.0;
                    var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite2.anim.state.setAnimationByName(0, "atkDashDestrPlatform", true);
                        }
                    }
                    var tPf2: en.inter.DookuBreakableFloor = tPf;
                    var value6: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
                    if (tPf2 == value6) {
                        var n3: Int = this.floatingPlatforms[0].get_rightX() - 50;
                        this.setPosCase(n3, tPf.attractPoint.cy + 3, null, null);
                        var floatingPlatform2: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
                        floatingPlatform2.target(atk3.chargeF>0.0?atk3.framesToSec(atk3.chargeF):0.0);
                    } else {
                        var n4: Int = this.floatingPlatforms[0].get_rightX() - 50;
                        this.setPosCase(n4, tPf.attractPoint.cy - 1, null, null);
                        var floatingPlatform3: en.inter.DookuBreakableFloor = this.floatingPlatforms[0];
                        floatingPlatform3.target(atk3.chargeF>0.0?atk3.framesToSec(atk3.chargeF):0.0);
                        var floatingPlatform4: en.inter.DookuBreakableFloor = this.floatingPlatforms[2];
                        floatingPlatform4.target(atk3.chargeF>0.0?atk3.framesToSec(atk3.chargeF):0.0);
                        if (this.floatingPlatforms[1].cd.fastCheck.exists(834666496)) {
                            this.floatingPlatforms[1].respawn();
                        }
                    }
                    this._level.fx.attackAnnounceOutOfScreen(this, null, null, this._level.viewport);
                    this.cancelVelocities();
                    var fx3: Fx = this._level.fx;
                    fx3.dookuFlightScreenPreview((this.cx+this.xr)*24.0,tPf==this.floatingPlatforms[1]?(this.cy+this.yr)*24.0-this.hei*0.5:(this.cy+this.yr)*24.0-this.hei*0.5+72.0,0.0,2400.0,1.0,3480693);
                    return;
                };
            } else {
                this.resetAction();
            }
            return;
        };    atk3.dynOnExecute = (inf) -> {
            this.cancelVelocities();
            var value15: Float = cast(inf1.props.duration, Float) * this.get_diffReduc();
            this.setAffectS(5, value15);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var frames4: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.get_diffReduc() * cd3.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1642070016);
            if (get2 == null || !(frames4 < get2.frames) || !(false:Bool)) {
                if (frames4 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames4;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1642070016, frames4);
                        cd2.fastCheck.set(1642070016, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.dx = cast(inf1.props.speed, Float);
            this.dy = 0.0;
            return;
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("platformStompFromBg");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk4.ignoreInterrupt = true;
        atk4.addSurroundingCircle(inf2.radius);
        atk4.chargeMul = this.get_diffReduc();    atk4.dynOnChargeStart = () -> {
            atk4.playChargeSfx(null, null);
            if (this.targetStpPf == null) {
                this.resetAndWait(inf2.lockAiAfter);
            }
            this._level.fx.attackAnnounceOutOfScreen(null, this.targetStpPf.get_pfCenterX(), this._level.viewport.y - this._level.viewport.hei / 2.0 - 1200.0, this._level.viewport);
            var fx2: Fx = this._level.fx;
            var sbDookuFx: HSpriteBatch = this.sbDookuFx;
            var pfCenterX: Float = this.targetStpPf.get_pfCenterX();
            this.stompFxWarningTop = fx2.playDookuAnim(sbDookuFx, "fxOutsideWarning/fxOutsideWarning", pfCenterX, this._level.viewport.y - this._level.viewport.hei / 2.0 + 96.0, 1);
            return;
        };    atk4.dynOnExecute = function(fromMob: Float): Void {
            if (this.targetStpPf == null) {
                this.resetAndWait(inf2.lockAiAfter);
                this.stompFxWarningTop = null;
            }
            var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
            var tracks8: Array<Dynamic>;
            var length11: Int;
            var animation5: spine.Animation;
            var timelinesRotation5: Array<Float>;
            var n5: spine.AnimationState.TrackEntry;
            var n6: Int;
            var n7: Int;
            var value16: Int;
            if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite5.anim.state.setAnimationByName(0, "atkLandingPlatformImpactFromtop", false);
                }
            }
            var n8: Int = Std.int(this.targetStpPf.get_pfCenterX() / 24.0);
            var floorY: Int = this.targetStpPf.get_floorY();
            this.setPosCase(n8, floorY, null, null);
            atk4.playReleaseSfx(null, null);
            this.targetStpPf.addForce(1.0);
            var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                gameController.parent.gc.rumble(0.3, 0.2);
            }
            this.onLastAnimEnd = function() {
                var n5: Int;
                var n6: spine.AnimationState.TrackEntry;
                this.stompFxWarningTop = null;
                var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
                var objects8: Array<Dynamic>;
                var value4: Float;
                var n9: Int;
                var n10: Int;
                if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite4.anim.state.setAnimationByName(0, "atkLandingPlatformPostimpact", false);
                    }
                }
                this._level.fx.playDookuAnim(this.sbDookuFx, "fxAtkLandingPlateform/fxAtkLandingPlatformImpact", this.targetStpPf.get_pfCenterX(), (this.targetStpPf.get_floorY() + 1) * 24, 1);
                var r: Float = cast(inf2.props.distance, Float) * 24.0;
                var a: tool.Area = new tool.Area(r, null);
                a.setAbsolutePos(this.targetStpPf.get_pfCenterX(), this.targetStpPf.get_floorY() * 24);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var flag2: Bool;
                    if (e1 != this && e1.life > 0) {
                        if (e1.life > 0 && !e1.destroyed) {
                            if (e1.useRectHitbox) {
                                if (a.isCircle) {
                                    var rpHit0Var17: Float;
                                    if (a.relativeTo == null) {
                                        rpHit0Var17 = a.x;
                                    } else {
                                        var rpHit0Relativeto2: Entity;
                                        rpHit0Relativeto2 = a.relativeTo;
                                        rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit0Var22: Bool;
                                    if (rpHit0Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var rpHit0Var64: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var64 = a.x;
                                        } else {
                                            var rpHit0Relativeto3: Entity;
                                            rpHit0Relativeto3 = a.relativeTo;
                                            rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        rpHit0Var22 = rpHit0Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        rpHit0Var22 = false;
                                    }
                                    var rpHit0Var26: Bool;
                                    if (rpHit0Var22) {
                                        var rpHit0Var95: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var95 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto4: Entity;
                                                rpHit0Relativeto4 = a.relativeTo;
                                                rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit0Relativeto5: Entity;
                                                rpHit0Relativeto5 = a.relativeTo;
                                                rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + a.y;
                                            }
                                        }
                                        rpHit0Var26 = rpHit0Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        rpHit0Var26 = false;
                                    }
                                    if (rpHit0Var26) {
                                        var rpHit0Var153: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var153 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto6: Entity;
                                                rpHit0Relativeto6 = a.relativeTo;
                                                rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit0Relativeto7: Entity;
                                                rpHit0Relativeto7 = a.relativeTo;
                                                rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + a.y;
                                            }
                                        }
                                        flag2 = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag2 = false;
                                    }
                                } else {
                                    var rpHit0Var215: Float;
                                    if (a.relativeTo == null) {
                                        rpHit0Var215 = a.x;
                                    } else {
                                        var rpHit0Relativeto8: Entity;
                                        rpHit0Relativeto8 = a.relativeTo;
                                        rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit0Var266: Bool;
                                    if (rpHit0Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx * 0.5) {
                                        var rpHit0Var241: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var241 = a.x;
                                        } else {
                                            var rpHit0Relativeto9: Entity;
                                            rpHit0Relativeto9 = a.relativeTo;
                                            rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        rpHit0Var266 = rpHit0Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx * 0.5;
                                    } else {
                                        rpHit0Var266 = false;
                                    }
                                    var rpHit0Var321: Bool;
                                    if (rpHit0Var266) {
                                        var rpHit0Var268: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var268 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto10: Entity;
                                                rpHit0Relativeto10 = a.relativeTo;
                                                rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit0Relativeto11: Entity;
                                                rpHit0Relativeto11 = a.relativeTo;
                                                rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + a.y;
                                            }
                                        }
                                        rpHit0Var321 = rpHit0Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.heiPx * 0.5;
                                    } else {
                                        rpHit0Var321 = false;
                                    }
                                    if (rpHit0Var321) {
                                        var rpHit0Var323: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var323 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto12: Entity;
                                                rpHit0Relativeto12 = a.relativeTo;
                                                rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit0Relativeto13: Entity;
                                                rpHit0Relativeto13 = a.relativeTo;
                                                rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + a.y;
                                            }
                                        }
                                        flag2 = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                                    } else {
                                        flag2 = false;
                                    }
                                }
                            } else {
                                if (a.isCircle) {
                                    var rpHit0Var16: Float;
                                    if (a.relativeTo == null) {
                                        rpHit0Var16 = a.x;
                                    } else {
                                        var rpHit0Relativeto14: Entity;
                                        rpHit0Relativeto14 = a.relativeTo;
                                        rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit0Var396: Float;
                                    if (a.relativeTo == null) {
                                        rpHit0Var396 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var rpHit0Relativeto15: Entity;
                                            rpHit0Relativeto15 = a.relativeTo;
                                            rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var rpHit0Relativeto16: Entity;
                                            rpHit0Relativeto16 = a.relativeTo;
                                            rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + a.y;
                                        }
                                    }
                                    var rpHit0Var438: Float;
                                    rpHit0Var438 = (e1.cx + e1.xr) * 24.0;
                                    var rpHit0Var448: Float;
                                    rpHit0Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                    flag2 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                                } else {
                                    var rpHit0Var476: Float;
                                    if (a.relativeTo == null) {
                                        rpHit0Var476 = a.x;
                                    } else {
                                        var rpHit0Relativeto17: Entity;
                                        rpHit0Relativeto17 = a.relativeTo;
                                        rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit0Var534: Bool;
                                    if ((e1.cx + e1.xr) * 24.0 >= rpHit0Var476 - a.widPx * 0.5 - e1.radius * 0.75) {
                                        var rpHit0Var506: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var506 = a.x;
                                        } else {
                                            var rpHit0Relativeto18: Entity;
                                            rpHit0Relativeto18 = a.relativeTo;
                                            rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        rpHit0Var534 = (e1.cx + e1.xr) * 24.0 < rpHit0Var506 + a.widPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        rpHit0Var534 = false;
                                    }
                                    var rpHit0Var592: Bool;
                                    if (rpHit0Var534) {
                                        var rpHit0Var537: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var537 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto19: Entity;
                                                rpHit0Relativeto19 = a.relativeTo;
                                                rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit0Relativeto20: Entity;
                                                rpHit0Relativeto20 = a.relativeTo;
                                                rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + a.y;
                                            }
                                        }
                                        rpHit0Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit0Var537 - a.heiPx * 0.5 - e1.radius * 0.75;
                                    } else {
                                        rpHit0Var592 = false;
                                    }
                                    if (rpHit0Var592) {
                                        var rpHit0Var595: Float;
                                        if (a.relativeTo == null) {
                                            rpHit0Var595 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto21: Entity;
                                                rpHit0Relativeto21 = a.relativeTo;
                                                rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit0Relativeto22: Entity;
                                                rpHit0Relativeto22 = a.relativeTo;
                                                rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + a.y;
                                            }
                                        }
                                        flag2 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + a.heiPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        flag2 = false;
                                    }
                                }
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e1);
                    }
                }
                this.cameraTrackingDisabled = false;
                this.onLastAnimEnd = function() {
                    var animation5: spine.AnimationState.TrackEntry;
                    var tracks8: spine.AnimationState.TrackEntry;
                    var n10: Int;
                    var timelinesRotation5: spine.Event;
                    var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                    var value13: Float;
                    var trackEntry: spine.AnimationState.TrackEntry;
                    var dyn4: Dynamic;
                    if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite3.anim.state.setAnimationByName(0, "atkLandingPlatformEnd", false);
                        }
                    }
                    this.onLastAnimEnd = function() {
                        var animation5: spine.AnimationState.TrackEntry;
                        var length11: spine.AnimationState.TrackEntry;
                        var objects8: Float;
                        var value13: Float;
                        var trackEntry: spine.AnimationState.TrackEntry;
                        var dyn4: Int;
                        var queue22: Int;
                        var n5: Int;
                        var n9: Int;
                        var n7: Int;
                        var timelinesRotation5: spine.Event;
                        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                            {
                                sprite2.anim.state.setAnimationByName(0, "idle", true);
                            }
                        }
                        this.onLastAnimEnd = null;
                        var value16: Float = inf2.lockAiAfter * this.get_diffReduc();
                        this.resetAndWait(value16);
                    };
                };
            };
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("platformStomp");
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk5.addSurroundingCircle(inf3.radius);
        var announced3:Bool=false;    atk5.dynOnChargeStart = function(): Void {
            if (this.targetStpPf == null) {
                this.resetAndWait(inf3.lockAiAfter);
                return;
            }
            atk5.playChargeSfx(null, null);
            announced3 = false;
            this.basePos = new tool.CPoint(this.cx, this.cy);
            var sprite6: en.mob.boss.DookuBeastSpr = this.sprite;
            var queue30: spine.AnimationState.EventQueue;
            var objects13: Array<Dynamic>;
            var dyn14: Dynamic;
            var n2: Int;
            var n11: Int;
            if (sprite6.dooku.cd == null || !sprite6.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite6.anim.state.setAnimationByName(0, "atkLandingPlatformLoad", false);
                }
            }
            this.onLastAnimEnd = function() {
                var queue30: spine.AnimationState.TrackEntry;
                var n11: Int;
                var event2: spine.Event;
                var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
                var trackEntry2: spine.AnimationState.TrackEntry;
                var objects9: Array<Dynamic>;
                var value13: Float;
                var listeners5: Array<Dynamic>;
                var n12: Int;
                if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite5.anim.state.setAnimationByName(0, "atkLandingPlatformImpact", false);
                    }
                }
                this.targetStpPf.addForce(2.0);
                var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.2, 0.2);
                }
                atk5.playReleaseSfx(null, null);
                var r: Float = cast(inf3.props.distance, Float) * 24.0;
                var a: tool.Area = new tool.Area(r, null);
                a.setAbsolutePos(this.targetStpPf.get_pfCenterX(), this.targetStpPf.get_floorY() * 24);
                this._level.fx.playDookuAnim(this.sbDookuFx, "fxAtkLandingPlateform/fxAtkLandingPlatformImpact", this.targetStpPf.get_pfCenterX(), this.targetStpPf.get_floorY() * 24, 1);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team2: tool.Team = this._team;
                    e = team2.opponentsIterator.reset(team2);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var flag3: Bool;
                    if (e1 != this && e1.life > 0) {
                        if (e1.life > 0 && !e1.destroyed) {
                            if (e1.useRectHitbox) {
                                if (a.isCircle) {
                                    var rpHit1Var17: Float;
                                    if (a.relativeTo == null) {
                                        rpHit1Var17 = a.x;
                                    } else {
                                        var rpHit1Relativeto2: Entity;
                                        rpHit1Relativeto2 = a.relativeTo;
                                        rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit1Var22: Bool;
                                    if (rpHit1Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var rpHit1Var64: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var64 = a.x;
                                        } else {
                                            var rpHit1Relativeto3: Entity;
                                            rpHit1Relativeto3 = a.relativeTo;
                                            rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        rpHit1Var22 = rpHit1Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        rpHit1Var22 = false;
                                    }
                                    var rpHit1Var26: Bool;
                                    if (rpHit1Var22) {
                                        var rpHit1Var95: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var95 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto4: Entity;
                                                rpHit1Relativeto4 = a.relativeTo;
                                                rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit1Relativeto5: Entity;
                                                rpHit1Relativeto5 = a.relativeTo;
                                                rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + a.y;
                                            }
                                        }
                                        rpHit1Var26 = rpHit1Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        rpHit1Var26 = false;
                                    }
                                    if (rpHit1Var26) {
                                        var rpHit1Var153: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var153 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto6: Entity;
                                                rpHit1Relativeto6 = a.relativeTo;
                                                rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit1Relativeto7: Entity;
                                                rpHit1Relativeto7 = a.relativeTo;
                                                rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + a.y;
                                            }
                                        }
                                        flag3 = rpHit1Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    var rpHit1Var215: Float;
                                    if (a.relativeTo == null) {
                                        rpHit1Var215 = a.x;
                                    } else {
                                        var rpHit1Relativeto8: Entity;
                                        rpHit1Relativeto8 = a.relativeTo;
                                        rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit1Var266: Bool;
                                    if (rpHit1Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx * 0.5) {
                                        var rpHit1Var241: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var241 = a.x;
                                        } else {
                                            var rpHit1Relativeto9: Entity;
                                            rpHit1Relativeto9 = a.relativeTo;
                                            rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        rpHit1Var266 = rpHit1Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx * 0.5;
                                    } else {
                                        rpHit1Var266 = false;
                                    }
                                    var rpHit1Var321: Bool;
                                    if (rpHit1Var266) {
                                        var rpHit1Var268: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var268 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto10: Entity;
                                                rpHit1Relativeto10 = a.relativeTo;
                                                rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit1Relativeto11: Entity;
                                                rpHit1Relativeto11 = a.relativeTo;
                                                rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + a.y;
                                            }
                                        }
                                        rpHit1Var321 = rpHit1Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.heiPx * 0.5;
                                    } else {
                                        rpHit1Var321 = false;
                                    }
                                    if (rpHit1Var321) {
                                        var rpHit1Var323: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var323 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto12: Entity;
                                                rpHit1Relativeto12 = a.relativeTo;
                                                rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit1Relativeto13: Entity;
                                                rpHit1Relativeto13 = a.relativeTo;
                                                rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + a.y;
                                            }
                                        }
                                        flag3 = rpHit1Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                                    } else {
                                        flag3 = false;
                                    }
                                }
                            } else {
                                if (a.isCircle) {
                                    var rpHit1Var16: Float;
                                    if (a.relativeTo == null) {
                                        rpHit1Var16 = a.x;
                                    } else {
                                        var rpHit1Relativeto14: Entity;
                                        rpHit1Relativeto14 = a.relativeTo;
                                        rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit1Var396: Float;
                                    if (a.relativeTo == null) {
                                        rpHit1Var396 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto15: Entity;
                                            rpHit1Relativeto15 = a.relativeTo;
                                            rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var rpHit1Relativeto16: Entity;
                                            rpHit1Relativeto16 = a.relativeTo;
                                            rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + a.y;
                                        }
                                    }
                                    var rpHit1Var438: Float;
                                    rpHit1Var438 = (e1.cx + e1.xr) * 24.0;
                                    var rpHit1Var448: Float;
                                    rpHit1Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                    flag3 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                                } else {
                                    var rpHit1Var476: Float;
                                    if (a.relativeTo == null) {
                                        rpHit1Var476 = a.x;
                                    } else {
                                        var rpHit1Relativeto17: Entity;
                                        rpHit1Relativeto17 = a.relativeTo;
                                        rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var rpHit1Var534: Bool;
                                    if ((e1.cx + e1.xr) * 24.0 >= rpHit1Var476 - a.widPx * 0.5 - e1.radius * 0.75) {
                                        var rpHit1Var506: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var506 = a.x;
                                        } else {
                                            var rpHit1Relativeto18: Entity;
                                            rpHit1Relativeto18 = a.relativeTo;
                                            rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + a.x * a.relativeTo.dir;
                                        }
                                        rpHit1Var534 = (e1.cx + e1.xr) * 24.0 < rpHit1Var506 + a.widPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        rpHit1Var534 = false;
                                    }
                                    var rpHit1Var592: Bool;
                                    if (rpHit1Var534) {
                                        var rpHit1Var537: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var537 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto19: Entity;
                                                rpHit1Relativeto19 = a.relativeTo;
                                                rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit1Relativeto20: Entity;
                                                rpHit1Relativeto20 = a.relativeTo;
                                                rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + a.y;
                                            }
                                        }
                                        rpHit1Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit1Var537 - a.heiPx * 0.5 - e1.radius * 0.75;
                                    } else {
                                        rpHit1Var592 = false;
                                    }
                                    if (rpHit1Var592) {
                                        var rpHit1Var595: Float;
                                        if (a.relativeTo == null) {
                                            rpHit1Var595 = a.y;
                                        } else {
                                            if (a.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto21: Entity;
                                                rpHit1Relativeto21 = a.relativeTo;
                                                rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                            } else {
                                                var rpHit1Relativeto22: Entity;
                                                rpHit1Relativeto22 = a.relativeTo;
                                                rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + a.y;
                                            }
                                        }
                                        flag3 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit1Var595 + a.heiPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        flag3 = false;
                                    }
                                }
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, e1);
                    }
                }
                this.onLastAnimEnd = function() {
                    var trackEntry2: spine.AnimationState.TrackEntry;
                    var value13: Float;
                    var queue30: spine.AnimationState.TrackEntry;
                    var listeners5: Int;
                    var event2: spine.Event;
                    var n2: Int;
                    var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
                    var value11: spine.AnimationState.TrackEntry;
                    var trackEntry3: spine.AnimationState.TrackEntry;
                    var value17: Float;
                    var n13: Int;
                    var n14: Int;
                    var trackEntry4: spine.AnimationState.TrackEntry;
                    var n15: Int;
                    var n16: Int;
                    var n: Int;
                    var n10: Int;
                    var n17: Int;
                    var n18: Int;
                    if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite4.anim.state.setAnimationByName(0, "atkLandingPlatformPostimpact", false);
                        }
                    }
                    this.onLastAnimEnd = function() {
                        var trackEntry2: spine.AnimationState.TrackEntry;
                        var value11: spine.AnimationState.TrackEntry;
                        var trackEntry3: spine.AnimationState.TrackEntry;
                        var value17: Float;
                        var value13: Float;
                        var queue30: spine.AnimationState.TrackEntry;
                        var n13: Int;
                        var n14: Int;
                        var trackEntry4: spine.AnimationState.TrackEntry;
                        var n15: Int;
                        var n16: Int;
                        var n: Int;
                        var listeners5: Int;
                        var n10: Int;
                        var n17: Int;
                        var n18: Int;
                        var event2: spine.Event;
                        var n2: Int;
                        var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                        var dyn4: Dynamic;
                        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                            {
                                sprite3.anim.state.setAnimationByName(0, "atkLandingPlatformEnd", false);
                            }
                        }
                        this.onLastAnimEnd = function() {
                            var trackEntry2: spine.AnimationState.TrackEntry;
                            var objects9: Float;
                            var value13: Float;
                            var queue30: spine.AnimationState.TrackEntry;
                            var dyn4: Int;
                            var queue35: spine.AnimationState.TrackEntry;
                            var objects13: Int;
                            var dyn14: Int;
                            var n12: Int;
                            var event2: spine.Event;
                            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                                {
                                    sprite2.anim.state.setAnimationByName(0, "idle", true);
                                }
                            }
                            this.onLastAnimEnd = null;
                            var value16: Float = inf3.lockAiAfter * this.get_diffReduc();
                            this.resetAndWait(value16);
                        };
                    };
                };
            };
        };    atk5.dynOnCharging = (atk) -> {
            if (this.targetStpPf != null) {
                var value12: Float = this.basePos.cx * 24;
                var newFootX: Int = Std.int(value12 + (this.targetStpPf.get_pfCenterX() - value12) * atk);
                var value7: Float = this.basePos.cy * 24;
                var newFootY: Int = Std.int(value7 + (this.targetStpPf.get_floorY() * 24 - value7) * atk);
                this.setPosPixel(newFootX, newFootY);
                var announced7: Bool = announced3;
                if (!announced7) {
                    var chargeF2: Float = atk5.chargeF;
                    var framesToSec2: Float;
                    if (chargeF2 > 0.0) {
                        framesToSec2 = atk5.framesToSec(atk5.chargeF);
                    } else {
                        framesToSec2 = 0.0;
                    }
                    if (framesToSec2 <= 0.32) {
                        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 48.0, null);
                        announced3 = true;
                    }
                }
            }
            return;
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("wallRocks");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk6.ignoreInterrupt = true;
        atk6.addSurroundingCircle(inf4.radius);    atk6.dynOnExecute = function(fromMob: Float): Void {
            var scaled:Float=(cast(inf4.props.count,Int):Float)*this.get_diffMult()*this.bossRushModifiers.wallRocksCountMul;var rockCount=Std.int(scaled);
            var spawnInterval: Float = cast(inf4.props.duration, Float) / rockCount;
            atk6.playReleaseSfx(null, null);
            for (i in 0...rockCount) {
                var launch1:(Float,Float,Float,Int,?Bool)->Void;var launch2:(Float,Float,Float,Int,?Bool)->Void;            var leftHandX: Float = this.getLeftHandX(true);
                var rseed2: Rand = this.rseed;
                var seed2: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = seed2;
                var x:Float = leftHandX + (-12 + ((Std.int(seed2) & 1073741823) : Int) % 25);
                var leftHandY: Float = this.getLeftHandY();
                var rseed3: Rand = this.rseed;
                var seed3: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed3;
                var y:Float = leftHandY + (-12 + ((Std.int(seed3) & 1073741823) : Int) % 25);
                var rseed4: Rand = this.rseed;
                var inf6: Rows.MobSkillRow;
                inf6 = inf4;
                var propsSpeed: Float = cast(inf6.props.speed, Float);
                var inf7: Rows.MobSkillRow;
                inf7 = inf4;
                var propsDistance: Float = cast(inf7.props.distance, Float);
                var seed4: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = seed4;
                var vel: Float = (propsSpeed + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (propsDistance - propsSpeed)) * this.get_wallDir();
                var dmg: Dynamic = inf4.power;
                var delayer2: Delayer = this.delayer;
                var fn: (Void -> Void);
                launch1=this.createRock;var rockDmg=cast(dmg,Int);fn=function():Void{launch1(x,y,vel,rockDmg);};
                var rseed5: Rand = this.rseed;
                var seed5: Float = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = seed5;
                delayer2.addS(null, fn, spawnInterval * i * (0.8 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999) * this.get_diffReduc());
                var bossRushModifiers: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; };
                bossRushModifiers = this.bossRushModifiers;
                if (bossRushModifiers.enabled && i == rockCount - 1) {
                    var delayer3: Delayer = this.delayer;
                    var fn2: (Void -> Void);
                    launch2=this.createRock;var rockDmg=cast(dmg,Int);fn2=function():Void{launch2(x,y,vel,rockDmg,true);};
                    var propsDuration: Null<Float> = inf4.props.duration;
                    var rseed6: Rand = this.rseed;
                    var seed6: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                    rseed6.seed = seed6;
                    delayer3.addS(null, fn2, cast(propsDuration, Float) + spawnInterval * (0.8 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999) * this.get_diffReduc());
                }
            }
            var e: Event = this._level.lAudio.playEvent(hxd.Res.load(inf4.sfxCharge).toSound(), 0.2, null, null);
            e.holdWhile(() -> this.onWall, true, 0.2, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1635778560,cast(inf4.props.duration, Float)*this.cd.baseFps,false);
            var waitTime=cast(inf4.props.duration,Float)+inf4.lockAiAfter*this.get_diffReduc();this.resetAndWait(waitTime);
        };
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("grabWall");
        var s: OldSkill = super.createOldSkill(inf5.id, null);
        s.ignoreInterrupt = true;
        s.setTimers(inf5.charge, inf5.coolDown, inf5.lockAiAfter);    s.dynOnChargeStart = function() {
            this.pickedWallIdx = this.getClosestWallPos();
            this.pickedWallIdx = this.get_otherWallIdx();
            var dir: Int = (this.get_wallDir() >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.basePos = new tool.CPoint(this.cx, this.cy);
            var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
            if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
                arg0Sprite.anim.state.setAnimationByName(0, "hangTheTowerLoad", false);
            }
        };    s.dynOnCharging = function(fromMob: Float): Void {
            if (fromMob > 0.65) {
                var lerpR: Float = (fromMob - 0.65) / 0.35;
                var value18: Float = this.basePos.cx * 24;
                var newFootX: Int = Std.int(value18 + (this.wallPos[this.pickedWallIdx].cx * 24 - value18) * lerpR);
                var value19: Float = this.basePos.cy * 24;
                var newFootY: Int = Std.int(value19 + (this.wallPos[this.pickedWallIdx].cy * 24 - value19) * lerpR);
                this.setPosPixel(newFootX, newFootY);
            }
            var flag4: Bool;
            if (fromMob > 0.86) {
                var value20: Float = this.cx + this.xr;
                var seed3: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value21: Float = this.wallPos[this.pickedWallIdx].cx + 0.5;
                var value22: Float = this.wallPos[this.pickedWallIdx].cy + 0.5;
                flag4 = Math.sqrt((value20 - value21) * (value20 - value21) + (seed3 - value22) * (seed3 - value22)) < 7.2;
            } else {
                flag4 = false;
            }
            var maySpawn:Bool;if(flag4){var c=this.cd;var time=this.cd.baseFps;var running:Bool;if(c.fastCheck.exists(1644167168)){running=true;}else{c._setF(1644167168,time,false);running=false;}maySpawn=!running;}else maySpawn=false;if(maySpawn){
                this._level.fx.dispShockWave(this.getLeftHandX(true) + 24 * this.dir, this.getLeftHandY() + 24.0, 120.0, null, null);
                this._level.fx.stoneExplosion(this.getLeftHandX(true) + 24 * this.dir, this.getLeftHandY(), 120.0, 14211288, null, null);
                this._level.fx.shockwave(this.getLeftHandX(true) + 24 * this.dir, this.getLeftHandY(), 120.0);
                var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.8, 0.15);
                }
                s.playChargeSfx(null, null);
            }
        };    s.dynOnExecute = function(_arg: Float) {
            this.onWall = true;
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.WallRocks;
            this.curAction = en.mob.boss.DookuBeastAction.Idle;
            this.pickNextAction();
        };
        this.mobSpawnInf = super.getOldSkillInfos("spawnMobs");
        var s1: OldSkill = super.createOldSkill(this.mobSpawnInf.id, null);
        s1.ignoreInterrupt = true;
        s1.setTimers(this.mobSpawnInf.charge, this.mobSpawnInf.coolDown, this.mobSpawnInf.lockAiAfter);
        s1.chargeMul = this.get_diffReduc();    s1.dynOnChargeStart = function() {
            Audio.ME.playUIEvent(hxd.Res.load(this.mobSpawnInf.sfxCharge).toSound(), null);
            this.onScream();
        };    s1.dynOnCharging = function(r): Void { this._level.viewport.shakeS(0.3, 0.3, 0.4); };    s1.dynOnExecute = function(fromMob: Float): Void {
            this.head.visible = false;
            var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
            var queue18: spine.AnimationState.EventQueue;
            var queue19: spine.AnimationState.EventQueue;
            var data4: spine.AnimationStateData;
            var value14: Float;
            var n19: Int;
            if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite4.anim.state.setAnimationByName(0, "callMobs", false);
                }
            }
            this.onLastAnimEnd = function() {
                var n19: Int;
                s1.playReleaseSfx(null, null);
                var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                var n20: Int;
                var n21: Int;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite3.anim.state.setAnimationByName(0, "callMobsEnd", false);
                    }
                }
                var value24: Null<Float> = 0.35;
                var value25: Null<Float> = 0.4;
                if (value25 == null) {
                    value25 = 0.1;
                }
                if (value24 == null) {
                    value24 = 0.35;
                }
                this._level.fx.customMask(6858958, cast(value24, Float), 0.04, cast(value25, Float), cast(value25, Float) * 1.5, null);
                var rlist: RandList<String> = new RandList(this.rseed.random, cast null);
                rlist.add("BoneThrower", 1);
                rlist.add("Merman", 1);
                var bossLevel: Int = this.bossLevel;
                var n22: Null<Int>;
                var n23: Null<Int>;
                var n24: Null<Int>;
                if(bossLevel>2 || this.get_hardMode()){
                    rlist.add("HauntedArmor",this.get_hardMode()?2:1);
                    rlist.add("LancerPurple",this.get_hardMode()?2:1);
                    rlist.add("Werewolf",this.get_hardMode()?2:1);
                }
                for (m in this.combatRoom.markers) {
                    if (m.kind == "CustomSpot" && m.customId == "spawnMob") {
                        var n3: Int = Std.int(cast(this.mobSpawnInf.props.count, Int) * this.bossRushModifiers.spawnMobMul);
                        for (i in 0...n3) {
                            var this3: en.mob.boss.DookuBeast = this;
                            var spawnCx: Int = this3.combatRoom.x + m.cx + i - 1;
                            var this4: en.mob.boss.DookuBeast = this;
                            var spawnCy: Int = this4.combatRoom.y + m.cy;
                            var draw: String = rlist.draw(null);
                            this.createAlly(spawnCx, spawnCy, draw, false);
                        }
                    }
                }
                for (aerialSpawn in this.aerialSpawnPos) {
                    var harpy: en.Mob = this.createAlly(aerialSpawn.cx, aerialSpawn.cy, "Harpy", false);
                    var n4: en.mob.boss.DookuBeast = this;
                    var fx2: Fx = n4._level.fx;
                    var this5: en.mob.boss.DookuBeast = this;
                    fx2.attackAnnounceOutOfScreen(harpy, null, null, this5._level.viewport);
                }
                this.onLastAnimEnd = function() {
                    var queue18: spine.AnimationState.TrackEntry;
                    var queue19: spine.AnimationState.TrackEntry;
                    var data4: Float;
                    var queue14: Int;
                    var n20: Int;
                    var n21: Int;
                    this.head.visible = true;
                    var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite2.anim.state.setAnimationByName(0, "idle", true);
                        }
                    }
                    this.onLastAnimEnd = null;
                    var value26: Float = this.mobSpawnInf.lockAiAfter * this.get_diffReduc();
                    this.resetAndWait(value26);
                };
            };
        };
        var backgroundInf = super.getOldSkillInfos("goBackground");
        var s2: OldSkill = super.createOldSkill(backgroundInf.id, null);
        s2.ignoreInterrupt = true;
        s2.setTimers(backgroundInf.charge, backgroundInf.coolDown, backgroundInf.lockAiAfter);    s2.dynOnChargeStart = function(): Void {
            this.setAffectS(5, 15.0);
            this.isOnBg = false;
            this.isGoingBg = true;
            this.frict = 1.0;
            this.cancelVelocities();
            this.cameraTrackingDisabled = true;
            this.hasEntityTouchChecks = false;
            this.cleanDOT();
            this.removeAllAffects(94);
            for (ammo in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                if (ammo.snappedEnt != null && Std.is(ammo.snappedEnt, en.Mob)) {
                    ammo.fallFromEntity(true);
                }
            }
            var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
            var trackEntry5: spine.AnimationState.TrackEntry;
            var timelinesRotation3: Array<Float>;
            var n25: Int;
            var n26: Int;
            if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite3.anim.state.setAnimationByName(0, "goUp", false);
                }
            }
            s2.playChargeSfx(null, null);
            this.delayer.addS("sfxWait", () -> s2.playReleaseSfx(null, null), 2.0);
            this.onLastAnimEnd = function() {
                var trackEntry5: Float;
                var timelinesRotation3: spine.AnimationState.TrackEntry;
                var n25: Int;
                var n26: Int;
                this.sprite.anim.blendMode = h2d.BlendMode.Alpha;
                this.setDepth(Const.DP_BACKGROUND);
                this.onLastAnimEnd = null;
                this.setPosPixel(this._level.viewport.x, this._level.viewport.y);
                this.head.visible = false;
                this.lvlDisp.dissolveAllFallingObj();
                var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite2.anim.state.setAnimationByName(0, "atkInterphase", false);
                    }
                }
                var audioSource=this._level.lAudio;var soundLoader=hxd.Res.get_loader();         audioSource.playEvent((cast soundLoader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_interphase_backgroundCharge.wav",hxd.res.Sound):hxd.res.Sound), null, null, null);
                this.cancelVelocities();
                this.frict = 0.3;
                this.disableAllPhysics(true);
                this.isOnBg = true;
                this.isGoingBg = false;
            };
        };    s2.dynOnCharging = (r) -> {};    s2.dynOnExecute = function(fromMob: Float): Void {
            this.resetAndWait(backgroundInf.lockAiAfter);
            this.setAffectS(5, 15.0);
        };
        this.phaseAttackInf = super.getOldSkillInfos("phaseAttack");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(this.phaseAttackInf);
        atk7.addSurroundingCircle(this.phaseAttackInf.radius);    atk7.dynOnExecute = function(_arg: Float) {
            var seed7: (Void -> Void);
            var tex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
            tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
            var fogShader: Foggy = new Foggy(tex);
            fogShader.speed = 0.015;
            fogShader.contrib = 1.0;
            fogShader.mode = 2;
            fogShader.alpha = 1.0;
            var centerFactorX: Null<Float> = 0.5;
            var lockAiAfter: Null<Float> = 0.5;
            var parent:Null<h2d.Object>=null;var smooth:Null<Bool>=null;    if (lockAiAfter == null) {
                lockAiAfter = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var alertGradient: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor",0);
            if (parent != null) {
                parent.addChild(alertGradient);
            }
            var alertGradientPivot: SpritePivot = alertGradient.pivot;
            alertGradientPivot.centerFactorX = cast(centerFactorX, Float);
            alertGradientPivot.centerFactorY = cast(lockAiAfter, Float);
            alertGradientPivot.usingFactor = true;
            alertGradientPivot.isUndefined = false;
            if (smooth != null) {
                alertGradient.smooth = smooth;
            }
            var emitterSpotX: Float = this.lvlDisp.emitterSpot.x;
            var emitterSpotY: Float = this.lvlDisp.emitterSpot.y;
            alertGradient.posChanged = true;
            @:bypassAccessor alertGradient.x = emitterSpotX;
            alertGradient.posChanged = true;
            @:bypassAccessor alertGradient.y = emitterSpotY;
            alertGradient.posChanged = true;
            @:bypassAccessor alertGradient.scaleX = 2000.0;
            alertGradient.posChanged = true;
            @:bypassAccessor alertGradient.scaleY = 1.0;
            alertGradient.blendMode = h2d.BlendMode.Add;
            alertGradient.alpha = 0.0;
            this._level.scroller.addChildAt(alertGradient, Const.DP_FOREGROUND_FX);
            this.alertGradients.push(alertGradient);
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var parent:Null<h2d.Object>=null;var smooth:Null<Bool>=null;    if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            var alertGradient1: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor",0);
            if (parent != null) {
                parent.addChild(alertGradient1);
            }
            var alertGradient1Pivot: SpritePivot = alertGradient1.pivot;
            alertGradient1Pivot.centerFactorX = cast(centerFactorX2, Float);
            alertGradient1Pivot.centerFactorY = cast(centerFactorY, Float);
            alertGradient1Pivot.usingFactor = true;
            alertGradient1Pivot.isUndefined = false;
            if (smooth != null) {
                alertGradient1.smooth = smooth;
            }
            var emitterSpotX2: Float = this.lvlDisp.emitterSpot.x;
            var emitterSpotY2: Float = this.lvlDisp.emitterSpot.y;
            alertGradient1.posChanged = true;
            @:bypassAccessor alertGradient1.x = emitterSpotX2;
            alertGradient1.posChanged = true;
            @:bypassAccessor alertGradient1.y = emitterSpotY2;
            alertGradient1.posChanged = true;
            @:bypassAccessor alertGradient1.scaleX = 2000.0;
            alertGradient1.posChanged = true;
            @:bypassAccessor alertGradient1.scaleY = 1.0;
            alertGradient1.blendMode = h2d.BlendMode.Add;
            alertGradient1.alpha = 0.0;
            this._level.scroller.addChildAt(alertGradient1, Const.DP_FOREGROUND_FX);
            this.alertGradients.push(alertGradient1);
            var centerFactorX3: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.5;
            var parent:Null<h2d.Object>=null;var smooth:Null<Bool>=null;    if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX3 == null) {
                centerFactorX3 = 0.0;
            }
            var alertGradient11: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor",0);
            if (parent != null) {
                parent.addChild(alertGradient11);
            }
            var alertGradient11Pivot: SpritePivot = alertGradient11.pivot;
            alertGradient11Pivot.centerFactorX = cast(centerFactorX3, Float);
            alertGradient11Pivot.centerFactorY = cast(centerFactorY2, Float);
            alertGradient11Pivot.usingFactor = true;
            alertGradient11Pivot.isUndefined = false;
            if (smooth != null) {
                alertGradient11.smooth = smooth;
            }
            var emitterSpotX3: Float = this.lvlDisp.emitterSpot.x;
            var emitterSpotY3: Float = this.lvlDisp.emitterSpot.y;
            alertGradient11.posChanged = true;
            @:bypassAccessor alertGradient11.x = emitterSpotX3;
            alertGradient11.posChanged = true;
            @:bypassAccessor alertGradient11.y = emitterSpotY3;
            alertGradient11.posChanged = true;
            @:bypassAccessor alertGradient11.scaleX = 2000.0;
            alertGradient11.posChanged = true;
            @:bypassAccessor alertGradient11.scaleY = 1.0;
            alertGradient11.blendMode = h2d.BlendMode.Add;
            alertGradient11.alpha = 0.0;
            this._level.scroller.addChildAt(alertGradient11, Const.DP_FOREGROUND_FX);
            this.alertGradients.push(alertGradient11);
            var createSmoke: ((Int, Int) -> Void) = function(fromMob: Int, __lam1: Int): Void {
                var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
                var __dcNp: Null<h2d.Object> = null;
                var __dcNs: Null<Bool> = null;
                var alertSmoke: HSprite = new HSprite(fxDooku, "dookuBigSmokeFx",0);
                if (__dcNp != null) {
                    __dcNp.addChild(alertSmoke);
                }
                var alertSmokePivot: SpritePivot = alertSmoke.pivot;
                alertSmokePivot.centerFactorX = 0.0;
                alertSmokePivot.centerFactorY = 0.0;
                alertSmokePivot.usingFactor = true;
                alertSmokePivot.isUndefined = false;
                if (__dcNs != null) {
                    alertSmoke.smooth = __dcNs;
                }
                alertSmoke.get_anim().play("dookuBigSmokeFx", 99999, null);
                var alertSmokePivot2: SpritePivot = alertSmoke.pivot;
                alertSmokePivot2.centerFactorX = 0.5;
                alertSmokePivot2.centerFactorY = 0.5;
                alertSmokePivot2.usingFactor = true;
                alertSmokePivot2.isUndefined = false;
                var anim: AnimManager = alertSmoke.get_anim();
                var speed2: Float = 0.8 + Math.random() * 0.30000000000000004;
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = speed2;
                }
                var x2: Float = this.lvlDisp.emitterSpot.x + 4 * fromMob * 24;
                var y2: Float = this.lvlDisp.emitterSpot.y + __lam1;
                alertSmoke.posChanged = true;
                @:bypassAccessor alertSmoke.x = x2;
                alertSmoke.posChanged = true;
                @:bypassAccessor alertSmoke.y = y2;
                alertSmoke.posChanged = true;
                @:bypassAccessor alertSmoke.scaleX = 1.0;
                alertSmoke.posChanged = true;
                @:bypassAccessor alertSmoke.scaleY = 1.0;
                alertSmoke.alpha = 0.0;
                this._level.scroller.addChildAt(alertSmoke, Const.DP_FOREGROUND_FX);
                var tw2: Tweenie = this.tw;
                var _tween: Tween = tw2.create_( function(): Dynamic { return alertSmoke.alpha; }, function(_setV: Dynamic): Void { alertSmoke.alpha = cast(_setV, Float); }, cast 0, 1.0,null, 9.0 * this.get_diffReduc() * 1000.0);
                _tween.onEnd=function():Tween{
                    var tw2: Tweenie = this.tw;
                    var _tween: Tween = tw2.create_(function(): Dynamic { return alertSmoke.y; },function(offsetY: Dynamic) {
                        alertSmoke.posChanged = true;
                        @:bypassAccessor alertSmoke.y = cast(offsetY, Float);
                    },this.lvlDisp.emitterSpot.y,this.lvlDisp.emitterSpot.y - (10 + __lam1) * 24, null,cast 5000);
                    return _tween;
                };
                (cast alertSmoke.addShader(fogShader) : Foggy);
                this.alertSmokes.push(alertSmoke);
            };
            createSmoke(0, 0);
            createSmoke(1, 0);
            createSmoke(2, 0);
            createSmoke(3, 0);
            createSmoke(4, 0);
            createSmoke(5, 0);
            createSmoke(6, 0);
            createSmoke(7, 0);
            createSmoke(8, 0);
            createSmoke(9, 0);
            for (j in 0...10) {
                createSmoke(j, 9);
            }
            this.phasefloatingPlatforms = ([] : Array<en.inter.DookuBreakableFloor>);
            var audioTmp2 = this._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_phaseAttack_giantFireBall.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            var magmaBallSpeed: Null<Float> = this.phaseAttackInf.props.speed;
            if (this.get_hardMode() && !this.bossRushModifiers.enabled) {
                var magmaBallSpeed2: Float = cast(magmaBallSpeed, Float);
                magmaBallSpeed = magmaBallSpeed2 * this.get_diffMult();
            }
            var level2: pr.Level = this._level;
            var n27: Int = Std.int(this.floatingPlatforms[1].get_pfCenterX() / 24.0);
            var n5: Int = this.floatingPlatforms[1].get_floorY() - 50;
            var propsDistance: Float = cast(this.phaseAttackInf.props.distance, Float);
            var propsHeight: Float = cast(this.phaseAttackInf.props.height, Float);
            var n28: Int = Std.int(cast(this.phaseAttackInf.power, Float) * this.get_diffMult());
            var dookuMagmaBall: en.mob.boss.dooku.DookuMagmaBall = new en.mob.boss.dooku.DookuMagmaBall(level2, n27, n5, this, cast(magmaBallSpeed, Float), propsDistance, propsHeight, n28);
            dookuMagmaBall.init();
            this.magmaBall = dookuMagmaBall;
            var spawnInterval: Float = cast(this.phaseAttackInf.props.duration, Float) / cast(this.phaseAttackInf.props.count, Int);
            for(i in 0...Std.int(cast(this.phaseAttackInf.props.count,Int)*this.get_diffMult()*this.bossRushModifiers.phaseAttackFireballMul)){
                var arg0Delayer: Delayer = this.delayer;
                var arg0Rseed4: Rand = this.rseed;
                var seed8: Float = (arg0Rseed4.seed * 16807.0) % 2147483647.0;
                arg0Rseed4.seed = seed8;
                arg0Delayer.addS("phaseAttackInf"+i,function(){
                    var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, Std.int(cast(this.fireBallInf.power, Float) / 3.0), null);
                    var arg0Rseed: Rand = this.rseed;
                    var seed: Float = (arg0Rseed.seed * 16807.0) % 2147483647.0;
                    arg0Rseed.seed = seed;
                    var value27: Float = Math.PI / 2.0 * (0.8 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999);
                    var propsMove: Null<Float> = this.fireBallInf.props.move;
                    var arg0Rseed2: Rand = this.rseed;
                    var framesToSec2: Float = (arg0Rseed2.seed * 16807.0) % 2147483647.0;
                    arg0Rseed2.seed = framesToSec2;
                    var bu: en.bu.DookuBFireBall = new en.bu.DookuBFireBall(this, atk, value27, cast(propsMove, Float) * (0.8 + ((Std.int(framesToSec2) & 1073741823) : Int) % 10007 / 10007.0 * 0.30000000000000004) * this.get_diffMult(), 10289152);
                    bu.init();
                    var arg0Rseed3: Rand = this.rseed;
                    var value28: Float = (this.floatingPlatforms[0].get_leftX() - 2) * 24;
                    var value29: Float = (this.floatingPlatforms[2].get_rightX() + 2) * 24;
                    var seed9: Float = (arg0Rseed3.seed * 16807.0) % 2147483647.0;
                    arg0Rseed3.seed = seed9;
                    bu.initOrigin(value28 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * (value29 - value28), this.skyBallYSpawnPos);
                    bu.maxDist = 2040.0;
                },spawnInterval*i*(0.8+((Std.int(seed8)&1073741823):Int)%10007/10007.0*0.3999999999999999));
            }
        };
        this.phaseAttackEndInf = super.getOldSkillInfos("phaseAttackEnd");
        atk7 = super.createOldMobSkill(this.phaseAttackEndInf);
        atk7.ignoreInterrupt = true;
        atk7.addSurroundingCircle(this.phaseAttackEndInf.radius);    atk7.dynOnChargeStart = () -> {};    atk7.dynOnExecute = function(_arg: Float) {
            this.sprite.anim.blendMode = h2d.BlendMode.None;
            this.setDepth(Const.DP_ROOM_MAIN);
            this.head.setDepth(Const.DP_ROOM_MAIN);
            this.head.visible = true;
            this.hasEntityTouchChecks = true;
            this.isOnBg = false;
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.PfStompFromBg;
            this.curAction = en.mob.boss.DookuBeastAction.Idle;
            this.resetAndWait(this.phaseAttackEndInf.lockAiAfter * this.get_diffReduc());
        };
        this.fireBallInf = super.getOldSkillInfos("fireBall");
        atk7 = super.createOldMobSkill(this.fireBallInf);
        atk7.ignoreInterrupt = true;
        atk7.addSurroundingCircle(this.fireBallInf.radius);
        atk7.chargeMul = this.get_diffReduc();    atk7.dynOnChargeStart = () -> {
            atk7.playChargeSfx(null, null);
            this.pickedWallIdx = this.getClosestWallPos();
            var dir2: Int = (-this.get_wallDir() >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                sprite2.anim.state.setAnimationByName(0, "atkFireballLoad", false);
            }
            this.basePos = new tool.CPoint(this.cx, this.cy);
            return;
        };    atk7.dynOnCharging = function(r: Float) {
            var duration2: Float = this.basePos.cx * 24;
            var newFootX: Int = Std.int(duration2 + (this.wallPos[this.pickedWallIdx].cx * 24 - duration2) * r);
            var baseFps2: Float = this.basePos.cy * 24;
            var newFootY: Int = Std.int(baseFps2 + ((this.wallPos[this.pickedWallIdx].cy + cast(this.fireBallInf.props.height, Float)) * 24.0 - baseFps2) * r);
            this.setPosPixel(newFootX, newFootY);
        };    atk7.dynOnExecute = function(_arg: Float) {
            var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
            if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
                arg0Sprite.anim.state.setAnimationByName(0, "atkFireball", true);
            }
            this.cancelVelocities();
            this.frict = 1.0;
            var propsSpeed: Null<Float> = this.fireBallInf.props.speed;
            var wallDir: Int = this.get_wallDir();
            this.dx = cast(propsSpeed, Float) * wallDir;
            var arg0Cd: tool.Cooldown = this.cd;
            var frames5: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1637875712);
            if (get2 == null || !(frames5 < get2.frames) || !(false:Bool)) {
                if (frames5 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames5;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1637875712, frames5);
                        arg0Cd.fastCheck.set(1637875712, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            var arg0Head: en.mob.boss.dooku.DookuHead = this.head;
            arg0Head.setAndlockSpr(this.dir==1?"dookuHeadRightDownOpen":"dookuHeadLeftDownOpen", this.isOnFireballTravel, this.dir==1?65:115);
        };
        this.kindleInf = super.getOldSkillInfos("kindleFire");
        var atk8: tool.skill.OldMobSkill = super.createOldMobSkill(this.kindleInf);
        atk8.addSurroundingCircle(this.kindleInf.radius);    atk8.dynOnChargeStart = function() {
            var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
            var arg0Sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            if (arg0Sprite2.dooku.cd == null || !arg0Sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                arg0Sprite2.anim.state.setAnimationByName(0, "atkKindleFireLoad", false);
            }
            this.fireCount = Std.int(cast(this.kindleInf.props.count, Int) * this.bossRushModifiers.firepillarCountMul);
            this.onLastAnimEnd = function() {
                var trackEntry: spine.AnimationState.TrackEntry;
                var queue15: Int;
                var objects5: Int;
                var n21: Int;
                var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
                if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        arg0Sprite.anim.state.setAnimationByName(0, "atkKindleFireLoop", true);
                    }
                }
                this.createFirePillar();
                this.onLastAnimEnd = null;
            };
        };
        var volleyInf = super.getOldSkillInfos("batVolley");
        var atk8 = super.createOldMobSkill(volleyInf);
        atk8.ignoreInterrupt = true;
        var propsCount2: Int = cast(volleyInf.props.count, Int);
        var baseFps2: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            baseFps2[propsCount2 - 1] = cast(null, Int);
        }
        this.batVolleySpawnOrder = baseFps2;
        var num=0;    var propsCount3: Null<Int> = volleyInf.props.count;
        while(num<cast(propsCount3,Int)){var i=num++;
            this.batVolleySpawnOrder[i] = i;
        }
        atk8.addSurroundingCircle(volleyInf.radius);
        atk8.chargeMul = this.get_diffReduc();    atk8.dynOnChargeStart = () -> {
            atk8.playChargeSfx(null, null);
            var rseed2: Rand = this.rseed;
            var seed7: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = seed7;
            var n29: Int = ((Std.int(seed7) & 1073741823) : Int) % 2;
            this.batPickedDir = n29 * 2 - 1;
            this.head.visible = false;
            if (this.batPickedDir * this.dir == 1) {
                var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite2.anim.state.setAnimationByName(0, "atkBatSwarmRight", false);
                }
            } else {
                var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite3.anim.state.setAnimationByName(0, "atkBatSwarmLeft", false);
                }
            }
            this.sprite.lerpGlowColorTo(11982760, 3700253);
            return;
        };    atk8.dynOnExecute = function(fromMob: Float): Void {
            this.onLastAnimEnd = function():Void {
                Lib.shuffleVector(cast (this.batVolleySpawnOrder), this.rseed.random);
                this.sprite.resetGlowToBaseColor();
                this.head.visible = true;
                this.onLastAnimEnd = null;
                var count: Int = Std.int(cast(volleyInf.props.count, Int) * this.bossRushModifiers.batVolleyCountMul);
                var delayQ: Float = cast(volleyInf.props.delay, Float) * this.bossRushModifiers.batVolleyDelayMul;
                var height: Int = Std.int(cast(volleyInf.props.range, Int) * this.bossRushModifiers.batVolleyHeightMul);
                var speed: Null<Float> = volleyInf.props.speed;
                var power: Dynamic = volleyInf.power;
                var sineAmp: Null<Float> = volleyInf.props.height;
                var sineFreq: Null<Float> = volleyInf.props.width;
                var bossRushModifiers: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; } = this.bossRushModifiers;
                if (!bossRushModifiers.enabled) {
                    var batPickedDir: Int = this.batPickedDir;
                    var cx1: Int = (batPickedDir == 1 ? this.aerialSpawnPos[0].cx : this.aerialSpawnPos[1].cx);
                    var cy = Std.int(this.aerialSpawnPos[0].cy + cast(volleyInf.props.distance, Float));
                    this.spawnBatVolley(cx1, cy, this.batPickedDir, 0, count, delayQ, this.batVolleySpawnOrder, height, cast(speed, Float), power, cast(sineAmp, Float), cast(sineFreq, Float), () -> atk8.playReleaseSfx(null, null));
                } else {
                    var batVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>);
                    var shuffled:Array<{ var cx:Int; var cy:Int; var dirX:Int; var dirY:Int; }>=cast ArrayStd.shuffle((cast this.bossRushModifiers.vertBatVolleys:Array<Dynamic>),null);
                    batVolleys.push((ArrayStd.getRandom((cast this.bossRushModifiers.lowBatVolleys:Array<Dynamic>),null):{ var cx:Int; var cy:Int; var dirX:Int; var dirY:Int; }));
                    batVolleys.push(this.bossRushModifiers.vertBatVolleys[0]);
                    batVolleys.push(this.bossRushModifiers.vertBatVolleys[1]);
                    batVolleys.push((ArrayStd.getRandom((cast this.bossRushModifiers.highBatVolleys:Array<Dynamic>),null):{ var cx:Int; var cy:Int; var dirX:Int; var dirY:Int; }));
                    for(i in 0...batVolleys.length){var batVolley=batVolleys[i];var volleyDelay=this.bossRushModifiers.batVolleyWaveDelay;var cx=batVolley.cx;var cy=batVolley.cy;var dirX=batVolley.dirX;var dirY=batVolley.dirY;var cb=this.spawnBatVolley.bind(cx,cy,dirX,dirY,count,delayQ,this.batVolleySpawnOrder,height,cast(speed,Float),power,cast(sineAmp,Float),cast(sineFreq,Float),()->atk8.playReleaseSfx(null,null));this.delayer.addS(null,cb,volleyDelay*i);
                    }
                }
                var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite2.anim.state.setAnimationByName(0, "idle", true);
                }
                this.resetAndWait(this.fireBallInf.lockAiAfter);
            };
        };
        this.grabInf = super.getOldSkillInfos("grab");
        var atk9: tool.skill.OldMobSkill = super.createOldMobSkill(this.grabInf);
        atk9.addSurroundingCircle(this.grabInf.radius);
        var announced4:Bool=false;
        atk9.chargeMul = this.get_diffReduc();    atk9.dynOnChargeStart = () -> {
            atk9.playChargeSfx(null, null);
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite2.anim.state.setAnimationByName(0, "atkGrabLoad", false);
                }
            }
            this.head.visible = false;
            this.basePos = new tool.CPoint(this.cx, this.cy);
            this.grabS = 0.0;
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            @:bypassAccessor this.dir = 1;
            announced4 = false;
            return;
        };    atk9.dynOnCharging = (atk) -> {
            var announced5: Float = this.basePos.cx * 24;
            var gameHero: en.Hero = this._level.game.hero;
            var value23: Float = (gameHero.spr != null ? gameHero.spr.x : (gameHero.cx + gameHero.xr) * 24.0);
            var newFootX: Int = Std.int(announced5 + (value23 - announced5) * atk);
            var value27: Float = this.basePos.cy * 24;
            var gameHero2: en.Hero = this._level.game.hero;
            var announced7: Float;
            if (gameHero2.spr != null) {
                announced7 = gameHero2.spr.y;
            } else {
                announced7 = (gameHero2.cy + gameHero2.yr) * 24.0;
            }
            var newFootY: Int = Std.int(value27 + (announced7 - value27) * atk);
            this.setPosPixel(newFootX, newFootY);
            var announced6: Bool = announced4;
            if (!announced6) {
                var chargeF2: Float = atk9.chargeF;
                var framesToSec3: Float;
                if (chargeF2 > 0.0) {
                    framesToSec3 = atk9.framesToSec(atk9.chargeF);
                } else {
                    framesToSec3 = 0.0;
                }
                if (framesToSec3 <= 0.32) {
                    this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 48.0, null);
                    announced4 = true;
                }
            }
            if (this._level.game.hero.cd.fastCheck.exists(264241152)) {
                atk9.interrupt();
            }
            return;
        };    atk9.dynOnExecute = function(fromMob: Float): Void {
            this.targetGrabPf = this.getPfOnXPos(this._level.game.hero.cx);
            if(this._level.game.hero.cd.fastCheck.exists(264241152) || this.targetGrabPf==null){atk9.interrupt();return;}
            var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
            var tracks8: Array<Dynamic>;
            var trackEntry6: spine.AnimationState.TrackEntry;
            var get7: Array<Dynamic>;
            var trackEntry7: spine.AnimationState.TrackEntry;
            if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite5.anim.state.setAnimationByName(0, "atkGrabCatch", false);
                }
            }
            atk9.playReleaseSfx(null, null);
            this._level.fx.playDookuAnim(this.sbDookuFx, "fxAtkGrab/fxAtkGrabCatch", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
            this.onLastAnimEnd = function() {
                var trackEntry6: Float;
                var get7: Float;
                var info: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var info2: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var info3: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var info4: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var info5: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var info6: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var info7: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var r: Float = cast(this.grabInf.props.width, Float) * 24.0;
                var h: Float = cast(this.grabInf.props.height, Float) * 24.0;
                var a: tool.Area = new tool.Area(r, h);
                a.setAbsolutePos(this.cx * 24, this.cy * 24);
                var flag5: Bool;
                var aRelativeTo9: Entity;
                var value30: Float;
                if(this._level.game.hero.life>0){
                    var gameHero6: en.Hero = this._level.game.hero;
                    if(!(gameHero6.life>0) || gameHero6.destroyed){flag5=false;}else{
                        if (gameHero6.useRectHitbox) {
                            if (a.isCircle) {
                                if (a.relativeTo == null) {
                                    trackEntry6 = a.x;
                                } else {
                                    var aRelativeTo: Entity = a.relativeTo;
                                    trackEntry6 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var value15: Bool;                        if (trackEntry6 >= (gameHero6.cx + gameHero6.xr) * 24.0 - gameHero6.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value31: Float;
                                    if (a.relativeTo == null) {
                                        value31 = a.x;
                                    } else {
                                        var aRelativeTo2: Entity = a.relativeTo;
                                        value31 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    value15 = value31 < (gameHero6.cx + gameHero6.xr) * 24.0 + gameHero6.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    value15 = false;
                                }
                                var flag: Bool;
                                if (value15) {
                                    if (a.relativeTo == null) {
                                        get7 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo3: Entity = a.relativeTo;
                                            get7 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo4: Entity = a.relativeTo;
                                            get7 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag = get7 >= (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - gameHero6.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                                if (flag) {
                                    var value32: Float;
                                    if (a.relativeTo == null) {
                                        value32 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo5: Entity = a.relativeTo;
                                            value32 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo6: Entity = a.relativeTo;
                                            value32 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag5 = value32 < (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 + gameHero6.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                var n21: Float;
                                if (a.relativeTo == null) {
                                    n21 = a.x;
                                } else {
                                    var aRelativeTo7: Entity = a.relativeTo;
                                    n21 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if (n21 >= (gameHero6.cx + gameHero6.xr) * 24.0 - gameHero6.radius - a.widPx * 0.5) {
                                    var value33: Float;
                                    if (a.relativeTo == null) {
                                        value33 = a.x;
                                    } else {
                                        var aRelativeTo8: Entity = a.relativeTo;
                                        value33 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    flag6 = value33 < (gameHero6.cx + gameHero6.xr) * 24.0 + gameHero6.radius + a.widPx * 0.5;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value34: Float;
                                    if (a.relativeTo == null) {
                                        value34 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo9 = a.relativeTo;
                                            value34 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo10: Entity = a.relativeTo;
                                            value34 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag7 = value34 >= (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - gameHero6.hei * 0.5 - a.heiPx * 0.5;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value8: Float;
                                    if (a.relativeTo == null) {
                                        value8 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo11: Entity = a.relativeTo;
                                            value8 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo12: Entity = a.relativeTo;
                                            value8 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag5 = value8 < (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 + gameHero6.hei * 0.5 + a.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                            }
                        } else {
                            if (a.isCircle) {
                                if (a.relativeTo == null) {
                                    value30 = a.x;
                                } else {
                                    var aRelativeTo13: Entity = a.relativeTo;
                                    value30 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var value35: Float;
                                if (a.relativeTo == null) {
                                    value35 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo14: Entity = a.relativeTo;
                                        value35 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo15: Entity = a.relativeTo;
                                        value35 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                    }
                                }
                                var value36: Float = (gameHero6.cx + gameHero6.xr) * 24.0;
                                var value37: Float = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5;
                                flag5 = (value30 - value36) * (value30 - value36) + (value35 - value37) * (value35 - value37) <= (a.widPx / 24.0 * 24.0 * 0.5 + gameHero6.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + gameHero6.radius);
                            } else {
                                var value38: Float;
                                if (a.relativeTo == null) {
                                    value38 = a.x;
                                } else {
                                    var aRelativeTo16: Entity = a.relativeTo;
                                    value38 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var flag8: Bool;
                                if ((gameHero6.cx + gameHero6.xr) * 24.0 >= value38 - a.widPx * 0.5 - gameHero6.radius * 0.75) {
                                    var value39: Float;
                                    if (a.relativeTo == null) {
                                        value39 = a.x;
                                    } else {
                                        var aRelativeTo17: Entity = a.relativeTo;
                                        value39 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    flag8 = (gameHero6.cx + gameHero6.xr) * 24.0 < value39 + a.widPx * 0.5 + gameHero6.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                var flag9: Bool;
                                if (flag8) {
                                    var value40: Float;
                                    if (a.relativeTo == null) {
                                        value40 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo18: Entity = a.relativeTo;
                                            value40 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo19: Entity = a.relativeTo;
                                            value40 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag9 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 >= value40 - a.heiPx * 0.5 - gameHero6.radius * 0.75;
                                } else {
                                    flag9 = false;
                                }
                                if (flag9) {
                                    var value41: Float;
                                    if (a.relativeTo == null) {
                                        value41 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo20: Entity = a.relativeTo;
                                            value41 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo21: Entity = a.relativeTo;
                                            value41 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                        }
                                    }
                                    flag5 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 < value41 + a.heiPx * 0.5 + gameHero6.radius * 0.75;
                                } else {
                                    flag5 = false;
                                }
                            }
                        }
                    }
                } else {
                    flag5 = false;
                }
                var animation4: spine.Animation;
                var event3: spine.Event;
                var sprite: en.mob.boss.DookuBeastSpr;
                var animationState: spine.AnimationState;
                var animation: spine.Animation;
                var flag10: Bool;
                var trackEntry8: spine.AnimationState.TrackEntry;
                var list: Array<Dynamic>;
                var n30: Int;
                var eventQueue: spine.AnimationState.EventQueue;
                var eventQueue2: spine.AnimationState.EventQueue;
                var trackEntry9: spine.AnimationState.TrackEntry;
                var eventQueue3: spine.AnimationState.EventQueue;
                var list2: Array<Dynamic>;
                var obj: Dynamic;
                var list3: Array<Dynamic>;
                var trackEntry10: spine.AnimationState.TrackEntry;
                var eventQueue4: spine.AnimationState.EventQueue;
                var list4: Array<Dynamic>;
                var obj2: Dynamic;
                var list5: Array<Dynamic>;
                var trackEntry11: spine.AnimationState.TrackEntry;
                var value42: Float;
                var animationStateData: spine.AnimationStateData;
                var animation3: spine.Animation;
                var animationStateDataKey: spine.AnimationStateData.AnimationStateDataKey;
                var value43: Float;
                var list6: Array<Dynamic>;
                var value44: Float;
                var n31: Int;
                var obj3: Dynamic;
                var animationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
                var obj4: Dynamic;
                var value45: Float;
                var trackEntry12: spine.AnimationState.TrackEntry;
                var list7: Array<Dynamic>;
                var n32: Int;
                var eventQueue5: spine.AnimationState.EventQueue;
                var values: Array<Float>;
                var eventQueue6: spine.AnimationState.EventQueue;
                var eventQueue7: spine.AnimationState.EventQueue;
                var list8: Array<Dynamic>;
                var list9: Array<Dynamic>;
                var n33: Int;
                var obj5: Dynamic;
                var n34: Int;
                var obj6: Dynamic;
                var trackEntry13: spine.AnimationState.TrackEntry;
                var n35: Int;
                var n36: Int;
                var n37: Int;
                var n38: Int;
                var n39: Int;
                var n40: Int;
                var n41: Int;
                var obj7: Dynamic;
                var event4: spine.Event;
                var n42: Int;
                var list10: Array<Dynamic>;
                if (flag5 && this._level.game.hero.canBeHitBy(this) && this._level.game.hero.affects[3].length <= 0) {
                    this._level.game.hero.collisionMode = CollisionMode.None;
                    var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite4.anim.state.setAnimationByName(0, "atkGrabCaught", false);
                        }
                    }
                    var cd3: tool.Cooldown = this.cd;
                    var frames=Math.ffloor(10.0*this.cd.baseFps*1000.0)/1000.0;var cdInst:tool.Cooldown.ToolCdInst=cd3.fastCheck.get(1646264320);if(cdInst==null || !(frames<cdInst.frames) || !false){if(frames<=0.0 && cdInst!=null){if(cdInst!=null){cd3.cdList.remove(cdInst);cdInst.frames=0.0;cd3.fastCheck.remove(cdInst.k);}}else if(cdInst!=null){cdInst.frames=frames;}else{var ci=new tool.Cooldown.ToolCdInst(1646264320,frames);cd3.fastCheck.set(1646264320,ci);cd3.cdList.push(ci);}}
                    var tryGetAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
                    var centerFactorX4: Null<Float> = 0.5;
                    var x2: Null<Float> = 0.5;
                    var __dcNp: Null<h2d.Object> = null;        var __dcNs: Null<Bool> = null;                    if (x2 == null) {
                        x2 = 0.0;
                    }
                    if (centerFactorX4 == null) {
                        centerFactorX4 = 0.0;
                    }
                    var hSprite: HSprite = new HSprite(tryGetAtlas, "dookuFist",0);
                    if (__dcNp != null) {
                        __dcNp.addChild(hSprite);
                    }
                    var pivot: SpritePivot = hSprite.pivot;
                    pivot.centerFactorX = cast(centerFactorX4, Float);
                    pivot.centerFactorY = cast(x2, Float);
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                    if (__dcNs != null) {
                        hSprite.smooth = __dcNs;
                    }
                    this.dookuFist = hSprite;
                    var dookuFist3: HSprite = this.dookuFist;
                    var leftHandX: Float = this.getLeftHandX();
                    var leftHandY: Float = this.getLeftHandY();
                    dookuFist3.posChanged = true;
                    @:bypassAccessor dookuFist3.x = leftHandX;
                    dookuFist3.posChanged = true;
                    @:bypassAccessor dookuFist3.y = leftHandY;
                    this._level.scroller.addChildAt(this.dookuFist, Const.DP_ROOM_FRONT_HERO);
                    this._level.game.hero.lockControlsS(10.0);
                    this._level.game.hero.spr.get_anim().play("Choke", null, null).loop(null);
                    var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
                    if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                        gameController.parent.gc.rumble(0.2, 0.1);
                    }
                    this.onLastAnimEnd = function() {
                        var fromMob: tool.atk.AttackData;
                        var flag11: Bool;
                        var trackEntry14: spine.AnimationState.TrackEntry;
                        var trackEntry15: spine.AnimationState.TrackEntry;
                        var value30: Int;
                        this._level.viewport.shakeS(0.2, 0.5, 1.3);
                        var gameHero: en.Hero = this._level.game.hero;
                        if(gameHero.spr==null || !(this._level.game.hero.life>0)){        tool.log.LogUtils.logWarning("Hero Spr null or hero dead in dooku beast grab last anim end", cast { fileName: "src/en/mob/boss/DookuBeast.hx", lineNumber: 1757, className: "en.mob.boss.DookuBeast", methodName: "initSkills" }); return;}
                        this._level.game.hero.collisionMode = CollisionMode.Normal;
                        this._level.game.hero.setPosPixel(this.targetGrabPf.get_pfCenterX(), this.targetGrabPf.get_rFootY());
                        this._level.game.hero.spr.get_anim().stopWithStateAnims();
                        this._level.game.hero.unlockControls();
                        this._level.game.hero.setAffectS(8, cast(this.grabInf.props.duration, Float));
                        this._level.game.hero.setAffectS(63, cast(this.grabInf.props.duration, Float));
                        this._level.game.hero.setAffectS(0, cast(this.grabInf.props.duration, Float));
                        this._level.game.hero.interruptHeroSkills();
                        fromMob = tool.atk.AttackUtils.createFromMob(this, this.grabInf.power, null);
                        fromMob.addTag(7);
                        fromMob.addTag(5);
                        fromMob.addTag(9);
                        tool.atk.AttackUtils.hit(fromMob, this._level.game.hero);
                        var gameHero5: en.Hero = this._level.game.hero;
                        var gameHero2: en.Hero = this._level.game.hero;
                        this._level.fx.landHeavy((gameHero5.cx + gameHero5.xr) * 24.0, (gameHero2.cy + gameHero2.yr) * 24.0, null, null);
                        var gameHero3: en.Hero = this._level.game.hero;
                        var gameHero4: en.Hero = this._level.game.hero;
                        this._level.fx.shockwave((gameHero3.cx + gameHero3.xr) * 24.0, (gameHero4.cy + gameHero4.yr) * 24.0, 72.0);
                        var audioRecv=this._level.lAudio;var loader=hxd.Res.get_loader();audioRecv.playEvent((cast loader.loadCache("sfx/hero/hero_stun.wav",hxd.res.Sound):hxd.res.Sound),null,null,null);
                        var dookuFist2: HSprite = this.dookuFist;
                        if (dookuFist2 != null && dookuFist2.parent != null) {
                            dookuFist2.parent.removeChild(dookuFist2);
                        }
                        this.dookuFist = null;
                        this.targetGrabPf.addForce(2.0);
                        this._level.fx.playDookuAnim(this.sbDookuFx, "fxAtkGrab/fxAtkGrabEnd", this.targetGrabPf.get_pfCenterX(), this.targetGrabPf.get_rFootY(), 1);
                        var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                            {
                                sprite3.anim.state.setAnimationByName(0, "atkGrabEnd", false);
                            }
                        }
                        var cd2: tool.Cooldown = this.cd;
                        cd2._unsetK(1646264320);
                        this.onLastAnimEnd = function() {
                            var value15: spine.AnimationState.TrackEntry;
                            var tracks2: Array<Dynamic>;
                            var length2: Int;
                            var queue2: spine.AnimationState.EventQueue;
                            var queue3: spine.AnimationState.EventQueue;
                            var tracks8: spine.AnimationState.TrackEntry;
                            var queue4: spine.AnimationState.EventQueue;
                            var inf6: spine.AnimationState.TrackEntry;
                            var queue5: spine.AnimationState.EventQueue;
                            var value46: Float;
                            var data2: spine.AnimationStateData;
                            var animation2: spine.Animation;
                            var tempAnimationStateDataKey: spine.AnimationStateData.AnimationStateDataKey;
                            var defaultMix: Float;
                            var get2: Array<Dynamic>;
                            var value14: Float;
                            var length3: Int;
                            var fn: spine.AnimationState.TrackEntry;
                            var tracks3: Array<Dynamic>;
                            var length4: Int;
                            var queue6: spine.AnimationState.EventQueue;
                            var timelinesRotation2: Array<Float>;
                            var objects3: Array<Dynamic>;
                            var listeners2: Array<Dynamic>;
                            var trackEntry4: Int;
                            var dyn: Dynamic;
                            var magmaBallSpeed2: Int;
                            var dyn2: Dynamic;
                            var level2: spine.AnimationState.TrackEntry;
                            var n43: Int;
                            var n44: Int;
                            var flag11: Int;
                            var n25: Int;
                            var n45: Int;
                            var n18: Int;
                            var n46: Int;
                            var dyn3: Dynamic;
                            var trackEntry7: spine.Event;
                            var trackEntry15: Int;
                            var objects2: Array<Dynamic>;
                            this.onLastAnimEnd = null;
                            this.head.visible = true;
                            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                                {
                                    sprite2.anim.state.setAnimationByName(0, "idle", false);
                                }
                            }
                            this.resetAndWait(this.grabInf.lockAiAfter);
                        };
                    };
                } else {
                    sprite = this.sprite;
                    if (sprite.dooku.cd == null || !sprite.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite.anim.state.setAnimationByName(0, "atkGrabMissed", false);
                        }
                    }
                    this.onLastAnimEnd = function() {
                        var value15: spine.AnimationState.TrackEntry;
                        var tracks2: Array<Dynamic>;
                        var length2: Int;
                        var queue2: spine.AnimationState.EventQueue;
                        var queue3: spine.AnimationState.EventQueue;
                        var tracks8: spine.AnimationState.TrackEntry;
                        var queue4: spine.AnimationState.EventQueue;
                        var inf6: spine.AnimationState.TrackEntry;
                        var queue5: spine.AnimationState.EventQueue;
                        var value46: Float;
                        var data2: spine.AnimationStateData;
                        var animation2: spine.Animation;
                        var tempAnimationStateDataKey: spine.AnimationStateData.AnimationStateDataKey;
                        var defaultMix: Float;
                        var get2: Array<Dynamic>;
                        var value14: Float;
                        var length3: Int;
                        var fn: spine.AnimationState.TrackEntry;
                        var tracks3: Array<Dynamic>;
                        var length4: Int;
                        var queue6: spine.AnimationState.EventQueue;
                        var timelinesRotation2: Array<Float>;
                        var objects3: Array<Dynamic>;
                        var listeners2: Array<Dynamic>;
                        var trackEntry4: Int;
                        var dyn: Dynamic;
                        var magmaBallSpeed2: Int;
                        var dyn2: Dynamic;
                        var level2: spine.AnimationState.TrackEntry;
                        var n43: Int;
                        var n44: Int;
                        var flag11: Int;
                        var n25: Int;
                        var n45: Int;
                        var n18: Int;
                        var n46: Int;
                        var dyn3: Dynamic;
                        var trackEntry7: spine.Event;
                        var trackEntry15: Int;
                        var objects2: Array<Dynamic>;
                        this.onLastAnimEnd = null;
                        this.head.visible = true;
                        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                            {
                                sprite2.anim.state.setAnimationByName(0, "idle", false);
                            }
                        }
                        this.resetAndWait(this.grabInf.lockAiAfter);
                    };
                }
            };
        };    atk9.dynOnInterrupt = function(_arg: Float) {
            this.onLastAnimEnd = null;
            this.head.visible = true;
            var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
            if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
                arg0Sprite.anim.state.setAnimationByName(0, "idle", false);
            }
            this.resetAndWait(this.grabInf.lockAiAfter);
        };
    }

    public function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        this.bossRushModifiers.enabled = true;
        var lowBatVolley0: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[0].cx, cy: this.aerialSpawnPos[0].cy + 3, dirX: 1, dirY: 0 };
        var lowBatVolley1: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[1].cx, cy: this.aerialSpawnPos[1].cy + 2, dirX: -1, dirY: 0 };
        this.bossRushModifiers.lowBatVolleys = [lowBatVolley0, lowBatVolley1];
        var highBatVolley0: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[0].cx, cy: this.aerialSpawnPos[0].cy, dirX: 1, dirY: 0 };
        var highBatVolley1: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: this.aerialSpawnPos[1].cx, cy: this.aerialSpawnPos[1].cy - 1, dirX: -1, dirY: 0 };
        this.bossRushModifiers.highBatVolleys = [highBatVolley0, highBatVolley1];
        var vertBatVolley0: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: Std.int(this.floatingPlatforms[0].get_pfCenterX() / 24.0) - 1, cy: Std.int(this.floatingPlatforms[0].get_floorY() - 25), dirX: 0, dirY: 1 };
        var vertBatVolley1: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: Std.int(this.floatingPlatforms[1].get_pfCenterX() / 24.0) - 1, cy: Std.int(this.floatingPlatforms[1].get_floorY() - 25), dirX: 0, dirY: 1 };
        var vertBatVolley2: { var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; } = { cx: Std.int(this.floatingPlatforms[2].get_pfCenterX() / 24.0) - 1, cy: Std.int(this.floatingPlatforms[2].get_floorY() - 25), dirX: 0, dirY: 1 };
        this.bossRushModifiers.vertBatVolleys = [vertBatVolley0, vertBatVolley1, vertBatVolley2];
        this.bossRushModifiers.batVolleyWaveDelay = 2.0;
        this.bossRushModifiers.batVolleyCountMul = 0.25;
        this.bossRushModifiers.batVolleyHeightMul = 0.3;
        this.bossRushModifiers.batVolleyDelayMul = 2.0;
        this.bossRushModifiers.laserDurationMul = 0.66;
        this.bossRushModifiers.laserSpeedMul = 3.0;
        this.bossRushModifiers.bigLaserPlatformDestroyDelay = 0.5;
        this.bossRushModifiers.bigLaserPlatformMoveMul = 2.0;
        this.bossRushModifiers.wallRocksCountMul = 1.4;
        this.bossRushModifiers.spawnMobMul = 2.0;
        this.bossRushModifiers.phaseAttackFireballMul = 2.0;
        this.bossRushModifiers.fireballDelayMul = 0.5;
        this.bossRushModifiers.firepillarCountMul = 1.75;
    }

    public function onAnimEnd(name: String): Void {
        if (this.onLastAnimEnd != null) {
            this.onLastAnimEnd();
        }
        if (name == "atkKindleFireLoop") {
            this.createFirePillar();
            this.fireCount--;
            if (this.fireCount > 0) {
                var sprite2: en.mob.boss.DookuBeastSpr;
                sprite2 = this.sprite;
                if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite2.anim.state.setAnimationByName(0, "atkKindleFireLoop", false);
                }
            } else {
                this.fireCount = 0;
                var sprite3: en.mob.boss.DookuBeastSpr;
                sprite3 = this.sprite;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite3.anim.state.setAnimationByName(0, "atkKindleFireEnd", false);
                }
                this.onLastAnimEnd = function() {
        this.onLastAnimEnd = null;
        this.resetAndWait(this.kindleInf.lockAiAfter);
    };
            }
        }
        if (name == "hangTheTowerLoad") {
            var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                sprite4.anim.state.setAnimationByName(0, "hangTheTower", true);
            }
            this._level.fx.playDookuAnim(this.sbDookuFx, "fxAtkHangTower/fxAtk", (this.cx + this.xr) * 24.0 + this.dir * 7.45 * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + -55.199999999999996, this.dir, true, 120, null, null);
        }
        if (name == "hangTheTowerEnd") {
            var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                sprite5.anim.state.setAnimationByName(0, "idle", true);
            }
        }
        if (name == "introduction") {
            this.head.visible = true;
            var sprite6: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite6.dooku.cd == null || !sprite6.dooku.cd.fastCheck.exists(1629487104)) {
                sprite6.anim.state.setAnimationByName(0, "idle", true);
            }
        }
        if (name == "atkFireballEnd" || name == "atkKindleFireEnd") {
            var sprite7: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite7.dooku.cd == null || !sprite7.dooku.cd.fastCheck.exists(1629487104)) {
                sprite7.anim.state.setAnimationByName(0, "idle", true);
            }
            this.resetAndWait(this.fireBallInf.lockAiAfter);
        }
    }

    public function spawnTempPlatforms(): Void {
        for (m in this.combatRoom.markers) {
            var smallCustomId: String;
            smallCustomId = "PhasePfSmall";
            var medCustomId: String;
            medCustomId = "PhasePfMed";
            var largeCustomId: String;
            largeCustomId = "PhasePfLarge";
            if (this.bossRushModifiers.enabled) {
                var str: String;
                str = smallCustomId + "Modified";
                smallCustomId = str;
                var str2: String;
                str2 = medCustomId + "Modified";
                medCustomId = str2;
                largeCustomId = largeCustomId + "Modified";
            }
            var pfT: en.inter.DookuBreakableFloor;
            pfT = null;
            if (m.kind == "CustomSpot" && m.customId == smallCustomId) {
                var level2: pr.Level;
                level2 = this._level;
                var n: Int;
                n = this.combatRoom.x + m.cx;
                var n2: Int;
                n2 = this.combatRoom.y + m.cy;
                var n3: Null<Int>;
                n3 = -18;
                var rseed2: Rand;
                rseed2 = this.rseed;
                var seed: Float;
                seed = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = seed;
                var value: Null<Float>;
                value = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.6;
                if (value == null) {
                    value = cast 0;
                }
                if (n3 == null) {
                    n3 = 0;
                }
                var dookuBreakableFloor: en.inter.DookuBreakableFloor;
                dookuBreakableFloor = new en.inter.DookuBreakableFloor(level2, n, n2, "platformTemporaryLittle", n3, value);
                dookuBreakableFloor.init();
                pfT = dookuBreakableFloor;
            }
            if (m.kind == "CustomSpot" && m.customId == medCustomId) {
                var level3: pr.Level;
                level3 = this._level;
                var n4: Int;
                n4 = this.combatRoom.x + m.cx;
                var n5: Int;
                n5 = this.combatRoom.y + m.cy;
                var n6: Null<Int>;
                n6 = -20;
                var rseed3: Rand;
                rseed3 = this.rseed;
                var seed2: Float;
                seed2 = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = seed2;
                var value2: Null<Float>;
                value2 = 0.6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 0.7000000000000001;
                if (value2 == null) {
                    value2 = cast 0;
                }
                if (n6 == null) {
                    n6 = 0;
                }
                var dookuBreakableFloor2: en.inter.DookuBreakableFloor;
                dookuBreakableFloor2 = new en.inter.DookuBreakableFloor(level3, n4, n5, "platformTemporaryMedium", n6, value2);
                dookuBreakableFloor2.init();
                pfT = dookuBreakableFloor2;
            }
            if (m.kind == "CustomSpot" && m.customId == largeCustomId) {
                var level4: pr.Level;
                level4 = this._level;
                var n7: Int;
                n7 = this.combatRoom.x + m.cx;
                var n8: Int;
                n8 = this.combatRoom.y + m.cy;
                var n9: Null<Int>;
                n9 = -25;
                var rseed4: Rand;
                rseed4 = this.rseed;
                var seed3: Float;
                seed3 = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = seed3;
                var value3: Null<Float>;
                value3 = 1.6 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.8999999999999999;
                if (value3 == null) {
                    value3 = cast 0;
                }
                if (n9 == null) {
                    n9 = 0;
                }
                var dookuBreakableFloor3: en.inter.DookuBreakableFloor;
                dookuBreakableFloor3 = new en.inter.DookuBreakableFloor(level4, n7, n8, "platformTemporaryBig", n9, value3);
                dookuBreakableFloor3.init();
                pfT = dookuBreakableFloor3;
                var pointer: Pointer;
                pointer = new Pointer(dookuBreakableFloor3, Lang.t.untranslated(""), -1.0, 4031942);
                pointer.killOnReach = true;
                pointer.closeDistCase = 2.0;
                pointer.areaOffsetX = (pfT.offsetX + pfT.cwid / 2.0) * 24.0 - 12.0;
                pointer.areaOffsetY = pfT.offsetY * 24;
            }
            if (pfT != null) {
                pfT.setDepth(Const.DP_FOREGROUND_FX);
                this.phasefloatingPlatforms.push(pfT);
            }
        }
        if (this.magmaBall != null) {
            var magmaBallCd: tool.Cooldown = this.magmaBall.cd;
            magmaBallCd._setF(1627389952, 0.5 * this.magmaBall.cd.baseFps, false);
        }
    }

    public function onMagmaBallHitBottom(bcx: Int, bcy: Int): Void {
        this.forcedNextAttack = en.mob.boss.DookuBeastAction.PhaseAttackEnd;
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        var r: Int = 1080;
        var a: tool.Area = new tool.Area(r, null);
        a.setAbsolutePos(bcx * 24, bcy * 24);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var flag: Bool;
            var e1: Entity;
            e1 = e.next();
            if (e1 != this && e1.life > 0) {
                if (!(e1.life > 0 && !e1.destroyed)) {
                    flag = false;
                } else {
                    if (e1.useRectHitbox) {
                        var flag2: Bool;
                        if (a.isCircle) {
                            var value: Float;
                            if (a.relativeTo == null) {
                                value = a.x;
                            } else {
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                value = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (a.relativeTo == null) {
                                    value2 = a.x;
                                } else {
                                    var aRelativeTo2: Entity;
                                    aRelativeTo2 = a.relativeTo;
                                    value2 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (a.relativeTo == null) {
                                    value3 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo3: Entity;
                                        aRelativeTo3 = a.relativeTo;
                                        value3 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo4: Entity;
                                        aRelativeTo4 = a.relativeTo;
                                        value3 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                    }
                                }
                                flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (a.relativeTo == null) {
                                    value4 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo5: Entity;
                                        aRelativeTo5 = a.relativeTo;
                                        value4 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
                                        value4 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                    }
                                }
                                flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value5: Float;
                            if (a.relativeTo == null) {
                                value5 = a.x;
                            } else {
                                var aRelativeTo7: Entity;
                                aRelativeTo7 = a.relativeTo;
                                value5 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx * 0.5) {
                                var value6: Float;
                                if (a.relativeTo == null) {
                                    value6 = a.x;
                                } else {
                                    var aRelativeTo8: Entity;
                                    aRelativeTo8 = a.relativeTo;
                                    value6 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag2 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx * 0.5;
                            } else {
                                flag2 = false;
                            }
                            var flag4: Bool;
                            if (flag2) {
                                var value7: Float;
                                if (a.relativeTo == null) {
                                    value7 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo9: Entity;
                                        aRelativeTo9 = a.relativeTo;
                                        value7 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
                                        value7 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                    }
                                }
                                flag4 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            if (flag4) {
                                var value8: Float;
                                if (a.relativeTo == null) {
                                    value8 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        value8 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
                                        aRelativeTo12 = a.relativeTo;
                                        value8 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        var flag2: Bool;
                        if (a.isCircle) {
                            var value9: Float;
                            if (a.relativeTo == null) {
                                value9 = a.x;
                            } else {
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                value9 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var value10: Float;
                            if (a.relativeTo == null) {
                                value10 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo14: Entity;
                                    aRelativeTo14 = a.relativeTo;
                                    value10 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    value10 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var value11: Float;
                            value11 = (e1.cx + e1.xr) * 24.0;
                            var value12: Float;
                            value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var value13: Float;
                            if (a.relativeTo == null) {
                                value13 = a.x;
                            } else {
                                var aRelativeTo16: Entity;
                                aRelativeTo16 = a.relativeTo;
                                value13 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if ((e1.cx + e1.xr) * 24.0 >= value13 - a.widPx * 0.5 - e1.radius * 0.75) {
                                var value14: Float;
                                if (a.relativeTo == null) {
                                    value14 = a.x;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
                                    value14 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                flag2 = (e1.cx + e1.xr) * 24.0 < value14 + a.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag5: Bool;
                            if (flag2) {
                                var value15: Float;
                                if (a.relativeTo == null) {
                                    value15 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        value15 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
                                        value15 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                    }
                                }
                                flag5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - a.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value16: Float;
                                if (a.relativeTo == null) {
                                    value16 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        value16 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo21: Entity;
                                        aRelativeTo21 = a.relativeTo;
                                        value16 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                    }
                                }
                                flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + a.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && super.isOpponent(e1)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.phaseAttackEndInf.power, null);
                atk.addTag(9);
                atk.addTag(7);
                atk.addTag(5);
                tool.atk.AttackUtils.hit(atk, e1);
            }
        }
        this.floatingPlatforms[0].killPf(cast 7, 0, true);
        this.floatingPlatforms[1].killPf(cast 0, 0, true);
        this.floatingPlatforms[2].killPf(cast 7, 0, true);
        var value17: Null<Float> = 0.35;
        var value18: Null<Float> = cast 2;
        if (value18 == null) {
            value18 = 0.1;
        }
        if (value17 == null) {
            value17 = 0.35;
        }
        this._level.fx.customMask(10092544, cast(value17, Float), 0.04, cast(value18, Float), cast(value18, Float) * 1.5, null);
        this._level.viewport.cancelShake();
        this._level.viewport.shakeS(2.0, 2.0, 2.0);
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.7, 0.5);
        }
        this._level.fx.dookuGiantMagmaBallExplosion(this.sbDookuFx, this.lvlDisp.emitterSpot.x, this.lvlDisp.emitterSpot.y);
        if (Main.ME.options.lightFlashes) {
            var _tween: Tween = this.tw.create_(function(): Dynamic {
                return this.flashBangMask.spr.alpha;
            },function(_setV: Dynamic): Void {
                this.flashBangMask.spr.alpha = cast(_setV, Float);
            },this.flashBangMask.spr.alpha,0.0, null,800.0);
        }
        if (this.alertGradients.length > 0) {
            for (ag in this.alertGradients) {
                if (ag != null && ag.parent != null) {
                    ag.parent.removeChild(ag);
                }
            }
        }
        if (this.alertSmokes.length > 0) {
            for (as in this.alertSmokes) {
                if (as != null && as.parent != null) {
                    as.parent.removeChild(as);
                }
            }
        }
        for (pft in this.phasefloatingPlatforms) {
            if (pft.customId == "platformTemporaryBig") {
                this.delayer.addS("PhasePfLargeDestr", () -> {
        this._level.fx.wallFragmentExplosion(pft.get_pfCenterX(), pft.get_rFootY(), pft.get_rFootY() + 1.0, 1997013);
        this._level.fx.stoneExplosion(pft.get_pfCenterX(), pft.get_rFootY(), 48.0, 1841690, null, null);
        this._level.fx.shockwave(pft.get_pfCenterX(), pft.get_rFootY(), 48.0);
        pft.destroy();
        return;
    }, 0.5);
            } else {
                this._level.fx.wallFragmentExplosion(pft.get_pfCenterX(), pft.get_rFootY(), pft.get_rFootY() + 1.0, 1997013);
                this._level.fx.stoneExplosion(pft.get_pfCenterX(), pft.get_rFootY(), 48.0, 1841690, null, null);
                this._level.fx.shockwave(pft.get_pfCenterX(), pft.get_rFootY(), 48.0);
                pft.destroy();
            }
        }
        this.phasefloatingPlatforms = null;
        this.magmaBall.destroy();
        this.magmaBall = null;
        this.resetAndWait(this.phaseAttackInf.lockAiAfter);
    }

    public function resetScreenFlightPos(): Void {
        this.head.visible = true;
        super.removeAllAffects(5);
        this.isOnBg = false;
        super.cancelVelocities();
        this.frict = 0.3;
        super.disableAllPhysics(true);
        this.hei = 312.0;
        this.radius = 84.0;
    }

    public function createFirePillar(): Void {
        this.firePillarCount++;
        this._level.lAudio.playEvent(hxd.Res.load(this.kindleInf.sfxCharge).toSound(), null, null, null);
        if (this.bossRushModifiers.enabled && (this.firePillarCount : Int) % 3 == 0) {
            (new en.FirePillarHorizontal(this, "kindleFire", this._level.game.hero.cx, this._level.game.hero.cy, cast(this.kindleInf.props.height, Float), cast(this.kindleInf.props.width, Float), cast(this.kindleInf.props.delay, Float), null)).init();
        } else {
            var newPf: en.inter.DookuBreakableFloor = this.getPfOnXPos(this._level.game.hero.cx, false, true, cast 0);
            (new en.FirePillar(this, "kindleFire", this._level.game.hero.cx, this._level.game.hero.cy, cast(this.kindleInf.props.width, Float), cast(this.kindleInf.props.height, Float), cast(this.kindleInf.props.delay, Float), newPf)).init();
        }
    }

    public function createRock(x: Float, y: Float, vel: Float, dmg: Int, big: Bool = false): Void {
        if (this._level.game.hasCinematic() || this.life <= 0 || this.destroyed) {
            return;
        }
        this._level.fx.dookuGrabWall(this.getLeftHandX(true) + (this.dir == -1 ? 72 : 96) * -this.dir, this.getLeftHandY(), -this.dir);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
        atk.addTag(7);
        var bu: en.bu.DookuRock;
        if (big) {
            var dookuRockBig: en.bu.DookuRockBig = new en.bu.DookuRockBig(this, atk);
            dookuRockBig.init();
            bu = dookuRockBig;
        } else {
            var dookuRock: en.bu.DookuRock = new en.bu.DookuRock(this, atk);
            dookuRock.init();
            bu = dookuRock;
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/purpleDLC_dookuBeast_wallRocks_release.wav", hxd.res.Sound) : hxd.res.Sound), this.get_headX(), this.get_headY(), null, null, null);
        bu.initOrigin(x, y);
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        bu.dy = -1.0 * (0.8 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999);
        bu.dx = vel;
    }

    public function createFireBall(): Void {
        if (!this._level.game.hasCinematic() && this.life > 0 && !this.destroyed) {
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.fireBallInf.power, null);
            var bu: en.bu.DookuBFireBall = new en.bu.DookuBFireBall(this, atk, this.head.targetAngle * 0.01745329238, cast(this.fireBallInf.props.move, Float), 10289152);
            bu.init();
            this._level.lAudio.playEventAt(hxd.Res.load(this.fireBallInf.sfxRelease).toSound(), this.get_headX(), this.get_headY(), null, null, null);
            bu.initOrigin(this.getJawX(), this.getJawY());
            bu.onBulletHit = (this_, e) -> {
        if (this_ == this.aTarget) {
            this._level.lAudio.playEvent(hxd.Res.load(this.fireBallInf.sfxHit).toSound(), null, null, null);
        } else {
            this._level.lAudio.playEventAt(hxd.Res.load(this.fireBallInf.sfxHit).toSound(), (bu.cx + bu.xr) * 24.0, (bu.cy + bu.yr) * 24.0 - bu.hei * 0.5, null, null, null);
        }
        return;
    };
            var spitFx: HParticle = this._level.fx.playDookuAnim(this.sbDookuFx, "fxSpitFire", this.get_headX(), this.get_headY() + 30.0, this.dir);
            this._level.fx.attachToEntity(spitFx, this, null, null);
            return;
        }
    }

    public function spawnBatVolley(cx: Int, cy: Int, dirX: Int, dirY: Int, count: Int, delayQ: Float, batVolleySpawnOrder: Array<Int>, height: Int, speed: Float, power: Dynamic, sineAmp: Float, sineFreq: Float, cb: (Void -> Void)): Void {
        var horOffsetMul: Int = (dirX == 0 ? 1 : 0);
        var verOffsetMul: Int = (dirY == 0 ? 1 : 0);
        var horOffset: Float = height / 2.0 * 24.0 * horOffsetMul;
        var verOffset: Float = height / 2.0 * 24.0 * verOffsetMul;
        var fxX: Int = cx * 24;
        var fxY: Int = cy * 24;
        this._level.fx.attackAnnounceOutOfScreen(null, (fxX : Float), (fxY : Float), this._level.viewport);
        this._level.fx.attackAnnounceOutOfScreen(null, fxX + horOffset, fxY + verOffset, this._level.viewport);
        this._level.fx.attackAnnounceOutOfScreen(null, fxX - horOffset, fxY - verOffset, this._level.viewport);
        var ang: Float = Math.atan2(dirY, dirX);
        var curSpawnOrder: Array<Int> = batVolleySpawnOrder.copy();
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, null);
        a.addTag(7);
        for (sx in 0...Std.int(count)) {
            var delay: Float;
            delay = sx * delayQ;
            this.delayer.addS("shootBat", () -> {
        var dir: Int = (dirX == -1 ? -1 : 1);
        var managerDookuBatManager: en.DookuBatManager = this.manager.dookuBatManager;
        var diffMult: Float = this.get_diffMult();
        var b: en.bu.DookuBatBullet = managerDookuBatManager.createBat(this, a, ang, speed * diffMult, dir, sineAmp, sineFreq, false);
        b.maxDist = 2400.0;
        b.sprite.scaleX = dir;
        var offset: Float = (height / 2.0 - curSpawnOrder[sx] * (height / count)) * 24.0;
        var diffX: Float = offset * (dirY == 0 ? 0 : 1);
        var diffY: Float = offset * (dirX == 0 ? 0 : 1);
        b.initOrigin(cx * 24 + diffX, cy * 24 + diffY);
        if (cb != null) {
            cb();
        }
        return;
    }, delay);
        }
    }

    public function getActionCooldown(action: en.mob.boss.DookuBeastAction): Float {
        var pf: en.inter.DookuBreakableFloor;
        switch (action) {
            case Idle:
                return 0.0;
            case HeadLaser:
                var n: Int = 0;
                var floatingPlatforms2: Array<en.inter.DookuBreakableFloor> = cast this.floatingPlatforms;
                while (true) {
                    if (n >= floatingPlatforms2.length) {
                        break;
                    }
                    pf = floatingPlatforms2[n];
                    n++;
                    if (pf.cd != null && (pf.cd.fastCheck.exists(1623195648) || pf.cd.fastCheck.exists(834666496))) {
                        return 1000.0;
                    }
                }
                var oldSkill: OldSkill = super.getOldSkill("headLaser");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "headLaser";
                }
                var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                return downcast.framesToSec(downcast.coolDownF);
            case OnHeroHeadLaser:
                var oldSkill2: OldSkill = super.getOldSkill("onHeroHeadLaser");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "onHeroHeadLaser";
                }
                var downcast2: tool.skill.OldMobSkill = Std.downcast(oldSkill2, tool.skill.OldMobSkill);
                return downcast2.framesToSec(downcast2.coolDownF);
            case TargetedHeadLaser:
                var oldSkill3: OldSkill = super.getOldSkill("targetHeadLaser");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "targetHeadLaser";
                }
                var downcast3: tool.skill.OldMobSkill = Std.downcast(oldSkill3, tool.skill.OldMobSkill);
                return downcast3.framesToSec(downcast3.coolDownF);
            case ScreenFlight:
                var oldSkill4: OldSkill = super.getOldSkill("screenFlight");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "screenFlight";
                }
                var downcast4: tool.skill.OldMobSkill = Std.downcast(oldSkill4, tool.skill.OldMobSkill);
                return downcast4.framesToSec(downcast4.coolDownF);
            case SpawnMobs:
                var n2: Int = 0;
                var inlineL41: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
                while (true) {
                    if (n2 >= inlineL41.length) {
                        break;
                    }
                    var m: en.Mob;
                    m = inlineL41[n2];
                    n2++;
                    if (m != this) {
                        return 1000.0;
                    }
                }
                var n3: Int = 0;
                var floatingPlatforms3: Array<en.inter.DookuBreakableFloor> = cast this.floatingPlatforms;
                while (true) {
                    if (n3 >= floatingPlatforms3.length) {
                        break;
                    }
                    pf = floatingPlatforms3[n3];
                    n3++;
                    if (pf.cd != null && (pf.cd.fastCheck.exists(1623195648) || pf.cd.fastCheck.exists(834666496))) {
                        return 1000.0;
                    }
                }
                var oldSkill5: OldSkill = super.getOldSkill("spawnMobs");
                return oldSkill5.framesToSec(oldSkill5.coolDownF);
            case WallRocks:
                var oldSkill6: OldSkill = super.getOldSkill("wallRocks");
                if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "wallRocks";
                }
                var downcast5: tool.skill.OldMobSkill = Std.downcast(oldSkill6, tool.skill.OldMobSkill);
                return downcast5.framesToSec(downcast5.coolDownF);
            case GrabWall:
                return 0.0;
            case PfStompFromBg:
                return 0.0;
            case PfStomp:
                return 0.0;
            case PhaseAttack:
                return 0.0;
            case PhaseAttackEnd:
                return 0.0;
            case GoBackground:
                return 0.0;
            case FireBall:
                var oldSkill7: OldSkill = super.getOldSkill("fireBall");
                if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "fireBall";
                }
                var downcast6: tool.skill.OldMobSkill = Std.downcast(oldSkill7, tool.skill.OldMobSkill);
                return downcast6.framesToSec(downcast6.coolDownF);
            case KindleFire:
                var oldSkill8: OldSkill = super.getOldSkill("kindleFire");
                if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "kindleFire";
                }
                var downcast7: tool.skill.OldMobSkill = Std.downcast(oldSkill8, tool.skill.OldMobSkill);
                return downcast7.framesToSec(downcast7.coolDownF);
            case BatVolley:
                var oldSkill9: OldSkill = super.getOldSkill("batVolley");
                if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "batVolley";
                }
                var downcast8: tool.skill.OldMobSkill = Std.downcast(oldSkill9, tool.skill.OldMobSkill);
                return downcast8.framesToSec(downcast8.coolDownF);
            case Grab:
                var oldSkill10: OldSkill = super.getOldSkill("grab");
                if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grab";
                }
                var downcast9: tool.skill.OldMobSkill = Std.downcast(oldSkill10, tool.skill.OldMobSkill);
                return downcast9.framesToSec(downcast9.coolDownF);
            default:
                return 0.0;
        }
    }

    public function createAlly(posX: Int, posY: Int, k: String, elite: Null<Bool> = false): en.Mob {
        var level2: pr.Level = this._level;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var e: en.Mob = en.Mob.create(k, level2, posX, posY, levelMap.mobDmgTier);
        e.setAffectS(35, 99999.0);
        e.setAffectS(63, 3.0);
        e.setNemesisTarget(this.aTarget);
        e.disableDeathSplatter = true;
        e.disableSplatter = true;
        e.forceBodyPart = true;
        var i: Int = 0;
        var countAffect: Int = super.countAffect(115);
        while (i < countAffect) {
            i++;
            e.setAffectS(115, 99999.0, cast 0, null);
        }
        e.reveal();
        if (cast(elite, Bool)) {
            e.setElite(true);
            e.setAffectS(28, 1.0);
            e.lockAiS(3.0);
        } else {
            e.setAffectS(28, 1.0);
            e.lockAiS(1.5);
        }
        if (k == "HauntedArmor") {
            (cast e : en.mob.HauntedArmor).awake();
        }
        return e;
    }

    public function isLasering(): Bool {
        if (this.life > 0 && !this.destroyed && this.cd != null) {
            if (!this.cd.fastCheck.exists(192937984) && !this.cd.fastCheck.exists(195035136)) {
                return this.cd.fastCheck.exists(197132288);
            }
            return true;
        }
        return false;
    }

    public function isOnFireballTravel(): Bool {
        if (this.life > 0 && !this.destroyed && this.cd != null) {
            return this.cd.fastCheck.exists(1637875712);
        }
        return false;
    }

    public function checkAllActionInCD(deck: RandDeck<en.mob.boss.DookuBeastAction>): Bool {
        for (action in (cast (cast (deck.a)) : Array<en.mob.boss.DookuBeastAction>)) {
            if (this.getActionCooldown(action) <= 0.0) {
                return false;
            }
        }
        return true;
    }

    public override function interruptSkills(): Void {
    }

    public function resetAndWait(waitTime: Float = 2.0): Void {
        var waitTime1: Float = this.adaptWaitTime(waitTime);
        this.reset();
        super.cancelVelocities();
        if (waitTime1 > 0.0) {
            var cd2: tool.Cooldown = this.cd;
            waitTime1 *= this.cd.baseFps;
            cd2._setF(180355072, waitTime1, false);
        }
    }

    public function adaptWaitTime(waitTime: Float): Float {
        if ((this.bossLevel >= 2 || this.get_hardMode()) && this.curAction == en.mob.boss.DookuBeastAction.FireBall) {
            waitTime = 0.0;
        }
        return waitTime;
    }

    public function adaptNextAnticipatedAttack(newAction: en.mob.boss.DookuBeastAction): Void {
        if ((this.bossLevel >= 2 || this.get_hardMode()) && newAction == en.mob.boss.DookuBeastAction.FireBall) {
            this.nextAnticipatedAttack = en.mob.boss.DookuBeastAction.PfStomp;
        }
    }

    public function resetAction(): Void {
        this.reset();
        super.cancelVelocities();
        this.pickNextAction();
    }

    public function reset(): Void {
        this.curAction = en.mob.boss.DookuBeastAction.Idle;
        this.onWall = false;
        super.removeAllAffects(5);
        this._level.game.hero.collisionMode = CollisionMode.Normal;
        super.unlockAi();
    }

    public function pickNextAction(): Void {
        if (this.curAction != en.mob.boss.DookuBeastAction.Idle) {
            return;
        }
        var newAction: en.mob.boss.DookuBeastAction = en.mob.boss.DookuBeastAction.Idle;
        if (this.forcedNextAttack != null) {
            newAction = this.forcedNextAttack;
            this.forcedNextAttack = null;
        } else {
            var phaseDeck: RandDeck<en.mob.boss.DookuBeastAction> = (this.bossLevel < 2 ? this.phase1Action : this.phase2Action);
            var nextAnticipatedAttack: en.mob.boss.DookuBeastAction;
            if (this.nextAnticipatedAttack != null) {
                nextAnticipatedAttack = this.nextAnticipatedAttack;
                newAction = nextAnticipatedAttack;
            } else {
                nextAnticipatedAttack = phaseDeck.pop();
                newAction = nextAnticipatedAttack;
            }
            if (this.checkAllActionInCD(phaseDeck)) {
                this.resetAndWait(cast 1);
            }
            if (nextAnticipatedAttack != null) {
                while (this.getActionCooldown(newAction) > 0.0) {
                    newAction = phaseDeck.pop();
                }
            }
            this.nextAnticipatedAttack = phaseDeck.pop();
        }
        this.adaptNextAnticipatedAttack(newAction);
        this.lastAction = newAction;
        this.setAction(newAction);
    }

    public function setAction(newAction: en.mob.boss.DookuBeastAction, isAQueueAttack: Bool = false): Void {
        this.curAction = newAction;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(180355072);
        if (!this.startAction(newAction, isAQueueAttack)) {
            this.resetAndWait(cast 1);
        }
    }

    public function startAction(action: en.mob.boss.DookuBeastAction, isAQueueAttack: Bool = false): Bool {
        this.move.stop();
        this.anchorPoint = this.lvlDisp.getParallax("DBA_moon");
        switch (action) {
            case Idle:
                return false;
            case HeadLaser:
                if (!isAQueueAttack) {
                    this.queueCount = 2;
                    this.targetIndex = 0;
                }
                this.laserS = 0.0;
                this.actualTl = this.laserTl.pop();
                this.headlaserTargetX = this.actualTl[this.targetIndex].pos * 24;
                this.headlaserTargetY = this.maxBattleZoneY;
                var oldSkill: OldSkill = super.getOldSkill("headLaser");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "headLaser";
                }
                return Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
            case OnHeroHeadLaser:
                this.headlaserTargetX = this._level.game.hero.cx * 24;
                this.headlaserTargetY = this._level.game.hero.cy * 24;
                var oldSkill2: OldSkill = super.getOldSkill("onHeroHeadLaser");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "onHeroHeadLaser";
                }
                return Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepare(null);
            case TargetedHeadLaser:
                this.laserS = 0.0;
                this.targetHLPf = this.getPfOnXPos(this.cx);
                if (this.targetHLPf == null) {
                    this.resetAction();
                    return true;
                }
                this.headlaserTargetX = this.targetHLPf.get_rightX() * 24;
                this.headlaserTargetY = this.maxBattleZoneY;
                var oldSkill3: OldSkill = super.getOldSkill("targetHeadLaser");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "targetHeadLaser";
                }
                return Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepare(null);
            case ScreenFlight:
                var oldSkill4: OldSkill = super.getOldSkill("screenFlight");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "screenFlight";
                }
                return Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepare(null);
            case SpawnMobs:
                return super.getOldSkill("spawnMobs").prepare(null);
            case WallRocks:
                if (!this.onWall) {
                    this.forcedNextAttack = en.mob.boss.DookuBeastAction.GrabWall;
                    this.resetAction();
                    return true;
                }
                var oldSkill5: OldSkill = super.getOldSkill("wallRocks");
                if (!Std.is(oldSkill5, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "wallRocks";
                }
                return Std.downcast(oldSkill5, tool.skill.OldMobSkill).prepare(null);
            case GrabWall:
                return super.getOldSkill("grabWall").prepare(null);
            case PfStompFromBg:
                this.targetStpPf = this.getPfOnXPos(this._level.game.hero.cx);
                if (this.targetStpPf == null) {
                    this.resetAction();
                    return true;
                }
                var oldSkill6: OldSkill = super.getOldSkill("platformStompFromBg");
                if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "platformStompFromBg";
                }
                return Std.downcast(oldSkill6, tool.skill.OldMobSkill).prepare(null);
            case PfStomp:
                this.targetStpPf = this.getPfOnXPos(this.cx);
                if (this.targetStpPf == null) {
                    this.resetAction();
                    return true;
                }
                var oldSkill7: OldSkill = super.getOldSkill("platformStomp");
                if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "platformStomp";
                }
                return Std.downcast(oldSkill7, tool.skill.OldMobSkill).prepare(null);
            case PhaseAttack:
                var oldSkill8: OldSkill = super.getOldSkill("phaseAttack");
                if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "phaseAttack";
                }
                return Std.downcast(oldSkill8, tool.skill.OldMobSkill).prepare(null);
            case PhaseAttackEnd:
                var oldSkill9: OldSkill = super.getOldSkill("phaseAttackEnd");
                if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "phaseAttackEnd";
                }
                return Std.downcast(oldSkill9, tool.skill.OldMobSkill).prepare(null);
            case GoBackground:
                return super.getOldSkill("goBackground").prepare(null);
            case FireBall:
                var oldSkill10: OldSkill = super.getOldSkill("fireBall");
                if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "fireBall";
                }
                return Std.downcast(oldSkill10, tool.skill.OldMobSkill).prepare(null);
            case KindleFire:
                var oldSkill11: OldSkill = super.getOldSkill("kindleFire");
                if (!Std.is(oldSkill11, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "kindleFire";
                }
                return Std.downcast(oldSkill11, tool.skill.OldMobSkill).prepare(null);
            case BatVolley:
                var oldSkill12: OldSkill = super.getOldSkill("batVolley");
                if (!Std.is(oldSkill12, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "batVolley";
                }
                return Std.downcast(oldSkill12, tool.skill.OldMobSkill).prepare(null);
            case Grab:
                var oldSkill13: OldSkill = super.getOldSkill("grab");
                if (!Std.is(oldSkill13, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grab";
                }
                return Std.downcast(oldSkill13, tool.skill.OldMobSkill).prepare(null);
            default:
                return false;
        }
    }

    public override function onScream(): Void {
        super.onScream();
        this._level.viewport.shakeS(0.0, 1.0, 3.0);
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.3, 1.0);
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_shout.wav", hxd.res.Sound) : hxd.res.Sound), this.get_headX(), this.get_headY(), null, null, null);
    }

    public override function canLevelUp(): Bool {
        if (!super.hasSkillCharging() && this.life > 0) {
            if (super.aiLocked()) {
                return this.cd.fastCheck.exists(180355072);
            }
            return true;
        }
        return false;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "headLaser") {
            this.queueCount--;
            if (this.queueCount > 0) {
                this.targetIndex++;
                this.setAction(en.mob.boss.DookuBeastAction.HeadLaser, true);
                return;
            }
            if (this.queueCount == 0) {
                this.setAction(en.mob.boss.DookuBeastAction.OnHeroHeadLaser, false);
                return;
            }
        } else {
            if (k == "screenFlight") {
                this.resetScreenFlightPos();
                this.forcedNextAttack = en.mob.boss.DookuBeastAction.PfStompFromBg;
                this.curAction = en.mob.boss.DookuBeastAction.Idle;
                this.pickNextAction();
            } else {
                if (k == "onHeroHeadLaser") {
                    this.sprite.resetGlowToBaseColor();
                } else {
                    if (k == "throwingRock") {
                        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                            sprite2.anim.state.setAnimationByName(0, "hangTheTowerEnd", false);
                        }
                    } else {
                        if (k == "fireBall") {
                            var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                            if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                                sprite3.anim.state.setAnimationByName(0, "atkFireballEnd", false);
                            }
                            this.frict = 0.3;
                        }
                    }
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.fastCheck.exists(1642070016)) {
            if (super.isOpponent(e) && !e.cd._hasSetF(1650458624, e.cd.baseFps, false)) {
                tool.atk.AttackUtils.createFromMobAndHit(this, super.getOldSkillInfos("screenFlight").power, null, e);
            }
            if (Std.is(e, en.inter.DookuBreakableFloor)) {
                var pf: en.inter.DookuBreakableFloor;
                pf = (cast e : en.inter.DookuBreakableFloor);
                var gameController: tool.Controller.ControllerAccess;
                gameController = this._level.game.controller;
                if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                    gameController.parent.gc.rumble(0.3, 0.2);
                }
                pf.killPf(null);
            }
        }
    }

    public override function pickColorBlink(a: tool.atk.AttackData): Void {
        if (a.isSuccess()) {
            if (a.dmgType == DamageType.Physical) {
                this.colorBlink((Main.ME != null && Main.ME.options.noBlood == false ? 16711680 : 16221445), 0.9, 0.15);
            } else {
                if (a.dmgType == DamageType.BleedExplosion) {
                    this.colorBlink(11813835, 0.9, 0.15);
                }
            }
        }
    }

    public override function colorBlink(c: Int, pow_: Null<Float> = 1.0, t: Null<Float> = 0.1): Void {
        var value: Null<Float> = cast(pow_, Float) / 1.5;
        var spr: HSprite = (this.damageSprOverride != null ? this.damageSprOverride : this.spr);
        if (this.destroyed || spr == null) {
            return;
        }
        if (this.sprite.anim.get_colorMatrix() == null) {
            this.sprite.anim.set_colorMatrix(h3d.Matrix.I());
        }
        var powers: hl.NativeArray<Null<Float>> = new hl.NativeArray<Null<Float>>(1);
        powers[0] = value;
        var blinkPow: Array<Null<Float>> = cast hl.types.ArrayObj.alloc(powers);
        var _tween: Tween = this.tw.create_(function(): Dynamic {
            return blinkPow[0];
        },function(_setV: Dynamic): Void {
            blinkPow[0] = _setV;
        },null,0.0, null,cast(t, Float) * 1000.0);
        var tween: Tween = _tween;
        _tween.onUpdate = () -> {
        if (this.destroyed) {
            _tween.endWithoutCallbacks();
            return;
        }
        var colorMatrix: h3d.Matrix = this.sprite.anim.get_colorMatrix();
        this.colorBlend(colorMatrix, c, cast(blinkPow[0], Float));
        return;
    };
        _tween.onEnd = function() {
        if (this.destroyed) {
            return;
        }
        this.sprite.anim.set_colorMatrix(this.colorMatrix);
    };
        this.head.colorBlink(c, value, t);
    }

    public function getPfOnXPos(xPos: Int, returnCloserIfNull: Bool = true, forceEnabled: Bool = true, safeOffset: Float = 1.0): en.inter.DookuBreakableFloor {
        var pf: en.inter.DookuBreakableFloor = null;
        for (pf_it in this.floatingPlatforms) {
            pf = pf_it;
            if (!pf.enabled && forceEnabled || !(xPos >= pf.get_leftX() - safeOffset)) {
                continue;
            }
            if (pf.get_rightX() + safeOffset >= xPos) {
                return pf;
            }
        }
        var closer: en.inter.DookuBreakableFloor = null;
        var floatingPlatforms: Array<en.inter.DookuBreakableFloor>;
        if (returnCloserIfNull) {
            floatingPlatforms = cast this.floatingPlatforms;
        } else {
            return null;
        }
        for (pf in floatingPlatforms) {
            if (!pf.enabled && forceEnabled) {
                continue;
            }
            if (closer == null) {
                closer = pf;
            } else {
                var value: Float;
                value = Math.abs(Math.abs(xPos) - Math.abs(pf.get_pfCenterX() / 24.0));
                var value2: Float;
                value2 = Math.abs(Math.abs(xPos) - Math.abs(closer.get_pfCenterX() / 24.0));
                if (value < value2) {
                    closer = pf;
                }
            }
        }
        return closer;
    }

    public function getClosestWallPos(): Int {
        var value: Float = this.wallPos[0].cx * 24;
        var value2: Float = this.wallPos[0].cy * 24;
        var value3: Float = (this.cx + this.xr) * 24.0;
        var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var value5: Float = Math.sqrt((value3 - value) * (value3 - value) + (value4 - value2) * (value4 - value2));
        var value6: Float = this.wallPos[1].cx * 24;
        var value7: Float = this.wallPos[1].cy * 24;
        var value8: Float = (this.cx + this.xr) * 24.0;
        var value9: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return (Math.sqrt((value8 - value6) * (value8 - value6) + (value9 - value7) * (value9 - value7)) >= value5 ? 0 : 1);
    }

    public override function behaviourAi(): Void {
        if ((this.curAction == en.mob.boss.DookuBeastAction.Idle || this.cd.fastCheck.exists(180355072)) && super.getChargingOldSkill() == null && !this.cd.fastCheck.exists(1639972864) && !this.cd.fastCheck.exists(1635778560) && !this.move.hasTarget() && !this.onWall) {
            this.pickNewTarget();
        }
        if (this.nemesisTarget != null) {
            super.setAttackTarget(this.nemesisTarget);
        }
        if (this.cd.fastCheck.exists(1635778560) && this.nextAnticipatedAttack != en.mob.boss.DookuBeastAction.PhaseAttack && (this.bossLevel > 1 || this.get_hardMode()) && !this.cd.fastCheck.exists(195035136) && this.curAction == en.mob.boss.DookuBeastAction.Idle && this.life > 0 && !this.destroyed && Math.abs(Math.abs(this.cx) - Math.abs(this._level.game.hero.cx)) < 6.0) {
            this.forcedNextAttack = en.mob.boss.DookuBeastAction.TargetedHeadLaser;
            this.pickNextAction();
        }
        if (this.canPickANewAction()) {
            this.pickNextAction();
        }
    }

    public function canPickANewAction(): Bool {
        if (this.curAction == en.mob.boss.DookuBeastAction.Idle && this.life > 0 && !this.destroyed && !this.cd.fastCheck.exists(180355072) && !this.cd.fastCheck.exists(1635778560)) {
            return !this.isLasering();
        }
        return false;
    }

    public override function postUpdate(): Void {
        if (this.cd.fastCheck.exists(1646264320) && this.targetGrabPf != null) {
            var value: Float = (this.cx + this.xr) * 24.0;
            var newFootX: Int = Std.int(value + (this.targetGrabPf.get_pfCenterX() - value) * (this.grabS * super.get_tmod()));
            var value2: Float = (this.cy + this.yr) * 24.0;
            var newFootY: Int = Std.int(value2 + (this.targetGrabPf.get_rFootY() - value2) * (this.grabS * super.get_tmod()));
            super.setPosPixel(newFootX, newFootY);
            var x: Float = this.getLeftHandX();
            var y: Float = this.getLeftHandY();
            this._level.game.hero.cx = Std.int(x / 24.0);
            this._level.game.hero.cy = Std.int(y / 24.0) + 2;
            this._level.game.hero.xr = (x - this._level.game.hero.cx * 24) / 24.0;
            this._level.game.hero.yr = (y - this._level.game.hero.cy * 24) / 24.0;
            if (this.dookuFist != null) {
                var dookuFist: HSprite;
                dookuFist = this.dookuFist;
                dookuFist.x = x;
                dookuFist.y = y;
            }
        }
        super.postUpdate();
        this.sprite.update();
        var x2: Float = this.get_headX();
        var y2: Float = this.get_headY();
        this.head.cx = Std.int(x2 / 24.0);
        this.head.cy = Std.int(y2 / 24.0);
        this.head.xr = (x2 - this.head.cx * 24) / 24.0;
        this.head.yr = (y2 - this.head.cy * 24) / 24.0;
        this.head.dx = this.dx;
        this.head.dy = this.dy;
        if (this.cd.fastCheck.exists(192937984) || this.cd.fastCheck.exists(197132288)) {
            if (this.cd.fastCheck.exists(192937984)) {
                var headlaserTargetX2: Float;
                headlaserTargetX2 = this.headlaserTargetX;
                this.headlaserTargetX = headlaserTargetX2 + (this.actualTl[this.targetIndex].pos * 24 - headlaserTargetX2) * (this.laserS * super.get_tmod());
            }
            this.applyLaser(this.getJawX(), this.getJawY(), this.headlaserTargetX, this.headlaserTargetY, (this.headlaserTargetX > this.get_headX() ? 1 : -1));
        } else if (this.cd.fastCheck.exists(195035136)) {
            var headlaserTargetX3: Float;
            headlaserTargetX3 = this.headlaserTargetX;
            this.headlaserTargetX = headlaserTargetX3 + (this.targetHLPf.get_leftX() * 24 - headlaserTargetX3) * (this.laserS * super.get_tmod());
            this.applyLaser(this.getJawX(), this.getJawY(), this.headlaserTargetX, this.headlaserTargetY, (this.headlaserTargetX > this.get_headX() ? 1 : -1));
        }
        if (super.isChargingSkill("headLaser") || super.isChargingSkill("targetHeadLaser")) {
            var chargingOldSkill: OldSkill = super.getChargingOldSkill();
            var r: Float;
            if (chargingOldSkill.chargeF <= 0.01) {
                r = 1.0;
            } else {
                var value3: Float;
                value3 = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (value3 < 0.0 ? 0.0 : (value3 > 1.0 ? 1.0 : value3));
            }
            if (!this.cd._hasSetF(1656750080, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.dookuLaserCharge(r, this.getJawX(), this.getJawY(), 16711706);
            }
        }
        if (this.stompFxWarningTop != null && !this.stompFxWarningTop.killed) {
            this.stompFxWarningTop.y = this._level.viewport.y - this._level.viewport.hei / 2.0 + 96.0;
        }
        if (this.stompFxWarningMid != null && !this.stompFxWarningMid.killed) {
            this.stompFxWarningMid.x = this._level.viewport.x - this._level.viewport.wid / 2.0 + 96.0;
        }
        if (this.isOnBg && this.anchorPoint != null) {
            var anchorPointBounds: h2d.col.Bounds = this.anchorPoint.bounds;
            var value4: Float = this.anchorPoint.x / (anchorPointBounds.xMax - anchorPointBounds.xMin) * this.anchorPoint.vwid + this.anchorPoint.view.x - this.anchorPoint.vwid * 0.5;
            var anchorPointBounds2: h2d.col.Bounds = this.anchorPoint.bounds;
            var newY: Float = this.anchorPoint.y / (anchorPointBounds2.yMax - anchorPointBounds2.yMin) * this.anchorPoint.vhei + this.anchorPoint.view.y - this.anchorPoint.vhei * 0.5;
            super.setPosPixel(value4, newY);
        }
        if (this.bossRushModifiers.enabled && this.sprite.isPlaying("atkGrabCaught")) {
            var current: spine.AnimationState.TrackEntry = this.sprite.anim.state.getCurrent(0);
            var curAnimTime: Float = current.animationLast;
            if (!this.bossRushModifiers.grabHeal && curAnimTime >= cast(this.grabInf.props.triggerDelay, Float)) {
                this.sprite.anim.timeScale = cast(this.grabInf.props.move, Float);
                this.bossRushModifiers.grabHeal = true;
            }
            if (this.bossRushModifiers.grabHeal && curAnimTime >= cast(this.grabInf.props.triggerDelay2, Float)) {
                this.sprite.anim.timeScale = 1.0;
                this.bossRushModifiers.grabHeal = false;
            }
        }
    }

    public function applyLaser(fromX: Float, fromY: Float, toX: Float, toY: Float, dir: Int): Void {
        var foundPf: Bool = false;
        for (pf in this.floatingPlatforms) {
            if (toX >= (pf.get_leftX() - 1) * 24 && (pf.get_rightX() + 1) * 24 >= toX && !pf.cd.fastCheck.exists(834666496)) {
                foundPf = true;
                this.headlaserTargetY = pf.get_floorY() * 24;
                var bump: Null<Float> = (this.cd.fastCheck.exists(197132288) ? this.onHeroLaserInf.props.bump : this.laserInf.props.bump);
                pf.addForce(cast(bump, Float) * super.get_tmod());
            }
        }
        if (!foundPf) {
            var vecX: Float = toX - fromX;
            var vecY: Float = toY - fromY;
            var length: Float = Math.sqrt(vecX * vecX + vecY * vecY);
            var normX: Float = vecX / length;
            var normY: Float = vecY / length;
            toX += Std.int(normX * 20.0 * 24.0);
            toY += Std.int(normY * 20.0 * 24.0);
        }
        if (!this.cd._hasSetF(1652555776, 0.9, false)) {
            this._level.fx.dookuLaser(fromX, fromY, toX, toY, dir, (this.cd.fastCheck.exists(197132288) ? 1.6 : 1.0));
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
                var value: Float;
                value = (e1.cx + e1.xr) * 24.0;
                var value2: Float;
                value2 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                var value3: Float;
                value3 = (fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY);
                var value4: Float;
                if ((fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY) == 0.0) {
                    value4 = (value - fromX) * (value - fromX) + (value2 - fromY) * (value2 - fromY);
                } else {
                    var value5: Float;
                    value5 = ((value - fromX) * (toX - fromX) + (value2 - fromY) * (toY - fromY)) / value3;
                    var value6: Float;
                    value6 = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
                    var value7: Float;
                    value7 = fromX + value6 * (toX - fromX);
                    value4 = (value - value7) * (value - value7) + (value2 - (fromY + value6 * (toY - fromY))) * (value2 - (fromY + value6 * (toY - fromY)));
                }
                var d: Float;
                d = Math.sqrt(value4);
                if (d < (this.cd.fastCheck.exists(197132288) ? 1.0 : 0.5) * 24.0) {
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !e1.cd._hasSetF(1654652928, e1.cd.baseFps, false)) {
                        var power: Dynamic = (this.cd.fastCheck.exists(197132288) ? this.onHeroLaserInf.power : this.laserInf.power);
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, power, null);
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            }
        }
    }

    @:analyzer(ignore) public override function fixedUpdate(): Void {
        if (this.magmaBall != null) {
            super.setAffectS(5, 2.0);
        }
        if (this.cd.fastCheck.exists(1637875712)) {
            this.dy = 0.0;
            this.dx = cast(this.fireBallInf.props.speed, Float) * this.get_wallDir();
            var rpCooldown = this.cd;
            var rpTime = cast(this.fireBallInf.props.delay, Float) * this.bossRushModifiers.fireballDelayMul * this.cd.baseFps;
            var rpOn: Bool;
            if (rpCooldown.fastCheck.exists(1658847232)) {
                rpOn = true;
            } else {
                rpTime = Math.ffloor(rpTime * 1000.0) / 1000.0;
                var rpEntry = rpCooldown.fastCheck.get(1658847232);
                if (!(rpEntry != null && rpTime < rpEntry.frames && false)) {
                    if (rpTime <= 0.0 && rpEntry != null) {
                        if (rpEntry != null) {
                            rpCooldown.cdList.remove(rpEntry);
                            rpEntry.frames = 0.0;
                            rpCooldown.fastCheck.remove(rpEntry.k);
                        }
                    } else {
                        if (rpEntry != null) {
                            rpEntry.frames = rpTime;
                        } else {
                            var rpNew = new tool.Cooldown.ToolCdInst(1658847232, rpTime);
                            rpCooldown.fastCheck.set(1658847232, rpNew);
                            rpCooldown.cdList.push(rpNew);
                        }
                    }
                }
                rpOn = false;
            }
            if (!rpOn) {
                this.createFireBall();
            }
            var value: Float = Math.abs(this.cx - this.wallPos[this.get_otherWallIdx()].cx);
            if (value < 2.0) {
                var sprite: en.mob.boss.DookuBeastSpr = this.sprite;
                if (sprite.dooku.cd == null || !sprite.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite.anim.state.setAnimationByName(0, "atkFireballEnd", false);
                }
                var cd3: tool.Cooldown = this.cd;
                cd3._unsetK(1637875712);
                this.frict = 0.3;
            }
        }
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(192937984) || this.cd.fastCheck.exists(195035136)) {
            this.laserS += cast(this.laserInf.props.speed, Float) * this.bossRushModifiers.laserSpeedMul * this.get_diffMult() * 0.03333333333333333;
        }
        if (this.cd.fastCheck.exists(1646264320)) {
            this.grabS += 0.0016666666666666668;
            if (this.bossRushModifiers.enabled) {
                var rpCooldown = this.cd;
                var rpTime = cast(this.grabInf.props.tick, Float) * this.cd.baseFps;
                var rpOn: Bool;
                if (rpCooldown.fastCheck.exists(1660944384)) {
                    rpOn = true;
                } else {
                    rpTime = Math.ffloor(rpTime * 1000.0) / 1000.0;
                    var rpEntry = rpCooldown.fastCheck.get(1660944384);
                    if (!(rpEntry != null && rpTime < rpEntry.frames && false)) {
                        if (rpTime <= 0.0 && rpEntry != null) {
                            if (rpEntry != null) {
                                rpCooldown.cdList.remove(rpEntry);
                                rpEntry.frames = 0.0;
                                rpCooldown.fastCheck.remove(rpEntry.k);
                            }
                        } else {
                            if (rpEntry != null) {
                                rpEntry.frames = rpTime;
                            } else {
                                var rpNew = new tool.Cooldown.ToolCdInst(1660944384, rpTime);
                                rpCooldown.fastCheck.set(1660944384, rpNew);
                                rpCooldown.cdList.push(rpNew);
                            }
                        }
                    }
                    rpOn = false;
                }
                if (!rpOn) {
                    super.heal(Std.int(this.maxLife * cast(this.grabInf.props.life, Float)));
                    var propsPower: Dynamic = this.grabInf.props.power2;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    var dmg: Float;
                    if (propsPower == null) {
                        dmg = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(propsPower);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                dmg = cast(propsPower, Float);
                            case TBool:
                                dmg = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = propsPower;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        dmg = trR1_var15[0];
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
                                        dmg = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        dmg = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            dmg = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            dmg = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                dmg = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                            default:
                                dmg = 0.0;
                        }
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                    a.addTag(7);
                    a.addTag(8);
                    tool.atk.AttackUtils.hit(a, this._level.game.hero);
                    var fxPts: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                    fxPts.push(new h2d.col.IPoint(this._level.game.hero.cx, this._level.game.hero.cy));
                    fxPts.push(new h2d.col.IPoint(this._level.game.hero.cx, this._level.game.hero.cy - 1));
                    fxPts.push(new h2d.col.IPoint(this._level.game.hero.cx, this._level.game.hero.cy - 2));
                    this._level.fx.flaskHealFree(this, 2337619, fxPts);
                    var value2: Null<Float> = 0.15;
                    var value3: Null<Float> = 0.1;
                    if (value3 == null) {
                        value3 = 0.1;
                    }
                    if (value2 == null) {
                        value2 = 0.35;
                    }
                    this._level.fx.customMask(2337619, cast(value2, Float), 0.04, cast(value3, Float), cast(value3, Float) * 1.5, null);
                    this._level.fx.healing(this, 16777215);
                    this._level.fx.healFountainSplash(this.get_headX(), this.get_headY(), 16777215);
                }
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
        if (this.dookuFist != null) {
            var dookuFist: HSprite = this.dookuFist;
            if (dookuFist != null && dookuFist.parent != null) {
                dookuFist.parent.removeChild(dookuFist);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.DookuBeast.__eclids;
    }
}
