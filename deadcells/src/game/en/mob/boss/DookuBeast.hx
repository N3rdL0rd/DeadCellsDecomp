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
    public var baseFlySpot: RandDeck;
    public var maxBattleZoneY: Int;
    public var laserInf: Rows.MobSkillRow;
    public var onHeroLaserInf: Rows.MobSkillRow;
    public var laserTl: RandDeck;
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
    public var phase1Action: RandDeck;
    public var phase2Action: RandDeck;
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
                var dlc2: String = (cast blueprint : Data.Mob_blueprints).item.dlc;
                var hasDlc: Bool;
                if (dlc2 != null) {
                    var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlc2);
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
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            if (sbDookuFx2 != null && sbDookuFx2.parent != null) {
                sbDookuFx2.parent.removeChild(sbDookuFx2);
            }
        }
        if (this.sbDookuFxAdd != null) {
            var sbDookuFxAdd2: HSpriteBatch = this.sbDookuFxAdd;
            if (sbDookuFxAdd2 != null && sbDookuFxAdd2.parent != null) {
                sbDookuFxAdd2.parent.removeChild(sbDookuFxAdd2);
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
        var var2: Int = Type.enumIndex(this.curAction);
        switch (var2) {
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
                    var var612: Int = 0;
                    var var617: Array<en.inter.DookuBreakableFloor> = pr.Level.inlineL41(this._level.entitiesByClass, 24137);
                        while (var612 < var617.length) {
                        var pf: en.inter.DookuBreakableFloor = var617[var612];
                        var612++;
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
            var rseed2: Rand = this.rseed;
            var var20: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var20;
            cd3._setF(1639972864, (((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 + 0.2) * 2.2 * cd2.baseFps, false);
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
        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
            sprite2.anim.state.setAnimationByName(0, "death", false);
        }
        this.head.visible = false;
        var cd9: tool.Cooldown = this.cd;
        cd9._setF(1629487104, 99999.0 * this.cd.baseFps, false);
        var cd10: tool.Cooldown = this.cd;
        cd10._setF(180355072, 99999.0 * this.cd.baseFps, false);
        var gc: GameCinematic = new GameCinematic();
        var var80: User = (this._level == null ? null : this._level.game.user);
        var80.story.counters.set("killedDookuBeast", 1);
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
        var var22: String;
        var var83: Rows.ItemRow2;
        var var91: tool.InventItemKind;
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
                                var22 = enumParam192;
                            case Active(enumParam193):
                                var22 = enumParam193;
                            case Talisman(enumParam194):
                                var22 = enumParam194;
                            case BagItem(enumParam195):
                                var22 = enumParam195;
                            case __D_Passive:
                                var22 = null;
                            case Consumable(enumParam196):
                                var22 = enumParam196;
                            case PreciousLoot(enumParam197):
                                var22 = enumParam197;
                            case Meta(enumParam198):
                                var22 = enumParam198;
                            case Perk(enumParam199):
                                var22 = enumParam199;
                            case Skin(enumParam200):
                                var22 = enumParam200;
                            case Head(enumParam201):
                                var22 = enumParam201;
                            case Aspect(enumParam202):
                                var22 = enumParam202;
                            case BossRushStatueUnlock(enumParam203):
                                var22 = enumParam203;
                        }
                        item._itemData = dataItem.byId.get(var22);
                    }
                    var83 = (cast item._itemData);
                    if (var83.group == 9) {
                        var22 = "BossRune1";
                        if (var83.id != "BossRune1") {
                            var22 = "BossRune2";
                            if (var83.id != "BossRune2") {
                                var22 = "BossRune3";
                                if (var83.id != "BossRune3") {
                                    var22 = "BossRune4";
                                    if (var83.id != "BossRune4") {
                                        var22 = "BossRune5";
                                        if (var83.id == "BossRune5") {
                                            if (!isTrainingOrBossRush) {
                                                var91 = item.kind;
                                                switch (var91) {
                                                    case Weapon(enumParam204):
                                                        var22 = enumParam204;
                                                    case Active(enumParam205):
                                                        var22 = enumParam205;
                                                    case Talisman(enumParam206):
                                                        var22 = enumParam206;
                                                    case BagItem(enumParam207):
                                                        var22 = enumParam207;
                                                    case __D_Passive:
                                                        var22 = null;
                                                    case Consumable(enumParam208):
                                                        var22 = enumParam208;
                                                    case PreciousLoot(enumParam209):
                                                        var22 = enumParam209;
                                                    case Meta(enumParam210):
                                                        var22 = enumParam210;
                                                    case Perk(enumParam211):
                                                        var22 = enumParam211;
                                                    case Skin(enumParam212):
                                                        var22 = enumParam212;
                                                    case Head(enumParam213):
                                                        var22 = enumParam213;
                                                    case Aspect(enumParam214):
                                                        var22 = enumParam214;
                                                    case BossRushStatueUnlock(enumParam215):
                                                        var22 = enumParam215;
                                                }
                                                Main.ME.user.deathItem = var22;
                                            }
                                            this.loots.remove(loot);
                                            break;
                                        }
                                    } else {
                                        if (!isTrainingOrBossRush) {
                                            var91 = item.kind;
                                            switch (var91) {
                                                case Weapon(enumParam216):
                                                    var22 = enumParam216;
                                                case Active(enumParam217):
                                                    var22 = enumParam217;
                                                case Talisman(enumParam218):
                                                    var22 = enumParam218;
                                                case BagItem(enumParam219):
                                                    var22 = enumParam219;
                                                case __D_Passive:
                                                    var22 = null;
                                                case Consumable(enumParam220):
                                                    var22 = enumParam220;
                                                case PreciousLoot(enumParam221):
                                                    var22 = enumParam221;
                                                case Meta(enumParam222):
                                                    var22 = enumParam222;
                                                case Perk(enumParam223):
                                                    var22 = enumParam223;
                                                case Skin(enumParam224):
                                                    var22 = enumParam224;
                                                case Head(enumParam225):
                                                    var22 = enumParam225;
                                                case Aspect(enumParam226):
                                                    var22 = enumParam226;
                                                case BossRushStatueUnlock(enumParam227):
                                                    var22 = enumParam227;
                                            }
                                            Main.ME.user.deathItem = var22;
                                        }
                                        this.loots.remove(loot);
                                        break;
                                    }
                                } else {
                                    if (!isTrainingOrBossRush) {
                                        var91 = item.kind;
                                        switch (var91) {
                                            case Weapon(enumParam228):
                                                var22 = enumParam228;
                                            case Active(enumParam229):
                                                var22 = enumParam229;
                                            case Talisman(enumParam230):
                                                var22 = enumParam230;
                                            case BagItem(enumParam231):
                                                var22 = enumParam231;
                                            case __D_Passive:
                                                var22 = null;
                                            case Consumable(enumParam232):
                                                var22 = enumParam232;
                                            case PreciousLoot(enumParam233):
                                                var22 = enumParam233;
                                            case Meta(enumParam234):
                                                var22 = enumParam234;
                                            case Perk(enumParam235):
                                                var22 = enumParam235;
                                            case Skin(enumParam236):
                                                var22 = enumParam236;
                                            case Head(enumParam237):
                                                var22 = enumParam237;
                                            case Aspect(enumParam238):
                                                var22 = enumParam238;
                                            case BossRushStatueUnlock(enumParam239):
                                                var22 = enumParam239;
                                        }
                                        Main.ME.user.deathItem = var22;
                                    }
                                    this.loots.remove(loot);
                                    break;
                                }
                            } else {
                                if (!isTrainingOrBossRush) {
                                    var91 = item.kind;
                                    switch (var91) {
                                        case Weapon(enumParam240):
                                            var22 = enumParam240;
                                        case Active(enumParam241):
                                            var22 = enumParam241;
                                        case Talisman(enumParam242):
                                            var22 = enumParam242;
                                        case BagItem(enumParam243):
                                            var22 = enumParam243;
                                        case __D_Passive:
                                            var22 = null;
                                        case Consumable(enumParam244):
                                            var22 = enumParam244;
                                        case PreciousLoot(enumParam245):
                                            var22 = enumParam245;
                                        case Meta(enumParam246):
                                            var22 = enumParam246;
                                        case Perk(enumParam247):
                                            var22 = enumParam247;
                                        case Skin(enumParam248):
                                            var22 = enumParam248;
                                        case Head(enumParam249):
                                            var22 = enumParam249;
                                        case Aspect(enumParam250):
                                            var22 = enumParam250;
                                        case BossRushStatueUnlock(enumParam251):
                                            var22 = enumParam251;
                                    }
                                    Main.ME.user.deathItem = var22;
                                }
                                this.loots.remove(loot);
                                break;
                            }
                        } else {
                            if (!isTrainingOrBossRush) {
                                var91 = item.kind;
                                switch (var91) {
                                    case Weapon(enumParam252):
                                        var22 = enumParam252;
                                    case Active(enumParam253):
                                        var22 = enumParam253;
                                    case Talisman(enumParam254):
                                        var22 = enumParam254;
                                    case BagItem(enumParam255):
                                        var22 = enumParam255;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam256):
                                        var22 = enumParam256;
                                    case PreciousLoot(enumParam257):
                                        var22 = enumParam257;
                                    case Meta(enumParam258):
                                        var22 = enumParam258;
                                    case Perk(enumParam259):
                                        var22 = enumParam259;
                                    case Skin(enumParam260):
                                        var22 = enumParam260;
                                    case Head(enumParam261):
                                        var22 = enumParam261;
                                    case Aspect(enumParam262):
                                        var22 = enumParam262;
                                    case BossRushStatueUnlock(enumParam263):
                                        var22 = enumParam263;
                                }
                                Main.ME.user.deathItem = var22;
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
            var var37: Null<Float> = 0.5;
            var var38: Null<Float> = 0.2;
            if (var38 == null) {
                var38 = 0.1;
            }
            if (var37 == null) {
                var37 = 0.35;
            }
            this._level.fx.customMask(16777215, cast(var37, Float), 0.04, cast(var38, Float), cast(var38, Float) * 1.5, null);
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
        var var11: Float = this.cx * 24 + this.dookuHandOffset;
        var leftHandBoneWorldX: Float = this.sprite.leftHandBone.worldX;
        var var14: Int = (reverseDir ? -this.dir : this.dir);
        return var11 + (leftHandBoneWorldX * var14 - this.sprite.leftHandBone.x) + this.xr * 24.0;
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
            var var72: Float = Math.ffloor(this.laserInf.charge * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1614807040);
            if (get2 == null || !(var72 < get2.frames) || !(false:Bool)) {
                if (var72 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var72;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1614807040, var72);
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
        };    atk.dynOnCharging = function(__lam0: Float): Void {
            var var6: Bool = announced;
            if (!var6) {
                var chargeF2: Float = atk.chargeF;
                var var19: Float = (chargeF2 > 0.0 ? atk.framesToSec(atk.chargeF) : 0.0);
                if (var19 <= 0.32) {
                    this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                    announced = true;
                }
            }
        };    atk.dynOnExecute = (this_) -> {
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            var var30: Float;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite2.anim.state.setAnimationByName(0, "atkSmallLaserLoop", true);
                }
            }
            this.floatingPlatforms[this.actualTl[this.targetIndex].pf].addForce(cast(this.laserInf.props.move, Float));
            var var324: en.mob.boss.DookuBeast = this;
            var324.targetIndex++;
            {    var cd3: tool.Cooldown = this.cd;
                var cd2: tool.Cooldown = this.cd;
                var var30:Float=cast(this.laserInf.props.duration,Float)*this.bossRushModifiers.laserDurationMul*(this.get_diffReduc()*1.1)*cd2.baseFps;
                var var345: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(192937984);
                if (get2 == null || !(var345 < get2.frames) || !(false:Bool)) {
                    if (var345 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var345;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(192937984, var345);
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
            var var387: Null<Float> = 0.15;
            var var73: Null<Float> = 0.3;
            if (var73 == null) {
                var73 = 0.1;
            }
            if (var387 == null) {
                var387 = 0.35;
            }
            this._level.fx.customMask(16711680, cast(var387, Float), 0.04, cast(var73, Float), cast(var73, Float) * 1.5, null);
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
            var var315: Float = this.headlaserTargetX / 24.0;
            this.head.targetAndLock(Std.int(var315), this._level.game.hero.cy);
            this.head.visible = false;
            announced1 = false;
            return;
        };    atk1.dynOnCharging = (this_) -> {
            var var6: Bool = announced1;
            if (!var6) {
                var chargeF2: Float = atk1.chargeF;
                var var19: Float;
                if (chargeF2 > 0.0) {
                    var19 = atk1.framesToSec(atk1.chargeF);
                } else {
                    var19 = 0.0;
                }
                if (var19 <= 0.32) {
                    this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                    announced1 = true;
                }
            }
            return;
        };    atk1.dynOnExecute = function(__lam0: Float): Void {
            this.onLastAnimEnd = function():Void {
                this.head.visible = true;
                var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                var queue11: spine.AnimationState.EventQueue;
                var var31: Float;
                var var40: Float;
                var var240: Int;
                var var282: Int;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite3.anim.state.setAnimationByName(0, "atkLaserHit", false);
                    }
                }
                this.onLastAnimEnd = function() {
                    var queue11: Float;
                    var var42: spine.AnimationState.TrackEntry;
                    var var240: Int;
                    var var282: Int;
                    var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite2.anim.state.setAnimationByName(0, "idle", true);
                        }
                    }
                    this.onLastAnimEnd = null;
                };
                var headCX=this.headlaserTargetX/24.0; var var320=Std.int(headCX);
                var pf: en.inter.DookuBreakableFloor = this.getPfOnXPos(var320, false);
                if (pf != null) {
                    pf.addForce(cast(this.onHeroLaserInf.props.move,Float)*this.bossRushModifiers.bigLaserPlatformMoveMul);
                    pf.laserImpactFeedback();
                }
                {        var cd2: tool.Cooldown = this.cd;
                    var var31:Float=cast(this.onHeroLaserInf.props.duration,Float)*this.cd.baseFps;
                    var ctlFrames = Math.ffloor(var31 * 1000.0) / 1000.0;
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
                var var373: Null<Float> = 0.45;
                var var378:Null<Float>=cast(this.onHeroLaserInf.props.duration,Float)/1.5;
                if (var378 == null) {
                    var378 = 0.1;
                }
                if (var373 == null) {
                    var373 = 0.35;
                }
                this._level.fx.customMask(16711680, cast(var373, Float), 0.04, cast(var378, Float), cast(var378, Float) * 1.5, null);
                atk1.playReleaseSfx(null, null);
                var audioSource=this._level.lAudio;var soundLoader=hxd.Res.get_loader();         var e: Event = audioSource.playEvent((cast soundLoader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav",hxd.res.Sound):hxd.res.Sound), 0.65, null, null);
                e.holdWhile(this.isLasering, true, 0.2, null);
                this.head.unlockHead();
                this.head.waitSprFor(cast(this.onHeroLaserInf.props.duration, Float));
                var waitFor=cast(this.onHeroLaserInf.props.duration, Float)+this.onHeroLaserInf.lockAiAfter*this.get_diffReduc();this.resetAndWait(waitFor);
                var bossRushModifiers2: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; } = this.bossRushModifiers;
                if (bossRushModifiers2.enabled) {
                    this.delayer.addS(null, function() {
                        var var5: Int = Std.int(this.headlaserTargetX / 24.0);
                        var pf: en.inter.DookuBreakableFloor = this.getPfOnXPos(var5, false);
                        if (pf != null) {
                            pf.killPf(null);
                        }
                    }, this.bossRushModifiers.bigLaserPlatformDestroyDelay);
                    var var93: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
                    if (pf != var93 && this.floatingPlatforms[1].cd.fastCheck.exists(834666496)) {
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
                var var29: Float = inf.lockAiAfter * this.get_diffReduc();
                this.resetAndWait(var29);
            } else {
                atk2.playChargeSfx(null, null);
                this.sprite.lerpGlowColorTo(16759927, 16730441);
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(1614807040, inf.charge * this.cd.baseFps, false);
                announced2 = false;
            }
        };    atk2.dynOnCharging = (this_) -> {
            var var6: Bool = announced2;
            if (!var6) {
                var chargeF2: Float = atk2.chargeF;
                var var19: Float;
                if (chargeF2 > 0.0) {
                    var19 = atk2.framesToSec(atk2.chargeF);
                } else {
                    var19 = 0.0;
                }
                if (var19 <= 0.32) {
                    this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), null);
                    announced2 = true;
                }
            }
            return;
        };    atk2.dynOnExecute = function(__lam0: Float): Void {
            var var5: Float;
            if (this.targetHLPf == null) {
                var waitFor=inf.lockAiAfter*this.get_diffReduc();
                this.resetAndWait(waitFor);
                return;
            }
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var5 = cast(inf.props.duration, Float);
            var5 *= this.get_diffReduc();
            var5 *= cd3.baseFps;
            var ctlFrames = Math.ffloor(var5 * 1000.0) / 1000.0;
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
            var var63: Null<Float> = 0.15;
            var var24: Null<Float> = 0.3;
            if (var24 == null) {
                var24 = 0.1;
            }
            if (var63 == null) {
                var63 = 0.35;
            }
            this._level.fx.customMask(16711680, cast(var63, Float), 0.04, cast(var24, Float), cast(var24, Float) * 1.5, null);
            atk2.playReleaseSfx(null, null);
            var audioSource=this._level.lAudio;var soundLoader=hxd.Res.get_loader();         var e: Event = audioSource.playEvent((cast soundLoader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_laser_loop.wav",hxd.res.Sound):hxd.res.Sound), 0.5, null, null);
            e.holdWhile(this.isLasering, true, 0.2, null);
            this.sprite.resetGlowToBaseColor();
            this.head.unlockHead();
            var var89: Float = cast(inf.props.duration, Float) * this.get_diffReduc();
            var var15: Float = inf.lockAiAfter;
            var delayWait=var89+var15*this.get_diffReduc(); this.resetAndWait(delayWait);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("screenFlight");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk3.ignoreInterrupt = true;
        atk3.addSurroundingCircle(inf1.radius);
        atk3.chargeMul = this.get_diffReduc();    atk3.dynOnChargeStart = () -> {
            var tPf: en.inter.DookuBreakableFloor = this.getPfOnXPos(this._level.game.hero.cx);
            if (tPf != null) {
                var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                var obtain3: spine.AnimationState.TrackEntry;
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
                    var var368: en.inter.DookuBreakableFloor = tPf;
                    var var373: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
                    if (var368 == var373) {
                        var var385: Int = this.floatingPlatforms[0].get_rightX() - 50;
                        this.setPosCase(var385, tPf.attractPoint.cy + 3, null, null);
                        var var398: en.inter.DookuBreakableFloor = this.floatingPlatforms[1];
                        var398.target(atk3.chargeF>0.0?atk3.framesToSec(atk3.chargeF):0.0);
                    } else {
                        var var416: Int = this.floatingPlatforms[0].get_rightX() - 50;
                        this.setPosCase(var416, tPf.attractPoint.cy - 1, null, null);
                        var var429: en.inter.DookuBreakableFloor = this.floatingPlatforms[0];
                        var429.target(atk3.chargeF>0.0?atk3.framesToSec(atk3.chargeF):0.0);
                        var var443: en.inter.DookuBreakableFloor = this.floatingPlatforms[2];
                        var443.target(atk3.chargeF>0.0?atk3.framesToSec(atk3.chargeF):0.0);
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
            var var23: Float = cast(inf1.props.duration, Float) * this.get_diffReduc();
            this.setAffectS(5, var23);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var var38: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.get_diffReduc() * cd3.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1642070016);
            if (get2 == null || !(var38 < get2.frames) || !(false:Bool)) {
                if (var38 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var38;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1642070016, var38);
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
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            var pfCenterX: Float = this.targetStpPf.get_pfCenterX();
            this.stompFxWarningTop = fx2.playDookuAnim(sbDookuFx2, "fxOutsideWarning/fxOutsideWarning", pfCenterX, this._level.viewport.y - this._level.viewport.hei / 2.0 + 96.0, 1);
            return;
        };    atk4.dynOnExecute = function(__lam0: Float): Void {
            if (this.targetStpPf == null) {
                this.resetAndWait(inf2.lockAiAfter);
                this.stompFxWarningTop = null;
            }
            var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
            var tracks8: Array<Dynamic>;
            var length11: Int;
            var animation5: spine.Animation;
            var timelinesRotation5: Array<Float>;
            var var242: spine.AnimationState.TrackEntry;
            var var246: Int;
            var var271: Int;
            var var299: Int;
            if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite5.anim.state.setAnimationByName(0, "atkLandingPlatformImpactFromtop", false);
                }
            }
            var var321: Int = Std.int(this.targetStpPf.get_pfCenterX() / 24.0);
            var floorY: Int = this.targetStpPf.get_floorY();
            this.setPosCase(var321, floorY, null, null);
            atk4.playReleaseSfx(null, null);
            this.targetStpPf.addForce(1.0);
            var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
            if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
                gameController.parent.gc.rumble(0.3, 0.2);
            }
            this.onLastAnimEnd = function() {
                var var242: Int;
                var var246: spine.AnimationState.TrackEntry;
                this.stompFxWarningTop = null;
                var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
                var objects8: Array<Dynamic>;
                var var40: Float;
                var var250: Int;
                var var258: Int;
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
                    var var350: tool.Team = this._team;
                    e = var350.opponentsIterator.reset(var350);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var var361: Bool;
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
                                        var361 = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var361 = false;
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
                                        var361 = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                                    } else {
                                        var361 = false;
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
                                    var361 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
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
                                        var361 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + a.heiPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        var361 = false;
                                    }
                                }
                            }
                        } else {
                            var361 = false;
                        }
                    } else {
                        var361 = false;
                    }
                    if (var361) {
                        tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e1);
                    }
                }
                this.cameraTrackingDisabled = false;
                this.onLastAnimEnd = function() {
                    var animation5: spine.AnimationState.TrackEntry;
                    var tracks8: spine.AnimationState.TrackEntry;
                    var var258: Int;
                    var timelinesRotation5: spine.Event;
                    var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                    var var39: Float;
                    var var42: spine.AnimationState.TrackEntry;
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
                        var var39: Float;
                        var var42: spine.AnimationState.TrackEntry;
                        var dyn4: Int;
                        var queue22: Int;
                        var var242: Int;
                        var var250: Int;
                        var var271: Int;
                        var timelinesRotation5: spine.Event;
                        var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                        if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                            {
                                sprite2.anim.state.setAnimationByName(0, "idle", true);
                            }
                        }
                        this.onLastAnimEnd = null;
                        var var299: Float = inf2.lockAiAfter * this.get_diffReduc();
                        this.resetAndWait(var299);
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
            var var282: Int;
            var var306: Int;
            if (sprite6.dooku.cd == null || !sprite6.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite6.anim.state.setAnimationByName(0, "atkLandingPlatformLoad", false);
                }
            }
            this.onLastAnimEnd = function() {
                var queue30: spine.AnimationState.TrackEntry;
                var var306: Int;
                var var51: spine.Event;
                var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
                var var21: spine.AnimationState.TrackEntry;
                var objects9: Array<Dynamic>;
                var var39: Float;
                var listeners5: Array<Dynamic>;
                var var260: Int;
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
                    var var380: tool.Team = this._team;
                    e = var380.opponentsIterator.reset(var380);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var var391: Bool;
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
                                        var391 = rpHit1Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var391 = false;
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
                                        var391 = rpHit1Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                                    } else {
                                        var391 = false;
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
                                    var391 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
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
                                        var391 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit1Var595 + a.heiPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        var391 = false;
                                    }
                                }
                            }
                        } else {
                            var391 = false;
                        }
                    } else {
                        var391 = false;
                    }
                    if (var391) {
                        tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, e1);
                    }
                }
                this.onLastAnimEnd = function() {
                    var var21: spine.AnimationState.TrackEntry;
                    var var39: Float;
                    var queue30: spine.AnimationState.TrackEntry;
                    var listeners5: Int;
                    var var51: spine.Event;
                    var var282: Int;
                    var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
                    var var89: spine.AnimationState.TrackEntry;
                    var var99: spine.AnimationState.TrackEntry;
                    var var130: Float;
                    var var212: Int;
                    var var215: Int;
                    var var219: spine.AnimationState.TrackEntry;
                    var var223: Int;
                    var var231: Int;
                    var var240: Int;
                    var var258: Int;
                    var var269: Int;
                    var var276: Int;
                    if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite4.anim.state.setAnimationByName(0, "atkLandingPlatformPostimpact", false);
                        }
                    }
                    this.onLastAnimEnd = function() {
                        var var21: spine.AnimationState.TrackEntry;
                        var var89: spine.AnimationState.TrackEntry;
                        var var99: spine.AnimationState.TrackEntry;
                        var var130: Float;
                        var var39: Float;
                        var queue30: spine.AnimationState.TrackEntry;
                        var var212: Int;
                        var var215: Int;
                        var var219: spine.AnimationState.TrackEntry;
                        var var223: Int;
                        var var231: Int;
                        var var240: Int;
                        var listeners5: Int;
                        var var258: Int;
                        var var269: Int;
                        var var276: Int;
                        var var51: spine.Event;
                        var var282: Int;
                        var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                        var dyn4: Dynamic;
                        if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                            {
                                sprite3.anim.state.setAnimationByName(0, "atkLandingPlatformEnd", false);
                            }
                        }
                        this.onLastAnimEnd = function() {
                            var var21: spine.AnimationState.TrackEntry;
                            var objects9: Float;
                            var var39: Float;
                            var queue30: spine.AnimationState.TrackEntry;
                            var dyn4: Int;
                            var queue35: spine.AnimationState.TrackEntry;
                            var objects13: Int;
                            var dyn14: Int;
                            var var260: Int;
                            var var51: spine.Event;
                            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                                {
                                    sprite2.anim.state.setAnimationByName(0, "idle", true);
                                }
                            }
                            this.onLastAnimEnd = null;
                            var var299: Float = inf3.lockAiAfter * this.get_diffReduc();
                            this.resetAndWait(var299);
                        };
                    };
                };
            };
        };    atk5.dynOnCharging = (atk) -> {
            if (this.targetStpPf != null) {
                var var8: Float = this.basePos.cx * 24;
                var newFootX: Int = Std.int(var8 + (this.targetStpPf.get_pfCenterX() - var8) * atk);
                var var37: Float = this.basePos.cy * 24;
                var newFootY: Int = Std.int(var37 + (this.targetStpPf.get_floorY() * 24 - var37) * atk);
                this.setPosPixel(newFootX, newFootY);
                var var17: Bool = announced3;
                if (!var17) {
                    var chargeF2: Float = atk5.chargeF;
                    var var52: Float;
                    if (chargeF2 > 0.0) {
                        var52 = atk5.framesToSec(atk5.chargeF);
                    } else {
                        var52 = 0.0;
                    }
                    if (var52 <= 0.32) {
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
        atk6.addSurroundingCircle(inf4.radius);    atk6.dynOnExecute = function(__lam0: Float): Void {
            var scaled:Float=(cast(inf4.props.count,Int):Float)*this.get_diffMult()*this.bossRushModifiers.wallRocksCountMul;var rockCount=Std.int(scaled);
            var spawnInterval: Float = cast(inf4.props.duration, Float) / rockCount;
            atk6.playReleaseSfx(null, null);
            for (i in 0...rockCount) {
                var launch1:(Float,Float,Float,Int,?Bool)->Void;var launch2:(Float,Float,Float,Int,?Bool)->Void;            var leftHandX: Float = this.getLeftHandX(true);
                var rseed2: Rand = this.rseed;
                var var87: Float = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var87;
                var x:Float = leftHandX + (-12 + ((Std.int(var87) & 1073741823) : Int) % 25);
                var leftHandY: Float = this.getLeftHandY();
                var rseed3: Rand = this.rseed;
                var var97: Float = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = var97;
                var y:Float = leftHandY + (-12 + ((Std.int(var97) & 1073741823) : Int) % 25);
                var rseed4: Rand = this.rseed;
                var var106: Rows.MobSkillRow;
                var106 = inf4;
                var propsSpeed: Float = cast(var106.props.speed, Float);
                var var110: Rows.MobSkillRow;
                var110 = inf4;
                var propsDistance: Float = cast(var110.props.distance, Float);
                var var115: Float = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = var115;
                var vel: Float = (propsSpeed + ((Std.int(var115) & 1073741823) : Int) % 10007 / 10007.0 * (propsDistance - propsSpeed)) * this.get_wallDir();
                var dmg: Dynamic = inf4.power;
                var delayer2: Delayer = this.delayer;
                var var44: (Void -> Void);
                launch1=this.createRock;var rockDmg=cast(dmg,Int);var44=function():Void{launch1(x,y,vel,rockDmg);};
                var rseed5: Rand = this.rseed;
                var var135: Float = (rseed5.seed * 16807.0) % 2147483647.0;
                rseed5.seed = var135;
                delayer2.addS(null, var44, spawnInterval * i * (0.8 + ((Std.int(var135) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999) * this.get_diffReduc());
                var bossRushModifiers2: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; };
                bossRushModifiers2 = this.bossRushModifiers;
                if (bossRushModifiers2.enabled && i == rockCount - 1) {
                    var delayer3: Delayer = this.delayer;
                    var var50: (Void -> Void);
                    launch2=this.createRock;var rockDmg=cast(dmg,Int);var50=function():Void{launch2(x,y,vel,rockDmg,true);};
                    var propsDuration: Null<Float> = inf4.props.duration;
                    var rseed6: Rand = this.rseed;
                    var var165: Float = (rseed6.seed * 16807.0) % 2147483647.0;
                    rseed6.seed = var165;
                    delayer3.addS(null, var50, cast(propsDuration, Float) + spawnInterval * (0.8 + ((Std.int(var165) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999) * this.get_diffReduc());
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
            var var57: Int = (this.get_wallDir() >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var57) {
                this.onDirChange(var57);
            }
            @:bypassAccessor this.dir = var57;
            this.basePos = new tool.CPoint(this.cx, this.cy);
            var arg0Sprite: en.mob.boss.DookuBeastSpr = this.sprite;
            if (arg0Sprite.dooku.cd == null || !arg0Sprite.dooku.cd.fastCheck.exists(1629487104)) {
                arg0Sprite.anim.state.setAnimationByName(0, "hangTheTowerLoad", false);
            }
        };    s.dynOnCharging = function(__lam0: Float): Void {
            if (__lam0 > 0.65) {
                var lerpR: Float = (__lam0 - 0.65) / 0.35;
                var var49: Float = this.basePos.cx * 24;
                var newFootX: Int = Std.int(var49 + (this.wallPos[this.pickedWallIdx].cx * 24 - var49) * lerpR);
                var var64: Float = this.basePos.cy * 24;
                var newFootY: Int = Std.int(var64 + (this.wallPos[this.pickedWallIdx].cy * 24 - var64) * lerpR);
                this.setPosPixel(newFootX, newFootY);
            }
            var var18: Bool;
            if (__lam0 > 0.86) {
                var var86: Float = this.cx + this.xr;
                var var97: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var109: Float = this.wallPos[this.pickedWallIdx].cx + 0.5;
                var var121: Float = this.wallPos[this.pickedWallIdx].cy + 0.5;
                var18 = Math.sqrt((var86 - var109) * (var86 - var109) + (var97 - var121) * (var97 - var121)) < 7.2;
            } else {
                var18 = false;
            }
            var maySpawn:Bool;if(var18){var c=this.cd;var time=this.cd.baseFps;var running:Bool;if(c.fastCheck.exists(1644167168)){running=true;}else{c._setF(1644167168,time,false);running=false;}maySpawn=!running;}else maySpawn=false;if(maySpawn){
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
        };    s1.dynOnCharging = function(r): Void { this._level.viewport.shakeS(0.3, 0.3, 0.4); };    s1.dynOnExecute = function(__lam0: Float): Void {
            this.head.visible = false;
            var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
            var queue18: spine.AnimationState.EventQueue;
            var queue19: spine.AnimationState.EventQueue;
            var data4: spine.AnimationStateData;
            var var41: Float;
            var var235: Int;
            if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite4.anim.state.setAnimationByName(0, "callMobs", false);
                }
            }
            this.onLastAnimEnd = function() {
                var var235: Int;
                s1.playReleaseSfx(null, null);
                var sprite3: en.mob.boss.DookuBeastSpr = this.sprite;
                var var263: Int;
                var var281: Int;
                if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                    {
                        sprite3.anim.state.setAnimationByName(0, "callMobsEnd", false);
                    }
                }
                var var317: Null<Float> = 0.35;
                var var319: Null<Float> = 0.4;
                if (var319 == null) {
                    var319 = 0.1;
                }
                if (var317 == null) {
                    var317 = 0.35;
                }
                this._level.fx.customMask(6858958, cast(var317, Float), 0.04, cast(var319, Float), cast(var319, Float) * 1.5, null);
                var rlist: RandList = new RandList(this.rseed.random, cast null);
                rlist.add("BoneThrower", 1);
                rlist.add("Merman", 1);
                var bossLevel2: Int = this.bossLevel;
                var var349: Null<Int>;
                var var356: Null<Int>;
                var var363: Null<Int>;
                if(bossLevel2>2 || this.get_hardMode()){
                    rlist.add("HauntedArmor",this.get_hardMode()?2:1);
                    rlist.add("LancerPurple",this.get_hardMode()?2:1);
                    rlist.add("Werewolf",this.get_hardMode()?2:1);
                }
                for (m in this.combatRoom.markers) {
                    if (m.kind == "CustomSpot" && m.customId == "spawnMob") {
                        var var385: Int = Std.int(cast(this.mobSpawnInf.props.count, Int) * this.bossRushModifiers.spawnMobMul);
                        for (i in 0...var385) {
                            var var386: en.mob.boss.DookuBeast = this;
                            var spawnCx: Int = var386.combatRoom.x + m.cx + i - 1;
                            var var393: en.mob.boss.DookuBeast = this;
                            var spawnCy: Int = var393.combatRoom.y + m.cy;
                            var draw2: String = rlist.draw(null);
                            this.createAlly(spawnCx, spawnCy, draw2, false);
                        }
                    }
                }
                for (aerialSpawn in this.aerialSpawnPos) {
                    var harpy: en.Mob = this.createAlly(aerialSpawn.cx, aerialSpawn.cy, "Harpy", false);
                    var var416: en.mob.boss.DookuBeast = this;
                    var fx2: Fx = var416._level.fx;
                    var var421: en.mob.boss.DookuBeast = this;
                    fx2.attackAnnounceOutOfScreen(harpy, null, null, var421._level.viewport);
                }
                this.onLastAnimEnd = function() {
                    var queue18: spine.AnimationState.TrackEntry;
                    var queue19: spine.AnimationState.TrackEntry;
                    var data4: Float;
                    var queue14: Int;
                    var var263: Int;
                    var var281: Int;
                    this.head.visible = true;
                    var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite2.anim.state.setAnimationByName(0, "idle", true);
                        }
                    }
                    this.onLastAnimEnd = null;
                    var var303: Float = this.mobSpawnInf.lockAiAfter * this.get_diffReduc();
                    this.resetAndWait(var303);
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
            var var48: spine.AnimationState.TrackEntry;
            var timelinesRotation3: Array<Float>;
            var var255: Int;
            var var301: Int;
            if (sprite3.dooku.cd == null || !sprite3.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite3.anim.state.setAnimationByName(0, "goUp", false);
                }
            }
            s2.playChargeSfx(null, null);
            this.delayer.addS("sfxWait", () -> s2.playReleaseSfx(null, null), 2.0);
            this.onLastAnimEnd = function() {
                var var48: Float;
                var timelinesRotation3: spine.AnimationState.TrackEntry;
                var var255: Int;
                var var301: Int;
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
        };    s2.dynOnCharging = (r) -> {};    s2.dynOnExecute = function(__lam0: Float): Void {
            this.resetAndWait(backgroundInf.lockAiAfter);
            this.setAffectS(5, 15.0);
        };
        this.phaseAttackInf = super.getOldSkillInfos("phaseAttack");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(this.phaseAttackInf);
        atk7.addSurroundingCircle(this.phaseAttackInf.radius);    atk7.dynOnExecute = function(_arg: Float) {
            var var66: (Void -> Void);
            var tex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
            tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
            var fogShader: Foggy = new Foggy(tex);
            fogShader.speed = 0.015;
            fogShader.contrib = 1.0;
            fogShader.mode = 2;
            fogShader.alpha = 1.0;
            var var14: Null<Float> = 0.5;
            var var15: Null<Float> = 0.5;
            var parent:Null<h2d.Object>=null;var smooth:Null<Bool>=null;    if (var15 == null) {
                var15 = 0.0;
            }
            if (var14 == null) {
                var14 = 0.0;
            }
            var alertGradient: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor",0);
            if (parent != null) {
                parent.addChild(alertGradient);
            }
            var alertGradientPivot: SpritePivot = alertGradient.pivot;
            alertGradientPivot.centerFactorX = cast(var14, Float);
            alertGradientPivot.centerFactorY = cast(var15, Float);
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
            var var96: Null<Float> = 0.5;
            var var98: Null<Float> = 0.5;
            var parent:Null<h2d.Object>=null;var smooth:Null<Bool>=null;    if (var98 == null) {
                var98 = 0.0;
            }
            if (var96 == null) {
                var96 = 0.0;
            }
            var alertGradient1: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor",0);
            if (parent != null) {
                parent.addChild(alertGradient1);
            }
            var alertGradient1Pivot: SpritePivot = alertGradient1.pivot;
            alertGradient1Pivot.centerFactorX = cast(var96, Float);
            alertGradient1Pivot.centerFactorY = cast(var98, Float);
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
            var var134: Null<Float> = 0.5;
            var var136: Null<Float> = 0.5;
            var parent:Null<h2d.Object>=null;var smooth:Null<Bool>=null;    if (var136 == null) {
                var136 = 0.0;
            }
            if (var134 == null) {
                var134 = 0.0;
            }
            var alertGradient11: HSprite = new HSprite(this._level.slib, "rampRedDookuMeteor",0);
            if (parent != null) {
                parent.addChild(alertGradient11);
            }
            var alertGradient11Pivot: SpritePivot = alertGradient11.pivot;
            alertGradient11Pivot.centerFactorX = cast(var134, Float);
            alertGradient11Pivot.centerFactorY = cast(var136, Float);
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
            var createSmoke: ((Int, Int) -> Void) = function(__lam0: Int, __lam1: Int): Void {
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
                var var61: Float = 0.8 + Math.random() * 0.30000000000000004;
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = var61;
                }
                var var75: Float = this.lvlDisp.emitterSpot.x + 4 * __lam0 * 24;
                var var81: Float = this.lvlDisp.emitterSpot.y + __lam1;
                alertSmoke.posChanged = true;
                @:bypassAccessor alertSmoke.x = var75;
                alertSmoke.posChanged = true;
                @:bypassAccessor alertSmoke.y = var81;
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
                    var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return alertSmoke.y; }, function(offsetY: Dynamic) {
                        alertSmoke.posChanged = true;
                        @:bypassAccessor alertSmoke.y = cast(offsetY, Float);
                    }, this.lvlDisp.emitterSpot.y, this.lvlDisp.emitterSpot.y - (10 + __lam1) * 24, cast 5000);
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
                var var222: Float = cast(magmaBallSpeed, Float);
                magmaBallSpeed = var222 * this.get_diffMult();
            }
            var var226: pr.Level = this._level;
            var var234: Int = Std.int(this.floatingPlatforms[1].get_pfCenterX() / 24.0);
            var var242: Int = this.floatingPlatforms[1].get_floorY() - 50;
            var propsDistance: Float = cast(this.phaseAttackInf.props.distance, Float);
            var propsHeight: Float = cast(this.phaseAttackInf.props.height, Float);
            var var253: Int = Std.int(cast(this.phaseAttackInf.power, Float) * this.get_diffMult());
            var dookuMagmaBall: en.mob.boss.dooku.DookuMagmaBall = new en.mob.boss.dooku.DookuMagmaBall(var226, var234, var242, this, cast(magmaBallSpeed, Float), propsDistance, propsHeight, var253);
            dookuMagmaBall.init();
            this.magmaBall = dookuMagmaBall;
            var spawnInterval: Float = cast(this.phaseAttackInf.props.duration, Float) / cast(this.phaseAttackInf.props.count, Int);
            for(i in 0...Std.int(cast(this.phaseAttackInf.props.count,Int)*this.get_diffMult()*this.bossRushModifiers.phaseAttackFireballMul)){
                var arg0Delayer: Delayer = this.delayer;
                var arg0Rseed4: Rand = this.rseed;
                var var274: Float = (arg0Rseed4.seed * 16807.0) % 2147483647.0;
                arg0Rseed4.seed = var274;
                arg0Delayer.addS("phaseAttackInf"+i,function(){
                    var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, Std.int(cast(this.fireBallInf.power, Float) / 3.0), null);
                    var arg0Rseed: Rand = this.rseed;
                    var var35: Float = (arg0Rseed.seed * 16807.0) % 2147483647.0;
                    arg0Rseed.seed = var35;
                    var var46: Float = Math.PI / 2.0 * (0.8 + ((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999);
                    var propsMove: Null<Float> = this.fireBallInf.props.move;
                    var arg0Rseed2: Rand = this.rseed;
                    var var52: Float = (arg0Rseed2.seed * 16807.0) % 2147483647.0;
                    arg0Rseed2.seed = var52;
                    var bu: en.bu.DookuBFireBall = new en.bu.DookuBFireBall(this, atk, var46, cast(propsMove, Float) * (0.8 + ((Std.int(var52) & 1073741823) : Int) % 10007 / 10007.0 * 0.30000000000000004) * this.get_diffMult(), 10289152);
                    bu.init();
                    var arg0Rseed3: Rand = this.rseed;
                    var var76: Float = (this.floatingPlatforms[0].get_leftX() - 2) * 24;
                    var var88: Float = (this.floatingPlatforms[2].get_rightX() + 2) * 24;
                    var var92: Float = (arg0Rseed3.seed * 16807.0) % 2147483647.0;
                    arg0Rseed3.seed = var92;
                    bu.initOrigin(var76 + ((Std.int(var92) & 1073741823) : Int) % 10007 / 10007.0 * (var88 - var76), this.skyBallYSpawnPos);
                    bu.maxDist = 2040.0;
                },spawnInterval*i*(0.8+((Std.int(var274)&1073741823):Int)%10007/10007.0*0.3999999999999999));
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
            var var65: Int = (-this.get_wallDir() >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var65) {
                this.onDirChange(var65);
            }
            @:bypassAccessor this.dir = var65;
            var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
            if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                sprite2.anim.state.setAnimationByName(0, "atkFireballLoad", false);
            }
            this.basePos = new tool.CPoint(this.cx, this.cy);
            return;
        };    atk7.dynOnCharging = function(r: Float) {
            var var5: Float = this.basePos.cx * 24;
            var newFootX: Int = Std.int(var5 + (this.wallPos[this.pickedWallIdx].cx * 24 - var5) * r);
            var var31: Float = this.basePos.cy * 24;
            var newFootY: Int = Std.int(var31 + ((this.wallPos[this.pickedWallIdx].cy + cast(this.fireBallInf.props.height, Float)) * 24.0 - var31) * r);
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
            var var314: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1637875712);
            if (get2 == null || !(var314 < get2.frames) || !(false:Bool)) {
                if (var314 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var314;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1637875712, var314);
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
                var var42: spine.AnimationState.TrackEntry;
                var queue15: Int;
                var objects5: Int;
                var var281: Int;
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
        var var31: Array<Int> = ([] : Array<Int>);
        if (propsCount2 > 0) {
            var31[propsCount2 - 1] = cast(null, Int);
        }
        this.batVolleySpawnOrder = var31;
        var num=0;    var propsCount3: Null<Int> = volleyInf.props.count;
        while(num<cast(propsCount3,Int)){var i=num++;
            this.batVolleySpawnOrder[i] = i;
        }
        atk8.addSurroundingCircle(volleyInf.radius);
        atk8.chargeMul = this.get_diffReduc();    atk8.dynOnChargeStart = () -> {
            atk8.playChargeSfx(null, null);
            var rseed2: Rand = this.rseed;
            var var66: Float = (rseed2.seed * 16807.0) % 2147483647.0;
            rseed2.seed = var66;
            var var69: Int = ((Std.int(var66) & 1073741823) : Int) % 2;
            this.batPickedDir = var69 * 2 - 1;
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
        };    atk8.dynOnExecute = function(__lam0: Float): Void {
            this.onLastAnimEnd = function():Void {
                Lib.shuffleVector((cast (this.batVolleySpawnOrder) : Array<Dynamic>), this.rseed.random);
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
                var bossRushModifiers2: { var batVolleyCountMul: Float; var batVolleyDelayMul: Float; var batVolleyHeightMul: Float; var batVolleyWaveDelay: Float; var bigLaserPlatformDestroyDelay: Float; var bigLaserPlatformMoveMul: Float; var enabled: Bool; var fireballDelayMul: Float; var firepillarCountMul: Float; var grabHeal: Bool; var highBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var laserDurationMul: Float; var laserSpeedMul: Float; var lowBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var phaseAttackFireballMul: Float; var spawnMobMul: Float; var vertBatVolleys: Array<{ var cx: Int; var cy: Int; var dirX: Int; var dirY: Int; }>; var wallRocksCountMul: Float; } = this.bossRushModifiers;
                if (!bossRushModifiers2.enabled) {
                    var batPickedDir2: Int = this.batPickedDir;
                    var cx1: Int = (batPickedDir2 == 1 ? this.aerialSpawnPos[0].cx : this.aerialSpawnPos[1].cx);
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
            var var6: Float = this.basePos.cx * 24;
            var gameHero: en.Hero = this._level.game.hero;
            var var12: Float = (gameHero.spr != null ? gameHero.spr.x : (gameHero.cx + gameHero.xr) * 24.0);
            var newFootX: Int = Std.int(var6 + (var12 - var6) * atk);
            var var46: Float = this.basePos.cy * 24;
            var gameHero2: en.Hero = this._level.game.hero;
            var var17: Float;
            if (gameHero2.spr != null) {
                var17 = gameHero2.spr.y;
            } else {
                var17 = (gameHero2.cy + gameHero2.yr) * 24.0;
            }
            var newFootY: Int = Std.int(var46 + (var17 - var46) * atk);
            this.setPosPixel(newFootX, newFootY);
            var var22: Bool = announced4;
            if (!var22) {
                var chargeF2: Float = atk9.chargeF;
                var var67: Float;
                if (chargeF2 > 0.0) {
                    var67 = atk9.framesToSec(atk9.chargeF);
                } else {
                    var67 = 0.0;
                }
                if (var67 <= 0.32) {
                    this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 48.0, null);
                    announced4 = true;
                }
            }
            if (this._level.game.hero.cd.fastCheck.exists(264241152)) {
                atk9.interrupt();
            }
            return;
        };    atk9.dynOnExecute = function(__lam0: Float): Void {
            this.targetGrabPf = this.getPfOnXPos(this._level.game.hero.cx);
            if(this._level.game.hero.cd.fastCheck.exists(264241152) || this.targetGrabPf==null){atk9.interrupt();return;}
            var sprite5: en.mob.boss.DookuBeastSpr = this.sprite;
            var tracks8: Array<Dynamic>;
            var var119: spine.AnimationState.TrackEntry;
            var get7: Array<Dynamic>;
            var var53: spine.AnimationState.TrackEntry;
            if (sprite5.dooku.cd == null || !sprite5.dooku.cd.fastCheck.exists(1629487104)) {
                {
                    sprite5.anim.state.setAnimationByName(0, "atkGrabCatch", false);
                }
            }
            atk9.playReleaseSfx(null, null);
            this._level.fx.playDookuAnim(this.sbDookuFx, "fxAtkGrab/fxAtkGrabCatch", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
            this.onLastAnimEnd = function() {
                var var119: Float;
                var get7: Float;
                var var1216: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var var1225: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var var1234: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var var1241: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var var1252: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var var1263: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var var1277: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
                var r: Float = cast(this.grabInf.props.width, Float) * 24.0;
                var h: Float = cast(this.grabInf.props.height, Float) * 24.0;
                var a: tool.Area = new tool.Area(r, h);
                a.setAbsolutePos(this.cx * 24, this.cy * 24);
                var var116: Bool;
                var aRelativeTo9: Entity;
                var var431: Float;
                if(this._level.game.hero.life>0){
                    var gameHero6: en.Hero = this._level.game.hero;
                    if(!(gameHero6.life>0) || gameHero6.destroyed){var116=false;}else{
                        if (gameHero6.useRectHitbox) {
                            if (a.isCircle) {
                                if (a.relativeTo == null) {
                                    var119 = a.x;
                                } else {
                                    var aRelativeTo: Entity = a.relativeTo;
                                    var119 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var var23: Bool;                        if (var119 >= (gameHero6.cx + gameHero6.xr) * 24.0 - gameHero6.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var144: Float;
                                    if (a.relativeTo == null) {
                                        var144 = a.x;
                                    } else {
                                        var aRelativeTo2: Entity = a.relativeTo;
                                        var144 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var23 = var144 < (gameHero6.cx + gameHero6.xr) * 24.0 + gameHero6.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var23 = false;
                                }
                                var var28: Bool;
                                if (var23) {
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
                                    var28 = get7 >= (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - gameHero6.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var28 = false;
                                }
                                if (var28) {
                                    var var224: Float;
                                    if (a.relativeTo == null) {
                                        var224 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo5: Entity = a.relativeTo;
                                            var224 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo6: Entity = a.relativeTo;
                                            var224 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                        }
                                    }
                                    var116 = var224 < (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 + gameHero6.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var116 = false;
                                }
                            } else {
                                var var281: Float;
                                if (a.relativeTo == null) {
                                    var281 = a.x;
                                } else {
                                    var aRelativeTo7: Entity = a.relativeTo;
                                    var281 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var var326: Bool;
                                if (var281 >= (gameHero6.cx + gameHero6.xr) * 24.0 - gameHero6.radius - a.widPx * 0.5) {
                                    var var304: Float;
                                    if (a.relativeTo == null) {
                                        var304 = a.x;
                                    } else {
                                        var aRelativeTo8: Entity = a.relativeTo;
                                        var304 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var326 = var304 < (gameHero6.cx + gameHero6.xr) * 24.0 + gameHero6.radius + a.widPx * 0.5;
                                } else {
                                    var326 = false;
                                }
                                var var376: Bool;
                                if (var326) {
                                    var var328: Float;
                                    if (a.relativeTo == null) {
                                        var328 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            aRelativeTo9 = a.relativeTo;
                                            var328 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo10: Entity = a.relativeTo;
                                            var328 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                        }
                                    }
                                    var376 = var328 >= (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 - gameHero6.hei * 0.5 - a.heiPx * 0.5;
                                } else {
                                    var376 = false;
                                }
                                if (var376) {
                                    var var378: Float;
                                    if (a.relativeTo == null) {
                                        var378 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo11: Entity = a.relativeTo;
                                            var378 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo12: Entity = a.relativeTo;
                                            var378 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                        }
                                    }
                                    var116 = var378 < (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 + gameHero6.hei * 0.5 + a.heiPx * 0.5;
                                } else {
                                    var116 = false;
                                }
                            }
                        } else {
                            if (a.isCircle) {
                                if (a.relativeTo == null) {
                                    var431 = a.x;
                                } else {
                                    var aRelativeTo13: Entity = a.relativeTo;
                                    var431 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var var445: Float;
                                if (a.relativeTo == null) {
                                    var445 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo14: Entity = a.relativeTo;
                                        var445 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo15: Entity = a.relativeTo;
                                        var445 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                    }
                                }
                                var var482: Float = (gameHero6.cx + gameHero6.xr) * 24.0;
                                var var491: Float = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5;
                                var116 = (var431 - var482) * (var431 - var482) + (var445 - var491) * (var445 - var491) <= (a.widPx / 24.0 * 24.0 * 0.5 + gameHero6.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + gameHero6.radius);
                            } else {
                                var var519: Float;
                                if (a.relativeTo == null) {
                                    var519 = a.x;
                                } else {
                                    var aRelativeTo16: Entity = a.relativeTo;
                                    var519 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var var571: Bool;
                                if ((gameHero6.cx + gameHero6.xr) * 24.0 >= var519 - a.widPx * 0.5 - gameHero6.radius * 0.75) {
                                    var var546: Float;
                                    if (a.relativeTo == null) {
                                        var546 = a.x;
                                    } else {
                                        var aRelativeTo17: Entity = a.relativeTo;
                                        var546 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                    }
                                    var571 = (gameHero6.cx + gameHero6.xr) * 24.0 < var546 + a.widPx * 0.5 + gameHero6.radius * 0.75;
                                } else {
                                    var571 = false;
                                }
                                var var624: Bool;
                                if (var571) {
                                    var var574: Float;
                                    if (a.relativeTo == null) {
                                        var574 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo18: Entity = a.relativeTo;
                                            var574 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo19: Entity = a.relativeTo;
                                            var574 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                        }
                                    }
                                    var624 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 >= var574 - a.heiPx * 0.5 - gameHero6.radius * 0.75;
                                } else {
                                    var624 = false;
                                }
                                if (var624) {
                                    var var627: Float;
                                    if (a.relativeTo == null) {
                                        var627 = a.y;
                                    } else {
                                        if (a.relativeTo.affects[0].length > 0) {
                                            var aRelativeTo20: Entity = a.relativeTo;
                                            var627 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                        } else {
                                            var aRelativeTo21: Entity = a.relativeTo;
                                            var627 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                        }
                                    }
                                    var116 = (gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5 < var627 + a.heiPx * 0.5 + gameHero6.radius * 0.75;
                                } else {
                                    var116 = false;
                                }
                            }
                        }
                    }
                } else {
                    var116 = false;
                }
                var animation4: spine.Animation;
                var var68: spine.Event;
                var var999: en.mob.boss.DookuBeastSpr;
                var var1008: spine.AnimationState;
                var var1012: spine.Animation;
                var var1019: Bool;
                var var1026: spine.AnimationState.TrackEntry;
                var var1029: Array<Dynamic>;
                var var1031: Int;
                var var1047: spine.AnimationState.EventQueue;
                var var1054: spine.AnimationState.EventQueue;
                var var1063: spine.AnimationState.TrackEntry;
                var var1064: spine.AnimationState.EventQueue;
                var var1065: Array<Dynamic>;
                var var1067: Dynamic;
                var var1069: Array<Dynamic>;
                var var1075: spine.AnimationState.TrackEntry;
                var var1076: spine.AnimationState.EventQueue;
                var var1077: Array<Dynamic>;
                var var1079: Dynamic;
                var var1081: Array<Dynamic>;
                var var1087: spine.AnimationState.TrackEntry;
                var var1107: Float;
                var var1108: spine.AnimationStateData;
                var var1109: spine.Animation;
                var var1116: spine.AnimationStateData.AnimationStateDataKey;
                var var1117: Float;
                var var1121: Array<Dynamic>;
                var var1122: Float;
                var var1124: Int;
                var var1130: Dynamic;
                var var1131: spine.AnimationStateData.AnimationStateDataKey;
                var var1133: Dynamic;
                var var1134: Float;
                var var1141: spine.AnimationState.TrackEntry;
                var var1144: Array<Dynamic>;
                var var1146: Int;
                var var1159: spine.AnimationState.EventQueue;
                var var1181: Array<Float>;
                var var1186: spine.AnimationState.EventQueue;
                var var1195: spine.AnimationState.EventQueue;
                var var1198: Array<Dynamic>;
                var var1200: Array<Dynamic>;
                var var1201: Int;
                var var1203: Dynamic;
                var var1204: Int;
                var var1207: Dynamic;
                var var1208: spine.AnimationState.TrackEntry;
                var var1213: Int;
                var var1222: Int;
                var var1231: Int;
                var var1239: Int;
                var var1249: Int;
                var var1260: Int;
                var var1267: Int;
                var var1270: Dynamic;
                var var1271: spine.Event;
                var var1274: Int;
                var var1282: Array<Dynamic>;
                if (var116 && this._level.game.hero.canBeHitBy(this) && this._level.game.hero.affects[3].length <= 0) {
                    this._level.game.hero.collisionMode = CollisionMode.None;
                    var sprite4: en.mob.boss.DookuBeastSpr = this.sprite;
                    if (sprite4.dooku.cd == null || !sprite4.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            sprite4.anim.state.setAnimationByName(0, "atkGrabCaught", false);
                        }
                    }
                    var cd3: tool.Cooldown = this.cd;
                    var frames=Math.ffloor(10.0*this.cd.baseFps*1000.0)/1000.0;var cdInst:tool.Cooldown.ToolCdInst=cd3.fastCheck.get(1646264320);if(cdInst==null || !(frames<cdInst.frames) || !false){if(frames<=0.0 && cdInst!=null){if(cdInst!=null){cd3.cdList.remove(cdInst);cdInst.frames=0.0;cd3.fastCheck.remove(cdInst.k);}}else if(cdInst!=null){cdInst.frames=frames;}else{var ci=new tool.Cooldown.ToolCdInst(1646264320,frames);cd3.fastCheck.set(1646264320,ci);cd3.cdList.push(ci);}}
                    var tryGetAtlas2: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
                    var var942: Null<Float> = 0.5;
                    var var75: Null<Float> = 0.5;
                    var __dcNp: Null<h2d.Object> = null;        var __dcNs: Null<Bool> = null;                    if (var75 == null) {
                        var75 = 0.0;
                    }
                    if (var942 == null) {
                        var942 = 0.0;
                    }
                    var hSprite: HSprite = new HSprite(tryGetAtlas2, "dookuFist",0);
                    if (__dcNp != null) {
                        __dcNp.addChild(hSprite);
                    }
                    var pivot2: SpritePivot = hSprite.pivot;
                    pivot2.centerFactorX = cast(var942, Float);
                    pivot2.centerFactorY = cast(var75, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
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
                        var __lam0: tool.atk.AttackData;
                        var var247: Bool;
                        var var59: spine.AnimationState.TrackEntry;
                        var var289: spine.AnimationState.TrackEntry;
                        var var431: Int;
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
                        __lam0 = tool.atk.AttackUtils.createFromMob(this, this.grabInf.power, null);
                        __lam0.addTag(7);
                        __lam0.addTag(5);
                        __lam0.addTag(9);
                        tool.atk.AttackUtils.hit(__lam0, this._level.game.hero);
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
                            var var23: spine.AnimationState.TrackEntry;
                            var tracks2: Array<Dynamic>;
                            var length2: Int;
                            var queue2: spine.AnimationState.EventQueue;
                            var queue3: spine.AnimationState.EventQueue;
                            var tracks8: spine.AnimationState.TrackEntry;
                            var queue4: spine.AnimationState.EventQueue;
                            var var106: spine.AnimationState.TrackEntry;
                            var queue5: spine.AnimationState.EventQueue;
                            var var137: Float;
                            var data2: spine.AnimationStateData;
                            var animation2: spine.Animation;
                            var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
                            var defaultMix2: Float;
                            var get2: Array<Dynamic>;
                            var var41: Float;
                            var length3: Int;
                            var var44: spine.AnimationState.TrackEntry;
                            var tracks3: Array<Dynamic>;
                            var length4: Int;
                            var queue6: spine.AnimationState.EventQueue;
                            var timelinesRotation2: Array<Float>;
                            var objects3: Array<Dynamic>;
                            var listeners2: Array<Dynamic>;
                            var var219: Int;
                            var dyn: Dynamic;
                            var var222: Int;
                            var dyn2: Dynamic;
                            var var226: spine.AnimationState.TrackEntry;
                            var var230: Int;
                            var var238: Int;
                            var var247: Int;
                            var var255: Int;
                            var var265: Int;
                            var var276: Int;
                            var var283: Int;
                            var dyn3: Dynamic;
                            var var53: spine.Event;
                            var var289: Int;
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
                    var999 = this.sprite;
                    if (var999.dooku.cd == null || !var999.dooku.cd.fastCheck.exists(1629487104)) {
                        {
                            var999.anim.state.setAnimationByName(0, "atkGrabMissed", false);
                        }
                    }
                    this.onLastAnimEnd = function() {
                        var var23: spine.AnimationState.TrackEntry;
                        var tracks2: Array<Dynamic>;
                        var length2: Int;
                        var queue2: spine.AnimationState.EventQueue;
                        var queue3: spine.AnimationState.EventQueue;
                        var tracks8: spine.AnimationState.TrackEntry;
                        var queue4: spine.AnimationState.EventQueue;
                        var var106: spine.AnimationState.TrackEntry;
                        var queue5: spine.AnimationState.EventQueue;
                        var var137: Float;
                        var data2: spine.AnimationStateData;
                        var animation2: spine.Animation;
                        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
                        var defaultMix2: Float;
                        var get2: Array<Dynamic>;
                        var var41: Float;
                        var length3: Int;
                        var var44: spine.AnimationState.TrackEntry;
                        var tracks3: Array<Dynamic>;
                        var length4: Int;
                        var queue6: spine.AnimationState.EventQueue;
                        var timelinesRotation2: Array<Float>;
                        var objects3: Array<Dynamic>;
                        var listeners2: Array<Dynamic>;
                        var var219: Int;
                        var dyn: Dynamic;
                        var var222: Int;
                        var dyn2: Dynamic;
                        var var226: spine.AnimationState.TrackEntry;
                        var var230: Int;
                        var var238: Int;
                        var var247: Int;
                        var var255: Int;
                        var var265: Int;
                        var var276: Int;
                        var var283: Int;
                        var dyn3: Dynamic;
                        var var53: spine.Event;
                        var var289: Int;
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
                var var16: String;
                var16 = smallCustomId + "Modified";
                smallCustomId = var16;
                var var44: String;
                var44 = medCustomId + "Modified";
                medCustomId = var44;
                largeCustomId = largeCustomId + "Modified";
            }
            var pfT: en.inter.DookuBreakableFloor;
            pfT = null;
            if (m.kind == "CustomSpot" && m.customId == smallCustomId) {
                var var19: pr.Level;
                var19 = this._level;
                var var52: Int;
                var52 = this.combatRoom.x + m.cx;
                var var55: Int;
                var55 = this.combatRoom.y + m.cy;
                var var21: Null<Int>;
                var21 = -18;
                var rseed2: Rand;
                rseed2 = this.rseed;
                var var59: Float;
                var59 = (rseed2.seed * 16807.0) % 2147483647.0;
                rseed2.seed = var59;
                var var27: Null<Float>;
                var27 = ((Std.int(var59) & 1073741823) : Int) % 10007 / 10007.0 * 0.6;
                if (var27 == null) {
                    var27 = cast 0;
                }
                if (var21 == null) {
                    var21 = 0;
                }
                var dookuBreakableFloor: en.inter.DookuBreakableFloor;
                dookuBreakableFloor = new en.inter.DookuBreakableFloor(var19, var52, var55, "platformTemporaryLittle", var21, var27);
                dookuBreakableFloor.init();
                pfT = dookuBreakableFloor;
            }
            if (m.kind == "CustomSpot" && m.customId == medCustomId) {
                var var75: pr.Level;
                var75 = this._level;
                var var79: Int;
                var79 = this.combatRoom.x + m.cx;
                var var83: Int;
                var83 = this.combatRoom.y + m.cy;
                var var85: Null<Int>;
                var85 = -20;
                var rseed3: Rand;
                rseed3 = this.rseed;
                var var91: Float;
                var91 = (rseed3.seed * 16807.0) % 2147483647.0;
                rseed3.seed = var91;
                var var103: Null<Float>;
                var103 = 0.6 + ((Std.int(var91) & 1073741823) : Int) % 10007 / 10007.0 * 0.7000000000000001;
                if (var103 == null) {
                    var103 = cast 0;
                }
                if (var85 == null) {
                    var85 = 0;
                }
                var dookuBreakableFloor2: en.inter.DookuBreakableFloor;
                dookuBreakableFloor2 = new en.inter.DookuBreakableFloor(var75, var79, var83, "platformTemporaryMedium", var85, var103);
                dookuBreakableFloor2.init();
                pfT = dookuBreakableFloor2;
            }
            if (m.kind == "CustomSpot" && m.customId == largeCustomId) {
                var var114: pr.Level;
                var114 = this._level;
                var var118: Int;
                var118 = this.combatRoom.x + m.cx;
                var var122: Int;
                var122 = this.combatRoom.y + m.cy;
                var var124: Null<Int>;
                var124 = -25;
                var rseed4: Rand;
                rseed4 = this.rseed;
                var var130: Float;
                var130 = (rseed4.seed * 16807.0) % 2147483647.0;
                rseed4.seed = var130;
                var var143: Null<Float>;
                var143 = 1.6 + ((Std.int(var130) & 1073741823) : Int) % 10007 / 10007.0 * 0.8999999999999999;
                if (var143 == null) {
                    var143 = cast 0;
                }
                if (var124 == null) {
                    var124 = 0;
                }
                var dookuBreakableFloor3: en.inter.DookuBreakableFloor;
                dookuBreakableFloor3 = new en.inter.DookuBreakableFloor(var114, var118, var122, "platformTemporaryBig", var124, var143);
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
            var var78: tool.Team = this._team;
            e = var78.opponentsIterator.reset(var78);
        }
        while (e.hasNext()) {
            var var16: Bool;
            var e1: Entity;
            e1 = e.next();
            if (e1 != this && e1.life > 0) {
                if (!(e1.life > 0 && !e1.destroyed)) {
                    var16 = false;
                } else {
                    if (e1.useRectHitbox) {
                        var var24: Bool;
                        if (a.isCircle) {
                            var var81: Float;
                            if (a.relativeTo == null) {
                                var81 = a.x;
                            } else {
                                var aRelativeTo: Entity;
                                aRelativeTo = a.relativeTo;
                                var81 = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (var81 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var106: Float;
                                if (a.relativeTo == null) {
                                    var106 = a.x;
                                } else {
                                    var aRelativeTo2: Entity;
                                    aRelativeTo2 = a.relativeTo;
                                    var106 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var24 = var106 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var24 = false;
                            }
                            var var29: Bool;
                            if (var24) {
                                var var134: Float;
                                if (a.relativeTo == null) {
                                    var134 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo3: Entity;
                                        aRelativeTo3 = a.relativeTo;
                                        var134 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo4: Entity;
                                        aRelativeTo4 = a.relativeTo;
                                        var134 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                    }
                                }
                                var29 = var134 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                            if (var29) {
                                var var184: Float;
                                if (a.relativeTo == null) {
                                    var184 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo5: Entity;
                                        aRelativeTo5 = a.relativeTo;
                                        var184 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo6: Entity;
                                        aRelativeTo6 = a.relativeTo;
                                        var184 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                    }
                                }
                                var16 = var184 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var16 = false;
                            }
                        } else {
                            var var239: Float;
                            if (a.relativeTo == null) {
                                var239 = a.x;
                            } else {
                                var aRelativeTo7: Entity;
                                aRelativeTo7 = a.relativeTo;
                                var239 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if (var239 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a.widPx * 0.5) {
                                var var262: Float;
                                if (a.relativeTo == null) {
                                    var262 = a.x;
                                } else {
                                    var aRelativeTo8: Entity;
                                    aRelativeTo8 = a.relativeTo;
                                    var262 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var24 = var262 < (e1.cx + e1.xr) * 24.0 + e1.radius + a.widPx * 0.5;
                            } else {
                                var24 = false;
                            }
                            var var331: Bool;
                            if (var24) {
                                var var285: Float;
                                if (a.relativeTo == null) {
                                    var285 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo9: Entity;
                                        aRelativeTo9 = a.relativeTo;
                                        var285 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo10: Entity;
                                        aRelativeTo10 = a.relativeTo;
                                        var285 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                    }
                                }
                                var331 = var285 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a.heiPx * 0.5;
                            } else {
                                var331 = false;
                            }
                            if (var331) {
                                var var333: Float;
                                if (a.relativeTo == null) {
                                    var333 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo11: Entity;
                                        aRelativeTo11 = a.relativeTo;
                                        var333 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo12: Entity;
                                        aRelativeTo12 = a.relativeTo;
                                        var333 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                    }
                                }
                                var16 = var333 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a.heiPx * 0.5;
                            } else {
                                var16 = false;
                            }
                        }
                    } else {
                        var var24: Bool;
                        if (a.isCircle) {
                            var var383: Float;
                            if (a.relativeTo == null) {
                                var383 = a.x;
                            } else {
                                var aRelativeTo13: Entity;
                                aRelativeTo13 = a.relativeTo;
                                var383 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            var var397: Float;
                            if (a.relativeTo == null) {
                                var397 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo14: Entity;
                                    aRelativeTo14 = a.relativeTo;
                                    var397 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo15: Entity;
                                    aRelativeTo15 = a.relativeTo;
                                    var397 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                                }
                            }
                            var var432: Float;
                            var432 = (e1.cx + e1.xr) * 24.0;
                            var var441: Float;
                            var441 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var16 = (var383 - var432) * (var383 - var432) + (var397 - var441) * (var397 - var441) <= (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var468: Float;
                            if (a.relativeTo == null) {
                                var468 = a.x;
                            } else {
                                var aRelativeTo16: Entity;
                                aRelativeTo16 = a.relativeTo;
                                var468 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            if ((e1.cx + e1.xr) * 24.0 >= var468 - a.widPx * 0.5 - e1.radius * 0.75) {
                                var var495: Float;
                                if (a.relativeTo == null) {
                                    var495 = a.x;
                                } else {
                                    var aRelativeTo17: Entity;
                                    aRelativeTo17 = a.relativeTo;
                                    var495 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                                }
                                var24 = (e1.cx + e1.xr) * 24.0 < var495 + a.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var24 = false;
                            }
                            var var570: Bool;
                            if (var24) {
                                var var522: Float;
                                if (a.relativeTo == null) {
                                    var522 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo18: Entity;
                                        aRelativeTo18 = a.relativeTo;
                                        var522 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo19: Entity;
                                        aRelativeTo19 = a.relativeTo;
                                        var522 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                    }
                                }
                                var570 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var522 - a.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var570 = false;
                            }
                            if (var570) {
                                var var573: Float;
                                if (a.relativeTo == null) {
                                    var573 = a.y;
                                } else {
                                    if (a.relativeTo.affects[0].length > 0) {
                                        var aRelativeTo20: Entity;
                                        aRelativeTo20 = a.relativeTo;
                                        var573 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                    } else {
                                        var aRelativeTo21: Entity;
                                        aRelativeTo21 = a.relativeTo;
                                        var573 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                    }
                                }
                                var16 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var573 + a.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var16 = false;
                            }
                        }
                    }
                }
            } else {
                var16 = false;
            }
            if (var16 && super.isOpponent(e1)) {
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
        var var646: Null<Float> = 0.35;
        var var40: Null<Float> = cast 2;
        if (var40 == null) {
            var40 = 0.1;
        }
        if (var646 == null) {
            var646 = 0.35;
        }
        this._level.fx.customMask(10092544, cast(var646, Float), 0.04, cast(var40, Float), cast(var40, Float) * 1.5, null);
        this._level.viewport.cancelShake();
        this._level.viewport.shakeS(2.0, 2.0, 2.0);
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.7, 0.5);
        }
        this._level.fx.dookuGiantMagmaBallExplosion(this.sbDookuFx, this.lvlDisp.emitterSpot.x, this.lvlDisp.emitterSpot.y);
        if (Main.ME.options.lightFlashes) {
            var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.flashBangMask.spr.alpha;
            }, function(_setV: Dynamic): Void {
                this.flashBangMask.spr.alpha = cast(_setV, Float);
            }, this.flashBangMask.spr.alpha, 0.0, 800.0);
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
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventAt((cast loaderTmp3.loadCache("sfx/enm/purpleDLC_dookuBeast_wallRocks_release.wav", hxd.res.Sound) : hxd.res.Sound), this.get_headX(), this.get_headY(), null, null, null);
        bu.initOrigin(x, y);
        var rseed2: Rand = this.rseed;
        var var55: Float = (rseed2.seed * 16807.0) % 2147483647.0;
        rseed2.seed = var55;
        bu.dy = -1.0 * (0.8 + ((Std.int(var55) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999);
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
                var var20: Int = 0;
                var floatingPlatforms2: Array<en.inter.DookuBreakableFloor> = cast this.floatingPlatforms;
                while (true) {
                    if (var20 >= floatingPlatforms2.length) {
                        break;
                    }
                    pf = floatingPlatforms2[var20];
                    var20++;
                    if (pf.cd != null && (pf.cd.fastCheck.exists(1623195648) || pf.cd.fastCheck.exists(834666496))) {
                        return 1000.0;
                    }
                }
                var oldSkill: OldSkill = super.getOldSkill("headLaser");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "headLaser";
                }
                var var17: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                return var17.framesToSec(var17.coolDownF);
            case OnHeroHeadLaser:
                var oldSkill2: OldSkill = super.getOldSkill("onHeroHeadLaser");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "onHeroHeadLaser";
                }
                var var44: tool.skill.OldMobSkill = Std.downcast(oldSkill2, tool.skill.OldMobSkill);
                return var44.framesToSec(var44.coolDownF);
            case TargetedHeadLaser:
                var oldSkill3: OldSkill = super.getOldSkill("targetHeadLaser");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "targetHeadLaser";
                }
                var var56: tool.skill.OldMobSkill = Std.downcast(oldSkill3, tool.skill.OldMobSkill);
                return var56.framesToSec(var56.coolDownF);
            case ScreenFlight:
                var oldSkill4: OldSkill = super.getOldSkill("screenFlight");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "screenFlight";
                }
                var var68: tool.skill.OldMobSkill = Std.downcast(oldSkill4, tool.skill.OldMobSkill);
                return var68.framesToSec(var68.coolDownF);
            case SpawnMobs:
                var var71: Int = 0;
                var var75: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
                while (true) {
                    if (var71 >= var75.length) {
                        break;
                    }
                    var m: en.Mob;
                    m = var75[var71];
                    var71++;
                    if (m != this) {
                        return 1000.0;
                    }
                }
                var var81: Int = 0;
                var floatingPlatforms3: Array<en.inter.DookuBreakableFloor> = cast this.floatingPlatforms;
                while (true) {
                    if (var81 >= floatingPlatforms3.length) {
                        break;
                    }
                    pf = floatingPlatforms3[var81];
                    var81++;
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
                var var110: tool.skill.OldMobSkill = Std.downcast(oldSkill6, tool.skill.OldMobSkill);
                return var110.framesToSec(var110.coolDownF);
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
                var var128: tool.skill.OldMobSkill = Std.downcast(oldSkill7, tool.skill.OldMobSkill);
                return var128.framesToSec(var128.coolDownF);
            case KindleFire:
                var oldSkill8: OldSkill = super.getOldSkill("kindleFire");
                if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "kindleFire";
                }
                var var140: tool.skill.OldMobSkill = Std.downcast(oldSkill8, tool.skill.OldMobSkill);
                return var140.framesToSec(var140.coolDownF);
            case BatVolley:
                var oldSkill9: OldSkill = super.getOldSkill("batVolley");
                if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "batVolley";
                }
                var var152: tool.skill.OldMobSkill = Std.downcast(oldSkill9, tool.skill.OldMobSkill);
                return var152.framesToSec(var152.coolDownF);
            case Grab:
                var oldSkill10: OldSkill = super.getOldSkill("grab");
                if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grab";
                }
                var var164: tool.skill.OldMobSkill = Std.downcast(oldSkill10, tool.skill.OldMobSkill);
                return var164.framesToSec(var164.coolDownF);
            default:
                return 0.0;
        }
    }

    public function createAlly(posX: Int, posY: Int, k: String, elite: Null<Bool> = false): en.Mob {
        var var7: pr.Level = this._level;
        var var11: LevelMap = (this._level == null ? null : this._level.map);
        var e: en.Mob = en.Mob.create(k, var7, posX, posY, var11.mobDmgTier);
        e.setAffectS(35, 99999.0);
        e.setAffectS(63, 3.0);
        e.setNemesisTarget(this.aTarget);
        e.disableDeathSplatter = true;
        e.disableSplatter = true;
        e.forceBodyPart = true;
        var i: Int = 0;
        var countAffect2: Int = super.countAffect(115);
        while (i < countAffect2) {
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

    public function checkAllActionInCD(deck: RandDeck): Bool {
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
            var phaseDeck: RandDeck = (this.bossLevel < 2 ? this.phase1Action : this.phase2Action);
            var var18: en.mob.boss.DookuBeastAction;
            if (this.nextAnticipatedAttack != null) {
                var18 = this.nextAnticipatedAttack;
                newAction = var18;
            } else {
                var18 = phaseDeck.pop();
                newAction = var18;
            }
            if (this.checkAllActionInCD(phaseDeck)) {
                this.resetAndWait(cast 1);
            }
            if (var18 != null) {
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
        var audioTmp4 = this._level.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_shout.wav", hxd.res.Sound) : hxd.res.Sound), this.get_headX(), this.get_headY(), null, null, null);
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
        var var6: Null<Float> = cast(pow_, Float) / 1.5;
        var spr: HSprite = (this.damageSprOverride != null ? this.damageSprOverride : this.spr);
        if (this.destroyed || spr == null) {
            return;
        }
        if (this.sprite.anim.get_colorMatrix() == null) {
            this.sprite.anim.set_colorMatrix(h3d.Matrix.I());
        }
        var powers: hl.NativeArray<Null<Float>> = new hl.NativeArray<Null<Float>>(1);
        powers[0] = var6;
        var blinkPow: Array<Null<Float>> = cast hl.types.ArrayObj.alloc(powers);
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
            return blinkPow[0];
        }, function(_setV: Dynamic): Void {
            blinkPow[0] = _setV;
        }, null, 0.0, cast(t, Float) * 1000.0);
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
        this.head.colorBlink(c, var6, t);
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
        var floatingPlatforms2: Array<en.inter.DookuBreakableFloor>;
        if (returnCloserIfNull) {
            floatingPlatforms2 = cast this.floatingPlatforms;
        } else {
            return null;
        }
        for (pf in floatingPlatforms2) {
            if (!pf.enabled && forceEnabled) {
                continue;
            }
            if (closer == null) {
                closer = pf;
            } else {
                var var40: Float;
                var40 = Math.abs(Math.abs(xPos) - Math.abs(pf.get_pfCenterX() / 24.0));
                var var47: Float;
                var47 = Math.abs(Math.abs(xPos) - Math.abs(closer.get_pfCenterX() / 24.0));
                if (var40 < var47) {
                    closer = pf;
                }
            }
        }
        return closer;
    }

    public function getClosestWallPos(): Int {
        var var7: Float = this.wallPos[0].cx * 24;
        var var8: Float = this.wallPos[0].cy * 24;
        var var35: Float = (this.cx + this.xr) * 24.0;
        var var43: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var50: Float = Math.sqrt((var35 - var7) * (var35 - var7) + (var43 - var8) * (var43 - var8));
        var var60: Float = this.wallPos[1].cx * 24;
        var var70: Float = this.wallPos[1].cy * 24;
        var var74: Float = (this.cx + this.xr) * 24.0;
        var var82: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        return (Math.sqrt((var74 - var60) * (var74 - var60) + (var82 - var70) * (var82 - var70)) >= var50 ? 0 : 1);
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
            var var55: Float = (this.cx + this.xr) * 24.0;
            var newFootX: Int = Std.int(var55 + (this.targetGrabPf.get_pfCenterX() - var55) * (this.grabS * super.get_tmod()));
            var var65: Float = (this.cy + this.yr) * 24.0;
            var newFootY: Int = Std.int(var65 + (this.targetGrabPf.get_rFootY() - var65) * (this.grabS * super.get_tmod()));
            super.setPosPixel(newFootX, newFootY);
            var x: Float = this.getLeftHandX();
            var y: Float = this.getLeftHandY();
            this._level.game.hero.cx = Std.int(x / 24.0);
            this._level.game.hero.cy = Std.int(y / 24.0) + 2;
            this._level.game.hero.xr = (x - this._level.game.hero.cx * 24) / 24.0;
            this._level.game.hero.yr = (y - this._level.game.hero.cy * 24) / 24.0;
            if (this.dookuFist != null) {
                var dookuFist2: HSprite;
                dookuFist2 = this.dookuFist;
                dookuFist2.x = x;
                dookuFist2.y = y;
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
                var var203: Float;
                var203 = 1.0 - chargingOldSkill.chargeF / (chargingOldSkill.chargeMaxF * chargingOldSkill.chargeMul);
                r = (var203 < 0.0 ? 0.0 : (var203 > 1.0 ? 1.0 : var203));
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
            var var289: Float = this.anchorPoint.x / (anchorPointBounds.xMax - anchorPointBounds.xMin) * this.anchorPoint.vwid + this.anchorPoint.view.x - this.anchorPoint.vwid * 0.5;
            var anchorPointBounds2: h2d.col.Bounds = this.anchorPoint.bounds;
            var newY: Float = this.anchorPoint.y / (anchorPointBounds2.yMax - anchorPointBounds2.yMin) * this.anchorPoint.vhei + this.anchorPoint.view.y - this.anchorPoint.vhei * 0.5;
            super.setPosPixel(var289, newY);
        }
        if (this.bossRushModifiers.enabled && this.sprite.isPlaying("atkGrabCaught")) {
            var var48: spine.AnimationState.TrackEntry = this.sprite.anim.state.getCurrent(0);
            var curAnimTime: Float = var48.animationLast;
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
                var var20: Null<Float> = (this.cd.fastCheck.exists(197132288) ? this.onHeroLaserInf.props.bump : this.laserInf.props.bump);
                pf.addForce(cast(var20, Float) * super.get_tmod());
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
                var var114: tool.Team;
                var114 = this._team;
                e = var114.opponentsIterator.reset(var114);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var123: Float;
                var123 = (e1.cx + e1.xr) * 24.0;
                var var133: Float;
                var133 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                var var140: Float;
                var140 = (fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY);
                var var149: Float;
                if ((fromX - toX) * (fromX - toX) + (fromY - toY) * (fromY - toY) == 0.0) {
                    var149 = (var123 - fromX) * (var123 - fromX) + (var133 - fromY) * (var133 - fromY);
                } else {
                    var var157: Float;
                    var157 = ((var123 - fromX) * (toX - fromX) + (var133 - fromY) * (toY - fromY)) / var140;
                    var var159: Float;
                    var159 = (var157 < 0.0 ? 0.0 : (var157 > 1.0 ? 1.0 : var157));
                    var var162: Float;
                    var162 = fromX + var159 * (toX - fromX);
                    var149 = (var123 - var162) * (var123 - var162) + (var133 - (fromY + var159 * (toY - fromY))) * (var133 - (fromY + var159 * (toY - fromY)));
                }
                var d: Float;
                d = Math.sqrt(var149);
                if (d < (this.cd.fastCheck.exists(197132288) ? 1.0 : 0.5) * 24.0) {
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !e1.cd._hasSetF(1654652928, e1.cd.baseFps, false)) {
                        var var218: Dynamic = (this.cd.fastCheck.exists(197132288) ? this.onHeroLaserInf.power : this.laserInf.power);
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, var218, null);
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
            var var123: Float = Math.abs(this.cx - this.wallPos[this.get_otherWallIdx()].cx);
            if (var123 < 2.0) {
                var sprite2: en.mob.boss.DookuBeastSpr = this.sprite;
                if (sprite2.dooku.cd == null || !sprite2.dooku.cd.fastCheck.exists(1629487104)) {
                    sprite2.anim.state.setAnimationByName(0, "atkFireballEnd", false);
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
                    var propsPower2: Dynamic = this.grabInf.props.power2;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    var dmg: Float;
                    if (propsPower2 == null) {
                        dmg = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(propsPower2);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                dmg = cast(propsPower2, Float);
                            case TBool:
                                dmg = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = propsPower2;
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
                                dmg = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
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
                    var var543: Null<Float> = 0.15;
                    var var90: Null<Float> = 0.1;
                    if (var90 == null) {
                        var90 = 0.1;
                    }
                    if (var543 == null) {
                        var543 = 0.35;
                    }
                    this._level.fx.customMask(2337619, cast(var543, Float), 0.04, cast(var90, Float), cast(var90, Float) * 1.5, null);
                    this._level.fx.healing(this, 16777215);
                    this._level.fx.healFountainSplash(this.get_headX(), this.get_headY(), 16777215);
                }
            }
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbDookuFx != null) {
            var sbDookuFx2: HSpriteBatch = this.sbDookuFx;
            if (sbDookuFx2 != null && sbDookuFx2.parent != null) {
                sbDookuFx2.parent.removeChild(sbDookuFx2);
            }
        }
        if (this.sbDookuFxAdd != null) {
            var sbDookuFxAdd2: HSpriteBatch = this.sbDookuFxAdd;
            if (sbDookuFxAdd2 != null && sbDookuFxAdd2.parent != null) {
                sbDookuFxAdd2.parent.removeChild(sbDookuFxAdd2);
            }
        }
        if (this.dookuFist != null) {
            var dookuFist2: HSprite = this.dookuFist;
            if (dookuFist2 != null && dookuFist2.parent != null) {
                dookuFist2.parent.removeChild(dookuFist2);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.DookuBeast.__eclids;
    }























}
