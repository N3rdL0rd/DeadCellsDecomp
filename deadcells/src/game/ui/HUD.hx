// This file has been completely decompiled.
package ui;

import level.LevelMap;
import level.Room;
import libs.GitVersion;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.FlowBox;
import ui.Process;
import ui.ScoringInfo;
import ui.Text;
import ui.UIBox;
import ui.hud.ComboCount;
import ui.hud.Count;
import ui.hud.HeartCounter;
import ui.hud.LifeBarColorMode;
import ui.hud.MiniMap;
import ui.hud.Skill;
import ui.hud.TierBar;
import ui.icon.Icon;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_24049;
import libs.Cooldown.__ClosureCtx_24051;
import ui.hud.LifeBar;
class HUD extends Process {
    public static var ME: HUD;

    public var bossLifebar: LifeBar;
    public var isHidden: Bool;
    public var ppool: ParticlePool;
    public var pbatchBack: HSpriteBatch;
    public var pbatchFront: HSpriteBatch;
    public var tmpPoint: h2d.col.Point;
    public var leftFlow: h2d.Flow;
    public var leftFlowT: h2d.Flow;
    public var leftFlowB: h2d.Flow;
    public var skillPotion: Skill;
    public var skillWeapons: Array<Skill>;
    public var skillPowers: Array<Skill>;
    public var skillBackpack: Skill;
    public var skills: Array<Skill>;
    public var heartCounter: HeartCounter;
    public var tierBar: TierBar;
    public var heroLifeBar: LifeBar;
    public var customWeaponsFg: h2d.Bitmap;
    public var topRightFlow: h2d.Flow;
    public var topRightFlowT: h2d.Flow;
    public var rightFlow: h2d.Flow;
    public var rightFlowR: h2d.Flow;
    public var aboveMapFlow: h2d.Flow;
    public var rightFlowL: h2d.Flow;
    public var moneyFlowL: h2d.Flow;
    public var minimapCont: h2d.Layers;
    public var curSeed: Text;
    public var bmpMod: h2d.Bitmap;
    public var bmpCG: h2d.Bitmap;
    public var bmpSM: h2d.Bitmap;
    public var gameTime: Text;
    public var bossCellBG: UIBox;
    public var bossCellCount: Count;
    public var moneyCount: Count;
    public var goldCombo: Count;
    public var debtCount: Count;
    public var killCount: Count;
    public var cellsCount: Count;
    public var comboCount: ComboCount;
    public var keyStock: h2d.Flow;
    public var perkStock: h2d.Flow;
    public var aspectStock: h2d.Flow;
    public var speedrunTimer: FlowBox;
    public var speedrunLastTime: Text;
    public var minimap: MiniMap;
    public var scoringInfo: ScoringInfo;
    public var currentBoss: en.Mob;
    public var additionnalBoss: Array<en.Mob>;
    public var game: pr.Game;
    public var alpha: Float;
    public var leftUIIsSemiHidden: Bool;
    public var rightUIIsSemiHidden: Bool;

    public function new(game: pr.Game) {
        super(Main.ME);
        this.game = game;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.ppool = new ParticlePool(assetsFx.pages[0], 512, 60);
        HUD.ME = this;
        this.tmpPoint = new h2d.col.Point();
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_HUD);
        this.alpha = this.get_maxAlpha();
        var var103: Float = (ui.Console.ME.flags.exists(ui.Console.HIDE_UI) ? 0.0 : this.alpha);
        this.root.alpha = var103;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pbatchBack = new HSpriteBatch(assetsFx2.pages[0], this.root);
        this.pbatchBack.hasRotationScale = true;
        this.pbatchBack.blendMode = h2d.BlendMode.Add;
        this.bossLifebar = new LifeBar(LifeBarColorMode.Boss, this.root);
        this.bossLifebar.set_visible(false);
        var bossLifebar2: LifeBar = this.bossLifebar;
        var curStateRecover: Float = bossLifebar2.curState.recover;
        if (curStateRecover != 0.0) {
            bossLifebar2.curState.recover = 0.0;
            bossLifebar2.updateContent();
        }
        this.leftFlow = new h2d.Flow(this.root);
        this.leftFlow.set_isVertical(true);
        this.aspectStock = new h2d.Flow(this.leftFlow);
        this.aspectStock.set_verticalAlign(h2d.FlowAlign.Middle);
        this.aspectStock.set_minWidth(this.aspectStock.set_minHeight(24));
        this.perkStock = new h2d.Flow(this.leftFlow);
        this.perkStock.set_verticalAlign(h2d.FlowAlign.Middle);
        this.perkStock.set_minWidth(this.perkStock.set_minHeight(((game.hero.inventory.hasPerk() ? 24 : 0))));
        this.initLeftFlowT();
        this.topRightFlow = new h2d.Flow(this.root);
        this.topRightFlow.set_isVertical(true);
        this.topRightFlow.set_verticalAlign(h2d.FlowAlign.Top);
        this.topRightFlow.set_horizontalAlign(h2d.FlowAlign.Right);
        {
        var topRightFlow2: h2d.Flow = this.topRightFlow;
        var key0: String;
        key0 = "hud_ccPaddingTop";
        var v02: Null<Float> = (cast Data.gui.byId.get(key0) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + key0;
        }
        topRightFlow2.set_paddingTop(Std.int(this.get_pixelScale() * cast(v02, Float)));
        var topRightFlow3: h2d.Flow = this.topRightFlow;
        var key1: String;
        key1 = "hud_ccPaddingRight";
        var v03: Null<Float> = (cast Data.gui.byId.get(key1) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + key1;
        }
        topRightFlow3.set_paddingRight(Std.int(this.get_pixelScale() * cast(v03, Float)));
        this.topRightFlowT = new h2d.Flow(this.topRightFlow);
        this.topRightFlowT.set_isVertical(false);
        this.topRightFlowT.set_verticalAlign(h2d.FlowAlign.Middle);
        this.topRightFlowT.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.comboCount = new ComboCount(this.topRightFlowT);
        this.comboCount.set_verticalAlign(h2d.FlowAlign.Middle);
        this.comboCount.set_horizontalAlign(h2d.FlowAlign.Middle);
        var comboCount2: ComboCount = this.comboCount;
        var key2: String;
        key2 = "hud_ccTextsOverlap";
        var v04: Null<Float> = (cast Data.gui.byId.get(key2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + key2;
        }
        comboCount2.set_verticalSpacing(-Std.int(this.get_pixelScale() * cast(v04, Float)));
        }
        this.comboCount.set_visible(false);
        this.rightFlow = new h2d.Flow(this.root);
        this.rightFlow.set_horizontalAlign(h2d.FlowAlign.Right);
        this.rightFlow.set_verticalAlign(h2d.FlowAlign.Bottom);
        this.rightFlowR = new h2d.Flow(this.rightFlow);
        this.rightFlowR.set_isVertical(true);
        this.rightFlowR.set_verticalAlign(h2d.FlowAlign.Bottom);
        this.minimapCont = new h2d.Layers(this.rightFlowR);
        this.aboveMapFlow = new h2d.Flow(this.rightFlowR);
        this.aboveMapFlow.set_verticalAlign(h2d.FlowAlign.Bottom);
        this.gameTime = new Text(this.aboveMapFlow, true, null);
        this.gameTime.set_textAlign(h2d.Align.Right);
        this.bossCellCount = new Count(Assets.fx.getTile("bossCellHud"), null);
        this.bossCellCount.text.set_textColor(16412813);
        var bossCellCount3: Count = this.bossCellCount;
        var var260: Float = bossCellCount3.widTile * bossCellCount3.icon.scaleX;
        var text3: Text = bossCellCount3.text;
        var var274: Int = Std.int(var260 + Std.int(text3.get_textWidth() * text3.scaleX) + Std.int(3.0 * bossCellCount3.get_pixelScale()));
        var bossCellCount2: Count = this.bossCellCount;
        var var280: Float = bossCellCount2.icon.tile.height * bossCellCount2.icon.scaleY;
        var text2: Text = bossCellCount2.text;
        var var285: Float = Std.int(text2.get_textHeight() * text2.scaleY);
        var var76: Float = (var285 < var280 ? var280 : var285);
        this.bossCellBG = UIBox.drawBoxHud(var274, Std.int(var76), 2, 2, null);
        {
        var key3: String;
        key3 = "hud_minimapOpacity";
        var v05: Null<Float> = (cast Data.gui.byId.get(key3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + key3;
        }
        this.bossCellBG.alpha = cast(v05, Float);
        }
        this.aboveMapFlow.addChild(this.bossCellBG);
        this.aboveMapFlow.getProperties(this.bossCellBG).set_isAbsolute(true);
        this.aboveMapFlow.addChild(this.bossCellCount);
        var flowBmp: h2d.Flow = new h2d.Flow(this.rightFlowR);
        flowBmp.set_isVertical(false);
        this.rightFlowR.getProperties(flowBmp).horizontalAlign = h2d.FlowAlign.Right;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("UseMod");
        this.bmpMod = new h2d.Bitmap(Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size), flowBmp);
        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("UseCustomGame");
        this.bmpCG = new h2d.Bitmap(Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size), flowBmp);
        var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("SpeedrunMode");
        this.bmpSM = new h2d.Bitmap(Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size), flowBmp);
        this.curSeed = new Text(this.rightFlowR, null, null);
        this.curSeed.set_textAlign(h2d.Align.Right);
        this.rightFlowL = new h2d.Flow(this.rightFlow);
        this.rightFlowL.set_isVertical(true);
        this.rightFlowL.set_horizontalAlign(h2d.FlowAlign.Right);
        this.rightFlowL.set_verticalAlign(h2d.FlowAlign.Bottom);
        this.moneyFlowL = new h2d.Flow(this.rightFlowL);
        this.moneyFlowL.set_isVertical(false);
        this.moneyFlowL.set_horizontalAlign(h2d.FlowAlign.Right);
        this.moneyFlowL.set_verticalAlign(h2d.FlowAlign.Middle);
        this.moneyFlowL.set_horizontalSpacing(20);
        this.moneyCount = new Count(Assets.fx.getTile("iconGold"), this.moneyFlowL);
        var moneyCount2: Count = this.moneyCount;
        var get5: Int = cast(Text.COLORS.get("GO"), Int);
        moneyCount2.text.set_textColor(get5);
        this.goldCombo = new Count(Assets.fx.getTile("goldSpeedTime"), this.moneyFlowL);
        var goldCombo2: Count = this.goldCombo;
        goldCombo2.posChanged = true;
        goldCombo2.scaleX *= 0.75;
        goldCombo2.posChanged = true;
        goldCombo2.scaleY *= 0.75;
        var goldCombo3: Count = this.goldCombo;
        var get6: Int = cast(Text.COLORS.get("LE"), Int);
        goldCombo3.text.set_textColor(get6);
        this.debtCount = new Count(Assets.fx.getTile("deficit"), this.rightFlowL);
        var debtCount2: Count = this.debtCount;
        var get7: Int = cast(Text.COLORS.get("LO"), Int);
        debtCount2.text.set_textColor(get7);
        this.cellsCount = new Count(Assets.fx.getTile("iconCell"), this.rightFlowL);
        var cellsCount2: Count = this.cellsCount;
        var get8: Int = cast(Text.COLORS.get("CE"), Int);
        cellsCount2.text.set_textColor(get8);
        this.killCount = new Count(Assets.fx.getTile("iconPerfect0"), this.rightFlowL);
        this.keyStock = new h2d.Flow(this.rightFlowL);
        this.keyStock.set_horizontalSpacing(1);
        this.keyStock.set_verticalAlign(h2d.FlowAlign.Middle);
        this.keyStock.set_minWidth(this.keyStock.set_minHeight(24));
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pbatchFront = new HSpriteBatch(assetsFx3.pages[0], this.root);
        this.pbatchFront.hasRotationScale = true;
        this.pbatchFront.blendMode = h2d.BlendMode.Add;
        this.goldCombo.set_visible(false);
        this.debtCount.set_visible(false);
        if (game.isScoring()) {
            this.scoringInfo = new ScoringInfo(this);
            this.cellsCount.set_visible(this.moneyCount.set_visible(this.killCount.set_visible(false)));
        }
        if (game.isTraining()) {
            this.cellsCount.set_visible(this.moneyCount.set_visible(this.killCount.set_visible(false)));
        }
        this.onResize();
    }

    public function get_hudSize(): Float {
        return Main.ME.options.hudSize;
    }

    public function get_maxAlpha(): Float {
        return Main.ME.options.hudAlpha;
    }

    public function initHero(): Void {
        this.initLeftFlowT();
        this.initItems(this.game.hero);
        this.onResize();
    }

    public function initLeftFlowT(): Void {
        if (this.leftFlowT != null) {
            var leftFlowT2: h2d.Flow = this.leftFlowT;
            if (leftFlowT2 != null && leftFlowT2.parent != null) {
                leftFlowT2.parent.removeChild(leftFlowT2);
            }
        }
        if (this.leftFlowB != null) {
            var leftFlowB2: h2d.Flow = this.leftFlowB;
            if (leftFlowB2 != null && leftFlowB2.parent != null) {
                leftFlowB2.parent.removeChild(leftFlowB2);
            }
        }
        this.leftFlowT = new h2d.Flow(this.leftFlow);
        this.leftFlowT.set_verticalAlign(h2d.FlowAlign.Bottom);
        this.skillPotion = new Skill(7, this.leftFlowT);
        this.skillPotion.get_pixelScale = this.get_pixelScale;
        this.skillWeapons = ([] : Array<Skill>);
        if (this.game.hero != null && this.game.hero.weaponsManager.weaponInputs != null) {
            for (input in this.game.hero.weaponsManager.weaponInputs) {
                var skillWeapon: Skill;
                skillWeapon = new Skill(input, this.leftFlowT, true, true);
                skillWeapon.get_pixelScale = this.get_pixelScale;
                this.skillWeapons.push(skillWeapon);
            }
        }
        if (Main.ME.options.backpackNextToWeapon) {
            this.skillBackpack = new Skill(null, this.leftFlowT, true, true);
        }
        this.skillPowers = ([] : Array<Skill>);
        if (this.game.hero != null && this.game.hero.activeSkillsManager.activeSkills != null) {
            var activeSkills: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill> = cast this.game.hero.activeSkillsManager.activeSkills.copy();
            activeSkills.reverse();
            for (skill in activeSkills) {
                var skillPower: Skill;
                skillPower = new Skill(skill.key, this.leftFlowT, true, true);
                skillPower.get_pixelScale = this.get_pixelScale;
                this.skillPowers.push(skillPower);
            }
        }
        this.skillPowers.reverse();
        if (Main.ME.options.backpackNextToWeapon == false) {
            this.skillBackpack = new Skill(null, this.leftFlowT, true, true);
        }
        this.skillBackpack.get_pixelScale = this.get_pixelScale;
        var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack");
        backpackTile.dx = -Std.int(0.5 * backpackTile.width);
        backpackTile.dy = -Std.int(0.5 * backpackTile.height);
        this.skillBackpack.setCustomIcon(backpackTile);
        this.skillBackpack.alpha = Main.ME.options.backpackAlpha;
        this.leftFlowB = new h2d.Flow(this.leftFlow);
        this.leftFlowB.set_verticalAlign(h2d.FlowAlign.Middle);
        this.tierBar = new TierBar(this.leftFlowB, 18, 14, true);
        this.tierBar.get_pixelScale = this.get_pixelScale;
        if (this.game.hero != null) {
            this.tierBar.brutalityTier.setValue(this.game.hero.brutalityTier, false);
            this.tierBar.tacticTier.setValue(this.game.hero.tacticTier, false);
            this.tierBar.survivalTier.setValue(this.game.hero.survivalTier, false);
        }
        this.heartCounter = new HeartCounter(this.leftFlowB);
        this.heartCounter.get_pixelScale = this.get_pixelScale;
        this.heroLifeBar = new LifeBar(LifeBarColorMode.Normal, this.leftFlowB);
        this.heroLifeBar.get_pixelScale = this.get_pixelScale;
        this.heroLifeBar.enableText();
        this.leftFlowT.reflow();
        this.skills = this.skillWeapons.concat(cast this.skillPowers);
        this.skills.push(this.skillBackpack);
        this.updateSkillBgs();
    }

    public function initSpeedrunPanel(): Void {
        if (this.speedrunTimer != null) {
            this.speedrunTimer.removeChildren();
            this.speedrunTimer.set_backgroundTile(null);
            var speedrunTimer2: FlowBox = this.speedrunTimer;
            if (speedrunTimer2 != null && speedrunTimer2.parent != null) {
                speedrunTimer2.parent.removeChild(speedrunTimer2);
            }
            this.speedrunTimer = null;
        }
        if (Main.ME.options.speedrunPanel) {
            this.speedrunTimer = FlowBox.createBoxInfo(this.root, 2, 2, 0, 0.85);
            this.speedrunTimer.set_isVertical(true);
        }
        if (!Main.ME.options.speedrunPanel || this.speedrunTimer == null) {
            return;
        }
        var i: Int = 0;
        if (this.game.data != null && this.game.user.userStats.speedrunData != null) {
            for (time in this.game.data.gameTimePerLevel) {
                var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel = Data.level;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataLevel.byId;
                var lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                lvl = byId2.get(time.id);
                if (lvl.group == 0) {
                    var gameUser: User;
                    gameUser = this.game.user;
                    var userStats2: UserStats;
                    userStats2 = gameUser.userStats;
                    var anchoredDeltaT: Null<Float>;
                    anchoredDeltaT = userStats2.speedrunData.getAnchoredLevelDelta(time.id);
                    var gameUser2: User;
                    gameUser2 = this.game.user;
                    var userStats3: UserStats;
                    userStats3 = gameUser2.userStats;
                    var levelTDelta: Null<Float>;
                    levelTDelta = userStats3.speedrunData.getLevelDelta(time.id);
                    var parentFlow: h2d.Flow;
                    parentFlow = new h2d.Flow(this.speedrunTimer);
                    parentFlow.set_isVertical(false);
                    parentFlow.set_horizontalAlign(h2d.FlowAlign.Left);
                    parentFlow.set_verticalAlign(h2d.FlowAlign.Middle);
                    var var109: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                    var ctlKey4736 = "shp_levelParentFlowWidth";
                    var dataGui: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataGui = Data.gui;
                    var byId3: haxe.ds.StringMap<Dynamic>;
                    byId3 = dataGui.byId;
                    var get2: Dynamic;
                    get2 = byId3.get(ctlKey4736);
                    var v02: Null<Float>;
                    v02 = (cast get2 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v02 == null) {
                        throw "Castle - GUI : there is no float value for " + ctlKey4736;
                    }
                    var maxWidth: Null<Int>;
                    maxWidth = parentFlow.set_maxWidth(Std.int(var109 * cast(v02, Float)));
                    parentFlow.set_minWidth(maxWidth);
                    {
                        var ctlKey5606 = "shp_levelParentFlowVPad";
                        var dataGui2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataGui2 = Data.gui;
                        var byId4: haxe.ds.StringMap<Dynamic>;
                        byId4 = dataGui2.byId;
                        var get3: Dynamic;
                        get3 = byId4.get(ctlKey5606);
                        var v03: Null<Float>;
                        v03 = (cast get3 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v03 == null) {
                            throw "Castle - GUI : there is no float value for " + ctlKey5606;
                        }
                        {
                            var var131 = Std.int(this.get_pixelScale() * cast(v03, Float));
                            parentFlow.set_paddingTop(var131);
                            parentFlow.set_paddingBottom(var131);
                        }
                    }
                    var textF1: h2d.Flow;
                    textF1 = new h2d.Flow(parentFlow);
                    textF1.set_isVertical(false);
                    textF1.set_horizontalAlign(h2d.FlowAlign.Left);
                    textF1.set_verticalAlign(h2d.FlowAlign.Middle);
                    var var141: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                    {
                        var ctlKey7074 = "shp_levelNameWidth";
                        var dataGui3: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataGui3 = Data.gui;
                        var byId5: haxe.ds.StringMap<Dynamic>;
                        byId5 = dataGui3.byId;
                        var get4: Dynamic;
                        get4 = byId5.get(ctlKey7074);
                        var v05: Null<Float>;
                        v05 = (cast get4 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v05 == null) {
                            throw "Castle - GUI : there is no float value for " + ctlKey7074;
                        }
                        var maxWidth2: Null<Int>;
                        maxWidth2 = textF1.set_maxWidth(Std.int(var141 * cast(v05, Float)));
                        textF1.set_minWidth(maxWidth2);
                        var ctlKey7962 = "shp_levelNameTextSize";
                        var dataGui4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataGui4 = Data.gui;
                        var byId6: haxe.ds.StringMap<Dynamic>;
                        byId6 = dataGui4.byId;
                        var get5: Dynamic;
                        get5 = byId6.get(ctlKey7962);
                        var v04: Null<Float>;
                        v04 = (cast get5 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v04 == null) {
                            throw "Castle - GUI : there is no float value for " + ctlKey7962;
                        }
                        var t: Text;
                        t = new Text(textF1, null, null, cast(v04, Float), null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
                        t.set_text(Lang.t.get(lvl.name, null) + "\t\t");
                        var var175: Int = (i % 2 == 0 ? Cdb.getGUIColor("shp_levelColorEven") : Cdb.getGUIColor("shp_levelColorOdd"));
                        t.set_textColor(var175);
                    }
                    {
                        var textDelta: h2d.Flow;
                        textDelta = new h2d.Flow(parentFlow);
                        textDelta.set_isVertical(false);
                        textDelta.set_horizontalAlign(h2d.FlowAlign.Left);
                        textDelta.set_verticalAlign(h2d.FlowAlign.Middle);
                        var var186: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                        var ctlKey9506 = "shp_levelDeltaTWidth";
                        var dataGui5: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataGui5 = Data.gui;
                        var byId7: haxe.ds.StringMap<Dynamic>;
                        byId7 = dataGui5.byId;
                        var get6: Dynamic;
                        get6 = byId7.get(ctlKey9506);
                        var v06: Null<Float>;
                        v06 = (cast get6 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v06 == null) {
                            throw "Castle - GUI : there is no float value for " + ctlKey9506;
                        }
                        var var60: Float;
                        var maxWidth3: Null<Int>;
                        maxWidth3 = textDelta.set_maxWidth(Std.int(var186 * cast(v06, Float)));
                        textDelta.set_minWidth(maxWidth3);
                        var ctlKey10438 = "shp_levelDeltaTTextSize";
                        var dataGui6: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataGui6 = Data.gui;
                        var byId8: haxe.ds.StringMap<Dynamic>;
                        byId8 = dataGui6.byId;
                        var get7: Dynamic;
                        get7 = byId8.get(ctlKey10438);
                        var v07: Null<Float>;
                        v07 = (cast get7 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                        if (v07 == null) {
                            throw "Castle - GUI : there is no float value for " + ctlKey10438;
                        }
                        var tTimeDelta: Text;
                        tTimeDelta = new Text(textDelta, null, null, cast(v07, Float), null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });

                        if (anchoredDeltaT != null && anchoredDeltaT != (cast 0)) {
                            var var220: String;
                            var220 = (cast(anchoredDeltaT, Float) >= 0.0 ? "+ " : "- ");


                            var sprTime2: String;
                            sprTime2 = Lang.sprTime(Math.abs(cast(anchoredDeltaT, Float)), true, false);
                            tTimeDelta.set_text(var220 + sprTime2);

                            if (cast(anchoredDeltaT, Float) < 0.0) {
                                tTimeDelta.set_textColor(Cdb.getGUIColor("shp_goodTimeTextColor"));
                            } else {
                                tTimeDelta.set_textColor(Cdb.getGUIColor("shp_badTimeTextColor"));
                            }
                        } else {
                            tTimeDelta.set_text("---");
                        }
                    }
                    var textF2: h2d.Flow;
                    textF2 = new h2d.Flow(parentFlow);
                    textF2.set_isVertical(false);
                    textF2.set_horizontalAlign(h2d.FlowAlign.Right);
                    textF2.set_verticalAlign(h2d.FlowAlign.Middle);
                    var var241: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                    var ctlKey12681 = "shp_levelTimeWidth";
                    var dataGui7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataGui7 = Data.gui;
                    var byId9: haxe.ds.StringMap<Dynamic>;
                    byId9 = dataGui7.byId;
                    var get8: Dynamic;
                    get8 = byId9.get(ctlKey12681);
                    var v08: Null<Float>;
                    v08 = (cast get8 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v08 == null) {
                        throw "Castle - GUI : there is no float value for " + ctlKey12681;
                    }
                    var maxWidth4: Null<Int>;
                    maxWidth4 = textF2.set_maxWidth(Std.int(var241 * cast(v08, Float)));
                    textF2.set_minWidth(maxWidth4);
                    var ctlKey13569 = "shp_levelTimeTextSize";
                    var dataGui8: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataGui8 = Data.gui;
                    var byId10: haxe.ds.StringMap<Dynamic>;
                    byId10 = dataGui8.byId;
                    var get9: Dynamic;
                    get9 = byId10.get(ctlKey13569);
                    var v09: Null<Float>;
                    v09 = (cast get9 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v09 == null) {
                        throw "Castle - GUI : there is no float value for " + ctlKey13569;
                    }
                    var tTime: Text;
                    tTime = new Text(textF2, null, null, cast(v09, Float), null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
                    tTime.set_text(Lang.sprTime(time.t, true, false));
                    if (cast(levelTDelta, Float) < 0.0) {
                        tTime.set_textColor(Cdb.getGUIColor("shp_bestTimeTextColor"));
                    } else {
                        if (cast(anchoredDeltaT, Float) < 0.0) {
                            tTime.set_textColor(Cdb.getGUIColor("shp_goodTimeTextColor"));
                        } else {
                            tTime.set_textColor(Cdb.getGUIColor("shp_badTimeTextColor"));
                        }
                    }
                    this.speedrunTimer.reflow();
                    parentFlow.reflow();
                    textF1.reflow();
                    textF2.reflow();
                    i++;
                }
            }
            var timeFlowP: h2d.Flow = new h2d.Flow(this.speedrunTimer);
            timeFlowP.set_isVertical(false);
            timeFlowP.set_verticalAlign(h2d.FlowAlign.Middle);
            timeFlowP.set_horizontalAlign(h2d.FlowAlign.Right);
            if (i > 0) {
                var var303: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                timeFlowP.set_minWidth(timeFlowP.set_maxWidth(Std.int(var303 * 0.17)));
                timeFlowP.set_paddingTop(Std.int(this.get_pixelScale() * 2.0));
            } else {
                var var322: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                timeFlowP.set_minWidth(Std.int(var322 * 0.09));
            }
            this.speedrunLastTime = new Text(timeFlowP, true, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
            this.speedrunLastTime.set_textAlign(h2d.Align.Right);
            this.speedrunLastTime.set_textColor(Cdb.getGUIColor("shp_timeTextColor"));
        }
    }

    public function backpackAlphaUpdate(alpha: Float): Void {
        if (this.skillBackpack != null) {
            this.skillBackpack.alpha = alpha;
        }
    }

    public function hudAlphaUpdate(alpha: Float): Void {
        this.leftFlow.alpha = alpha;
        this.rightFlow.alpha = alpha;
        this.topRightFlow.alpha = alpha;
    }

    public function hudSizeUpdate(size: Float): Void {
        this.onResize();
    }

    public function createPart(t: h2d.Tile, x: Null<Float>, y: Null<Float>, back: Null<Bool> = false): HParticle {
        return this.ppool.alloc(cast(back, Bool) ? this.pbatchBack : this.pbatchFront, new tool.FxTileCache.FxTile(null, t), cast(x, Float), cast(y, Float), (null : { var __alloc: Int; }), null);
    }

    public function hide(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        this.isHidden = true;
        if (cast(instant, Bool)) {
            this.alpha = 0.0;
        } else {
            
            
            var _tween: Tween = this.tw.create_(function(): Dynamic { return cast this.alpha; }, function(_setV: Dynamic) { this.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, 250.0);
        }
    }

    public function hideRight(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        var getter2: (Void -> Dynamic) = () -> cast this.rightFlow.alpha;
        
        var _tween: Tween = this.tw.create_(getter2, function(_setV: Dynamic) { this.rightFlow.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
        
        
        _tween = this.tw.create_(function(): Dynamic { return cast this.topRightFlow.alpha; }, function(_setV: Dynamic) { this.topRightFlow.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
    }

    public function showCanBeEquippedHighlightFor(item: tool.InventItem): Void {
        var var9: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam91):
                    var9 = enumParam91;
                case Active(enumParam92):
                    var9 = enumParam92;
                case Talisman(enumParam93):
                    var9 = enumParam93;
                case BagItem(enumParam94):
                    var9 = enumParam94;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam95):
                    var9 = enumParam95;
                case PreciousLoot(enumParam96):
                    var9 = enumParam96;
                case Meta(enumParam97):
                    var9 = enumParam97;
                case Perk(enumParam98):
                    var9 = enumParam98;
                case Skin(enumParam99):
                    var9 = enumParam99;
                case Head(enumParam100):
                    var9 = enumParam100;
                case Aspect(enumParam101):
                    var9 = enumParam101;
                case BossRushStatueUnlock(enumParam102):
                    var9 = enumParam102;
            }
            item._itemData = dataItem.byId.get(var9);
        }
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
        if (var35.group != 4 && var35.group != 5 && var35.group != 6) {
            if (item._itemData == null) {
                dataItem2 = Data.item;
                itemKind2 = item.kind;
                switch (itemKind2) {
                    case Weapon(enumParam103):
                        var9 = enumParam103;
                    case Active(enumParam104):
                        var9 = enumParam104;
                    case Talisman(enumParam105):
                        var9 = enumParam105;
                    case BagItem(enumParam106):
                        var9 = enumParam106;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam107):
                        var9 = enumParam107;
                    case PreciousLoot(enumParam108):
                        var9 = enumParam108;
                    case Meta(enumParam109):
                        var9 = enumParam109;
                    case Perk(enumParam110):
                        var9 = enumParam110;
                    case Skin(enumParam111):
                        var9 = enumParam111;
                    case Head(enumParam112):
                        var9 = enumParam112;
                    case Aspect(enumParam113):
                        var9 = enumParam113;
                    case BossRushStatueUnlock(enumParam114):
                        var9 = enumParam114;
                }
                item._itemData = dataItem2.byId.get(var9);
            }
            var var64: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
            if (var64.group == 0 || var64.group == 1 || var64.group == 2 || var64.group == 3) {
                for (skill in this.skillPowers) {
                    skill.showCanBeEquippedHighlight();
                }
            }
        } else {
            for (skill in this.skillWeapons) {
                skill.showCanBeEquippedHighlight();
            }
        }
        if (this.game != null && this.game.hero != null && this.game.hero.inventory != null && this.game.hero.inventory.hasBackpackSlot() && this.game.hero.inventory.canPutInBackpack(item)) {
            this.skillBackpack.showCanBeEquippedHighlight();
        }
    }

    public function hideCanBeEquippedHighlight(): Void {
        for (skill in this.skills) {
            skill.hideCanBeEquippedHighlight();
        }
        this.skillBackpack.hideCanBeEquippedHighlight();
    }

    public function showBuffFor(hero: en.Hero, tier: String): Void {
        var inv: tool.Inventory = hero.inventory;
        for (i in 0...this.skillWeapons.length) {
            if (inv.getEquippedWeaponOn(i) != null && inv.getEquippedWeaponOn(i).isAffectedByTier(hero, tier)) {
                this.skillWeapons[i].showBuff(cast [Assets.gameElements.getTile("buffLow")]);
            }
        }
        for (i in 0...this.skillPowers.length) {
            if (inv.getActiveOn(i) != null && inv.getActiveOn(i).isAffectedByTier(hero, tier)) {
                this.skillPowers[i].showBuff(cast [Assets.gameElements.getTile("buffLow")]);
            }
        }
        if (inv.getBackpackWeapon() != null && inv.getBackpackWeapon().isAffectedByTier(hero, tier)) {
            this.skillBackpack.showBuff(cast [Assets.gameElements.getTile("buffLow")]);
        }
        if (Const.hasLifeUpgradeAtTier(tier, hero.getTierValueFromTierId(tier))) {
            this.heroLifeBar.showBuff(cast [Assets.gameElements.getTile("buffLow")]);
        }
    }

    public function hideBuffs(): Void {
        for (skill in this.skills) {
            skill.hideBuff();
        }
        this.heroLifeBar.hideBuff();
    }

    public function hideRightAndPerks(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        if (cast(instant, Bool)) {
            this.rightFlow.alpha = 0.0;
            this.topRightFlow.alpha = 0.0;
            this.perkStock.alpha = 0.0;
        } else {
            
            
            var _tween: Tween = this.tw.create_(function(): Dynamic { return cast this.rightFlow.alpha; }, function(_setV: Dynamic) { this.rightFlow.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, 250.0);
            
            
            _tween = this.tw.create_(function(): Dynamic { return cast this.topRightFlow.alpha; }, function(_setV: Dynamic) { this.topRightFlow.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, 250.0);
            
            
            _tween = this.tw.create_(function(): Dynamic { return cast this.perkStock.alpha; }, function(_setV: Dynamic) { this.perkStock.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, 250.0);
            
            
            _tween = this.tw.create_(function(): Dynamic { return cast this.aspectStock.alpha; }, function(_setV: Dynamic) { this.aspectStock.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, 250.0);
        }
    }

    public function hideScore(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        if (cast(instant, Bool)) {
            this.scoringInfo.root.alpha = 0.0;
        } else {
            var getter8: (Void -> Dynamic) = () -> cast this.scoringInfo.root.alpha;
            var setter8: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.scoringInfo.root.alpha = cast(_setV, Float); };
            var _tween: Tween = this.tw.create_(getter8, setter8,  null, 0.0, TType.TEaseOut, 250.0);
        }
    }

    public function show(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        this.isHidden = false;
        if (cast(instant, Bool)) {
            this.alpha = this.get_maxAlpha();
        } else {
            var getter9: (Void -> Dynamic) = () -> cast this.alpha;
            var setter9: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.alpha = cast(_setV, Float); };
            var _tween: Tween = this.tw.create_(getter9, setter9,  null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
        }
    }

    public function showRight(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        var getter10: (Void -> Dynamic) = () -> cast this.rightFlow.alpha;
        var setter10: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.rightFlow.alpha = cast(_setV, Float); };
        var _tween: Tween = this.tw.create_(getter10, setter10,  null, this.get_maxAlpha(), TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
        var getter11: (Void -> Dynamic) = () -> cast this.topRightFlow.alpha;
        
        _tween = this.tw.create_(getter11, function(_setV: Dynamic) { this.topRightFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha(), TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
    }

    public function showRightAndPerks(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        if (cast(instant, Bool)) {
            this.rightFlow.alpha = this.get_maxAlpha();
            this.topRightFlow.alpha = this.get_maxAlpha();
            this.perkStock.alpha = this.get_maxAlpha();
        } else {
            var getter12: (Void -> Dynamic) = () -> cast this.perkStock.alpha;
            var setter12: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.perkStock.alpha = cast(_setV, Float); };
            var _tween: Tween = this.tw.create_(getter12, setter12,  null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
            
            
            _tween = this.tw.create_(function(): Dynamic { return cast this.rightFlow.alpha; }, function(_setV: Dynamic) { this.rightFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
            
            
            _tween = this.tw.create_(function(): Dynamic { return cast this.topRightFlow.alpha; }, function(_setV: Dynamic) { this.topRightFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
            
            
            _tween = this.tw.create_(function(): Dynamic { return cast this.aspectStock.alpha; }, function(_setV: Dynamic) { this.aspectStock.alpha = cast(_setV, Float); }, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
        }
    }

    public function hasBossBar(): Bool {
        return this.currentBoss != null;
    }

    public function showBossBar(): Void {
        this.bossLifebar.set_visible(true);
        if (!this.game.hero.inventory.hasItem("P_U28_PerkGoldShield")) {
            this.rightFlowL.set_visible(false);
        }
        this.minimapCont.set_visible(false);
    }

    public function initBossBar(e: en.Mob, _additionnalBoss: Array<en.Mob>): Void {
        this.currentBoss = e;
        var life: Int = (this.currentBoss != null ? e.life : 0);
        this.additionnalBoss = _additionnalBoss;
        if (this.additionnalBoss != null) {
            for (e2 in this.additionnalBoss) {
                if (e2 != null) {
                    life += e2.life;
                }
            }
        }
        this.bossLifebar.init((life : Float), null);
        this.onResize();
        this.game.voteWinMan.onResize();
    }

    public function hideBossBar(force: Bool = false): Void {
        if (!force) {
            var var19: Bool;
            if (this.currentBoss != null) {
                var currentBoss2: en.Mob;
                currentBoss2 = this.currentBoss;
                var19 = currentBoss2.life > 0 && !currentBoss2.destroyed;
            } else {
                var19 = false;
            }
            if (var19) {
                return;
            }
            if (this.additionnalBoss != null) {
                for (e in this.additionnalBoss) {
                    if (e != null && e.life > 0 && !e.destroyed) {
                        return;
                    }
                }
            }
        }
        this.currentBoss = null;
        this.additionnalBoss = null;
        this.bossLifebar.set_visible(false);
        this.onResize();
        this.rightFlowL.set_visible(this.minimapCont.set_visible(true));
        this.game.voteWinMan.onResize();
    }

    public function setSkillFade(i: tool.InventItem, fade: Bool): Void {
        var skill: Skill = null;
        for (skill_it in this.skillWeapons) {
            skill = skill_it;
            if (skill.ii == i) {
                skill.setFade(fade);
            }
        }
        for (skill in this.skillPowers) {
            if (skill.ii == i) {
                skill.setFade(fade);
            }
        }
    }

    public function setWeaponFade(id: Int, fade: Bool): Void {
        if (id < 0 || id >= this.skillWeapons.length) {
            return;
        }
        this.skillWeapons[id].setFade(fade);
    }

    public function setPowerFade(id: Int, fade: Bool): Void {
        if (id < 0 || id >= this.skillPowers.length) {
            return;
        }
        this.skillPowers[id].setFade(fade);
    }

    public function updateAmmo(i: tool.InventItem): Void {
        var skill: Skill = null;
        for (skill_it in this.skillWeapons) {
            skill = skill_it;
            if (skill.ii == i) {
                skill.updateAmmo();
            }
        }
        if (this.skillBackpack != null && this.skillBackpack.ii != null && this.skillBackpack.ii == i) {
            this.skillBackpack.updateAmmo();
        }
        for (skill in this.skillPowers) {
            if (skill.ii == i) {
                skill.updateAmmo();
            }
        }
    }

    public function updateIcon(i: tool.InventItem, t: h2d.Tile): Void {
        var skill: Skill = null;
        for (skill_it in this.skillWeapons) {
            skill = skill_it;
            if (skill.ii == i) {
                skill.setIcon(t);
            }
        }
        for (skill in this.skillPowers) {
            if (skill.ii == i) {
                skill.setIcon(t);
            }
        }
    }

    public function highlightItem(i: tool.InventItem): Void {
        var skill: Skill = null;
        for (skill_it in this.skillWeapons) {
            skill = skill_it;
            if (skill.ii == i) {
                skill.highlight();
            }
        }
        for (skill in this.skillPowers) {
            if (skill.ii == i) {
                skill.highlight();
            }
        }
    }

    public function setCustomWeaponsFg(tile: h2d.Tile): Void {
        if (this.customWeaponsFg != null) {
            var customWeaponsFg2: h2d.Bitmap = this.customWeaponsFg;
            if (customWeaponsFg2 != null && customWeaponsFg2.parent != null) {
                customWeaponsFg2.parent.removeChild(customWeaponsFg2);
            }
        }
        if (tile == null) {
            this.customWeaponsFg = null;
            return;
        }
        this.customWeaponsFg = new h2d.Bitmap(tile, this.root);
        this.onResize();
    }

    public function setGoldComboVisibility(value: Bool = true): Void {
        this.goldCombo.set_visible(value);
    }

    public function setDebtCountVisibility(value: Bool = true): Void {
        this.debtCount.set_visible(value);
    }

    public function updateLifeSize(overrideMaxLife: Null<Float>): Void {
        var b: Int = this.leftFlowT.get_outerWidth();
        var tierBar2: TierBar = this.tierBar;
        var startX: Int = Std.int(Math.round(tierBar2.widAsk * tierBar2.get_pixelScale()) * 3 + Std.int(2.0 * tierBar2.get_pixelScale()) * 2) + this.leftFlowB.getProperties(this.heroLifeBar).offsetX;
        var widDiv: Float = 1.0;
        if (Main.ME.options.hudSize > 1.0) {
            widDiv = 1.0 + (Main.ME.options.hudSize - 1.0) * 2.0;
        }
        var minWid: Int = Math.round(Std.int(this.get_pixelScale() * 217.0) - startX);
        var maxWid: Int = Math.round(Std.int(this.get_pixelScale() * 350.0) / widDiv);
        var maxLife = overrideMaxLife == null ? Const.scaleHeroLifeToTier(100.0, this.game.hero.inventory, this.tierBar.brutalityTier.value, this.tierBar.tacticTier.value, this.tierBar.survivalTier.value) / 100.0 : overrideMaxLife;
        var lq: Float = Math.log(cast(maxLife, Float)) / Math.log(10.0 + cast(maxLife, Float));
        this.heroLifeBar.setSize(Math.round(((maxWid : Float) - (minWid : Float)) * lq + (minWid : Float)), Std.int(this.get_pixelScale() * 14.0));
    }

    public function updateSkillBgs(): Void {
        for (i in this.game.hero.inventory.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var k: String;
            switch (iKind) {
                case Weapon(enumParam42):
                    k = enumParam42;
                    if (i.posID >= 0 && i.posID < this.skillWeapons.length) {
                        this.skillWeapons[i.posID].useItem(i);
                    } else {
                        if (i.posID != this.skillWeapons.length) {
                            continue;
                        }
                        this.skillBackpack.useItem(i);
                    }
                case Active(enumParam43):
                    k = enumParam43;
                    if (i.posID < 0 || i.posID >= this.skillPowers.length) {
                        continue;
                    }
                    this.skillPowers[i.posID].useItem(i);
                default:
            }
        }
    }

    public function updateRichPresence(): Void {
#if deadcells_windows
        var tiers: String = 'B: ${this.game.hero.brutalityTier} T: ${this.game.hero.tacticTier} S: ${this.game.hero.survivalTier}';
        WindowsNative.discordUpdateState((@:privateAccess tiers.toUtf8()), true);
#end
    }

    public function setHealings(cur: Int, max: Int): Void {
        var k: String = switch (max) {
            case 0: null;
            case 1: "flaskA";
            case 2: "flaskB";
            case 3: "flaskC";
            default: "flaskD";
        }
        if (this.game.hero.inventory.hasItem("SpecialFlask")) {
            this.skillPotion.setIcon(Assets.getItem("SpecialFlask"));
        } else {
            var skillPotion2: Skill = this.skillPotion;
            var var13: h2d.Tile;
            if (k == null) {
                var13 = null;
            } else {
                var assetsUi: SpriteLib = Assets.ui;
                var assetsUi2: SpriteLib = Assets.ui;
                var zero: Int = 0;
                if (k == null || zero < 0 || !assetsUi2.groups.exists(k) || (assetsUi2.groups.get(k) : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + k;
                }
                var var39: LibGroup = (k == null ? assetsUi2.currentGroup : assetsUi2.groups.get(k));
                var var44: Int = var39.frames.length - 1;
                var13 = assetsUi.getTile(k, cur < var44 ? cur : var44);
            }
            skillPotion2.setIcon(var13);
        }
    }

    public function setSurvivalTier(v: Int, animated: Bool = true): Void {
        this.tierBar.survivalTier.setValue(v, animated);
        this.updateLifeSize(null);
        this.updateSkillBgs();
        this.updateRichPresence();
    }

    public function setBrutalityTier(v: Int, animated: Bool = true): Void {
        this.tierBar.brutalityTier.setValue(v, animated);
        this.updateLifeSize(null);
        this.updateSkillBgs();
        this.updateRichPresence();
    }

    public function setTacticTier(v: Int, animated: Bool = true): Void {
        this.tierBar.tacticTier.setValue(v, animated);
        this.updateLifeSize(null);
        this.updateSkillBgs();
        this.updateRichPresence();
    }

    public function refreshItems(): Void {
        for (s in this.skills) {
            s.useItem(s.ii);
        }
    }

    public function initItems(hero: en.Hero): Void {
        var var53: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var kind6: tool.InventItemKind;
        var createItemIcon2: Icon;
        var kind2: tool.InventItemKind;
        var var288: Bool;
        var var289: Float;
        var var60: Null<Int>;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var kind8: tool.InventItemKind;
        var s: Skill = null;
        for (s_it in this.skills) {
            s = s_it;
            s.cancelCooldown();
        }
        for (s in this.skills) {
            s.useItem(null);
        }
        for (i in hero.inventory.items) {
            var iKind: tool.InventItemKind;
            iKind = i.kind;
            var k: String;
            switch (iKind) {
                case Weapon(enumParam358):
                    k = enumParam358;
                    if (i.posID >= 0 && i.posID < this.skillWeapons.length) {
                        this.skillWeapons[i.posID].useItem(i);
                    } else {
                        if (i.posID != this.skillWeapons.length) {
                            continue;
                        }
                        this.skillBackpack.useItem(i);
                    }
                case Active(enumParam359):
                    k = enumParam359;
                    if (i.posID < 0 || i.posID >= this.skillPowers.length) {
                        continue;
                    }
                    this.skillPowers[i.posID].useItem(i);
                case Talisman(_):
                case BagItem(_):
                case __D_Passive:
                case Consumable(_):
                case PreciousLoot(_):
                case Meta(_):
                case Perk(_):
                case Skin(_):
                case Head(_):
                case Aspect(_):
                case BossRushStatueUnlock(_):
            }
        }
        var healBB: tool.mainSkills.blackboards.HealBlackBoard = (cast hero.mainSkillsManager.getBlackBoard(tool.mainSkills.blackboards.HealBlackBoard) : tool.mainSkills.blackboards.HealBlackBoard);
        this.setHealings(healBB.healings, healBB.get_maxHealings());
        this.moneyCount.setValue(this.game.data.money, false);
        var heroGoldCombo: Int = hero.goldCombo;
        if (heroGoldCombo > 0) {
            this.setGoldComboVisibility(true);
        } else {
            this.setGoldComboVisibility(false);
        }
        this.goldCombo.setValue(heroGoldCombo, false);
        this.debtCount.setValue(this.game.data.debt, false);
        var mapId: String = this.game.curLevel.map.id;
        var var33: String;
        if (mapId == "Bank" && this.game.data.debt > 0) {
            this.setDebtCountVisibility();
        }
        this.cellsCount.setValue(hero.cells, false);
        var var139: Int = this.game.data.killCount;
        if (this.game.data.maxKillCount >= Std.int(Std.int(cast 60))) {
            this.killCount.setIcon(Assets.fx.getTile("iconPerfect60"));
            this.killCount.onResize();
        } else {
            if (this.game.data.maxKillCount >= Std.int(Std.int(cast 60) * 0.5)) {
                this.killCount.setIcon(Assets.fx.getTile("iconPerfect30"));
                this.killCount.onResize();
            }
        }
        if (var139 < 0) {
            var139 = 0;
        }
        this.killCount.setValue(var139, false);
        this.setSurvivalTier(hero.survivalTier, false);
        this.setTacticTier(hero.tacticTier, false);
        this.setBrutalityTier(hero.brutalityTier, false);
        this.keyStock.removeChildren();
        for (var183 in this.game.hero.inventory.items) {
            var var54: Bool;
            if (!var183.hasTag("Key")) {
                var kind3: tool.InventItemKind;
                kind3 = var183.kind;
                switch (kind3) {
                    case Weapon(enumParam360):
                        var33 = enumParam360;
                    case Active(enumParam361):
                        var33 = enumParam361;
                    case Talisman(enumParam362):
                        var33 = enumParam362;
                    case BagItem(enumParam363):
                        var33 = enumParam363;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(enumParam364):
                        var33 = enumParam364;
                    case PreciousLoot(enumParam365):
                        var33 = enumParam365;
                    case Meta(enumParam366):
                        var33 = enumParam366;
                    case Perk(enumParam367):
                        var33 = enumParam367;
                    case Skin(enumParam368):
                        var33 = enumParam368;
                    case Head(enumParam369):
                        var33 = enumParam369;
                    case Aspect(enumParam370):
                        var33 = enumParam370;
                    case BossRushStatueUnlock(enumParam371):
                        var33 = enumParam371;
                }
                var54 = var33 == "QuarterUp";
            } else {
                var54 = true;
            }
            if (var54) {
                var kind4: tool.InventItemKind;
                kind4 = var183.kind;
                switch (kind4) {
                    case Weapon(var204):
                        var53 = var204;
                        var33 = var204;
                    case Active(var205):
                        var53 = var205;
                        var33 = var205;
                    case Talisman(var206):
                        var53 = var206;
                        var33 = var206;
                    case BagItem(var207):
                        var53 = var207;
                        var33 = var207;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(var209):
                        var53 = var209;
                        var33 = var209;
                    case PreciousLoot(var210):
                        var53 = var210;
                        var33 = var210;
                    case Meta(var211):
                        var53 = var211;
                        var33 = var211;
                    case Perk(var212):
                        var53 = var212;
                        var33 = var212;
                    case Skin(var213):
                        var53 = var213;
                        var33 = var213;
                    case Head(var214):
                        var53 = var214;
                        var33 = var214;
                    case Aspect(var215):
                        var53 = var215;
                        var33 = var215;
                    case BossRushStatueUnlock(var216):
                        var53 = var216;
                        var33 = var216;
                }
                Icon.createItemIcon(var33, this.keyStock);
            }
        }
        this.perkStock.removeChildren();
        for (var226 in this.game.hero.inventory.items) {
            if (var226._itemData == null) {
                dataItem = Data.item;
                kind5 = var226.kind;
                switch (kind5) {
                    case Weapon(var231):
                        var53 = var231;
                        var33 = var231;
                    case Active(var232):
                        var53 = var232;
                        var33 = var232;
                    case Talisman(var233):
                        var53 = var233;
                        var33 = var233;
                    case BagItem(var234):
                        var53 = var234;
                        var33 = var234;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(var236):
                        var53 = var236;
                        var33 = var236;
                    case PreciousLoot(var237):
                        var53 = var237;
                        var33 = var237;
                    case Meta(var238):
                        var53 = var238;
                        var33 = var238;
                    case Perk(var239):
                        var53 = var239;
                        var33 = var239;
                    case Skin(var240):
                        var53 = var240;
                        var33 = var240;
                    case Head(var241):
                        var53 = var241;
                        var33 = var241;
                    case Aspect(var242):
                        var53 = var242;
                        var33 = var242;
                    case BossRushStatueUnlock(var243):
                        var53 = var243;
                        var33 = var243;
                }
                var226._itemData = dataItem.byId.get(var33);
            }
            if (var226._itemData.group == 12) {
                kind6 = var226.kind;
                switch (kind6) {
                    case Weapon(var251):
                        var53 = var251;
                        var33 = var251;
                    case Active(var252):
                        var53 = var252;
                        var33 = var252;
                    case Talisman(var253):
                        var53 = var253;
                        var33 = var253;
                    case BagItem(var254):
                        var53 = var254;
                        var33 = var254;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(var256):
                        var53 = var256;
                        var33 = var256;
                    case PreciousLoot(var257):
                        var53 = var257;
                        var33 = var257;
                    case Meta(var258):
                        var53 = var258;
                        var33 = var258;
                    case Perk(var259):
                        var53 = var259;
                        var33 = var259;
                    case Skin(var260):
                        var53 = var260;
                        var33 = var260;
                    case Head(var261):
                        var53 = var261;
                        var33 = var261;
                    case Aspect(var262):
                        var53 = var262;
                        var33 = var262;
                    case BossRushStatueUnlock(var263):
                        var53 = var263;
                        var33 = var263;
                }
                createItemIcon2 = Icon.createItemIcon(var33, this.perkStock);
                if (this.game != null && this.game.hero != null && !this.game.hero.destroyed) {
                    kind2 = var226.kind;
                    switch (kind2) {
                        case Weapon(enumParam372):
                            var53 = enumParam372;
                        case Active(enumParam373):
                            var53 = enumParam373;
                        case Talisman(enumParam374):
                            var53 = enumParam374;
                        case BagItem(enumParam375):
                            var53 = enumParam375;
                        case __D_Passive:
                            var53 = null;
                        case Consumable(enumParam376):
                            var53 = enumParam376;
                        case PreciousLoot(enumParam377):
                            var53 = enumParam377;
                        case Meta(enumParam378):
                            var53 = enumParam378;
                        case Perk(enumParam379):
                            var53 = enumParam379;
                        case Skin(enumParam380):
                            var53 = enumParam380;
                        case Head(enumParam381):
                            var53 = enumParam381;
                        case Aspect(enumParam382):
                            var53 = enumParam382;
                        case BossRushStatueUnlock(enumParam383):
                            var53 = enumParam383;
                    }
                    var288 = this.game.hero.hasPerkCooldownFor(null, var53);
                } else {
                    var288 = false;
                }
                createItemIcon2.alpha = var288 ? 0.25 : this.get_maxAlpha();
            }
        }
        this.perkStock.set_minWidth(this.perkStock.set_minHeight(this.game.hero.inventory.hasPerk() ? 24 : 0));
        this.updateLifeSize(null);
        this.onResize();
        this.aspectStock.removeChildren();
        for (var307 in this.game.hero.inventory.items) {
            if (var307._itemData == null) {
                dataItem2 = Data.item;
                kind7 = var307.kind;
                switch (kind7) {
                    case Weapon(enumParam384):
                        var33 = enumParam384;
                    case Active(enumParam385):
                        var33 = enumParam385;
                    case Talisman(enumParam386):
                        var33 = enumParam386;
                    case BagItem(enumParam387):
                        var33 = enumParam387;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(enumParam388):
                        var33 = enumParam388;
                    case PreciousLoot(enumParam389):
                        var33 = enumParam389;
                    case Meta(enumParam390):
                        var33 = enumParam390;
                    case Perk(enumParam391):
                        var33 = enumParam391;
                    case Skin(enumParam392):
                        var33 = enumParam392;
                    case Head(enumParam393):
                        var33 = enumParam393;
                    case Aspect(enumParam394):
                        var33 = enumParam394;
                    case BossRushStatueUnlock(enumParam395):
                        var33 = enumParam395;
                }
                var307._itemData = dataItem2.byId.get(var33);
            }
            if (var307._itemData.group == 15) {
                kind8 = var307.kind;
                switch (kind8) {
                    case Weapon(enumParam396):
                        var33 = enumParam396;
                    case Active(enumParam397):
                        var33 = enumParam397;
                    case Talisman(enumParam398):
                        var33 = enumParam398;
                    case BagItem(enumParam399):
                        var33 = enumParam399;
                    case __D_Passive:
                        var33 = null;
                    case Consumable(enumParam400):
                        var33 = enumParam400;
                    case PreciousLoot(enumParam401):
                        var33 = enumParam401;
                    case Meta(enumParam402):
                        var33 = enumParam402;
                    case Perk(enumParam403):
                        var33 = enumParam403;
                    case Skin(enumParam404):
                        var33 = enumParam404;
                    case Head(enumParam405):
                        var33 = enumParam405;
                    case Aspect(enumParam406):
                        var33 = enumParam406;
                    case BossRushStatueUnlock(enumParam407):
                        var33 = enumParam407;
                }
                Icon.createItemIcon(var33, this.aspectStock);
            }
        }
        this.updateLifeSize(null);
        this.game.hero.refreshInfectionHud();
        this.setBossCells();
        this.onResize();
    }

    public function setBossCells(): Void {
        this.bossCellCount.setValue(this.game.user.br_numActivated());
        this.bossCellBG.set_visible(this.bossCellCount.set_visible(this.game.user.br_hasAnyActivated()));
    }

    public function updateInfection(v: Float, max: Float, tierCount: Int): Void {
        this.heroLifeBar.setInfection(v, max, tierCount, !this.game.isScoring() && this.game.user.br_hasInfection());
    }

    public function initMap(level_: pr.Level, fow: haxe.io.Bytes): MiniMap {
        if (this.minimap != null) {
            this.minimap.destroyed = true;
        }
        this.minimap = new MiniMap(Main.ME, level_, fow);
        this.minimap.get_pixelScale = this.get_pixelScale;
        this.minimapCont.addChildAt(this.minimap.root, 0);
        this.onResize();
        return this.minimap;
    }

    public function fullscreenMap(v: Bool, restoreHUD: Bool = true): Bool {
        if (v) {
            if (!this.minimap.isFullscreen) {
                this.minimap.fullscreen();
                Main.ME.root.addChildAt(this.minimap.root, Const.ROOT_DP_MENU);
                this.game.modalPause();
                this.hide(null);
                return true;
            }
        } else {
            if (this.minimap.isFullscreen) {
                this.minimap.restore();
                this.minimapCont.addChildAt(this.minimap.root, 0);
                this.game.resume();
                if (restoreHUD) {
                    this.show(null);
                }
                this.onResize();
                return true;
            }
        }
        return false;
    }

    public function onBlueprintPick(k: String, fromX: Float, fromY: Float): Void {
    }

    public function onItemPick(item: tool.InventItem, fromX: Float, fromY: Float): Void {
        var k: String;
        var itemKind: tool.InventItemKind = item.kind;
        var var9: String;
        switch (itemKind) {
            case Weapon(enumParam321):
                var9 = enumParam321;
            case Active(enumParam322):
                var9 = enumParam322;
            case Talisman(enumParam323):
                var9 = enumParam323;
            case BagItem(enumParam324):
                var9 = enumParam324;
            case __D_Passive:
                var9 = null;
            case Consumable(enumParam325):
                var9 = enumParam325;
            case PreciousLoot(enumParam326):
                var9 = enumParam326;
            case Meta(enumParam327):
                var9 = enumParam327;
            case Perk(enumParam328):
                var9 = enumParam328;
            case Skin(enumParam329):
                var9 = enumParam329;
            case Head(enumParam330):
                var9 = enumParam330;
            case Aspect(enumParam331):
                var9 = enumParam331;
            case BossRushStatueUnlock(enumParam332):
                var9 = enumParam332;
        }
        var icon: Icon = Icon.createItemIcon(var9, null);
        var tile: h2d.Tile = icon.tile;
        var target: h2d.Object<Dynamic> = null;
        var itemKind2: tool.InventItemKind = item.kind;
        switch (itemKind2) {
            case Weapon(enumParam333):
                k = enumParam333;
                if (item.posID >= 0 && item.posID < this.skillWeapons.length) {
                    target = this.skillWeapons[item.posID];
                } else {
                    if (item.posID == this.skillWeapons.length) {
                        target = this.skillBackpack;
                    } else {
                        throw "unexpected posId";
                    }
                }
            case Active(enumParam334):
                k = enumParam334;
                if (item.posID >= 0 && item.posID < this.skillWeapons.length) {
                    target = this.skillPowers[item.posID];
                } else {
                    throw "unexpected posId";
                }
            case Talisman(_):
                target = null;
            case BagItem(enumParam335):
                k = enumParam335;
                switch (enumParam335) {
                    case "BrutalityUp":
                        target = this.tierBar.brutalityTier;
                    case "QuarterUp":
                        target = this.keyStock;
                    case "SpecialFlask":
                        target = this.skillPotion;
                    case "SurvivalUp":
                        target = this.tierBar.survivalTier;
                    case "TacticUp":
                        target = this.tierBar.tacticTier;
                    default:
                        if (item.hasTag("Key")) {
                            target = this.keyStock;
                        } else {
                            throw "Should never happen for " + Std.string(item);
                        }
                }
            case __D_Passive:
                throw "Should never happen for " + Std.string(item);
            case Consumable(_):
                throw "Should never happen for " + Std.string(item);
            case PreciousLoot(enumParam336):
                k = enumParam336;
                target = this.moneyCount.icon;
            case Meta(_):
                throw "Should never happen for " + Std.string(item);
            case Perk(_):
                target = this.perkStock;
            case Skin(_):
                throw "Should never happen for " + Std.string(item);
            case Head(_):
                throw "Should never happen for " + Std.string(item);
            case Aspect(_):
                target = this.aspectStock;
            case BossRushStatueUnlock(_):
                throw "Should never happen for " + Std.string(item);
        }
        if (target == null) {
            this.heroLifeBar.freeze();
            if (item.hasAffix("BrutalityUp")) {
                this.setBrutalityTier(this.game.hero.brutalityTier);
            }
            if (item.hasAffix("SurvivalUp")) {
                this.setSurvivalTier(this.game.hero.survivalTier);
            }
            if (item.hasAffix("TacticUp")) {
                this.setTacticTier(this.game.hero.tacticTier);
            }
            this.heroLifeBar.unfreeze(null);
            return;
        }
        var targetSkill: Skill = Std.downcast(target, Skill);
        var targetFlow: h2d.Flow = Std.downcast(target, h2d.Flow);
        var targetBounds: h2d.col.Bounds;
        var size: Int;
        var ptTo: h2d.col.Point;
        if (targetSkill != null) {
            targetBounds = target.getBounds(null, null);
            var var201: Int = Skill.ICON_SIZE;
            var var41: Float = targetSkill.get_pixelScale();
            var41 *= var201;
            size = Std.int(var41);
            ptTo = Main.ME.localToGlobal(target, (targetBounds.xMax - targetBounds.xMin) * 0.5, (targetBounds.yMax - targetBounds.yMin) * 0.5);
        } else {
            if (target == this.keyStock) {
                size = Std.int(tile.height * targetFlow.scaleY);
                ptTo = Main.ME.localToGlobal(target, cast(targetFlow.minWidth, Int) * (targetFlow.getObjectsCount() == 0 ? 0.5 : -0.5), cast(targetFlow.minHeight, Int) * 0.5);
            } else {
                if (target == this.perkStock) {
                    size = Std.int(tile.height * targetFlow.scaleY);
                    ptTo = Main.ME.localToGlobal(target, cast(targetFlow.minWidth, Int) * (this.game.hero.inventory.getAllPerks().length - 1 + 0.5), cast(targetFlow.minHeight, Int) * 0.5);
                } else {
                    if (target == this.aspectStock) {
                        size = Std.int(tile.height * targetFlow.scaleY);
                        ptTo = Main.ME.localToGlobal(target, cast(targetFlow.minWidth, Int) * 0.5, cast(targetFlow.minHeight, Int) * 0.5);
                    } else {
                        if (targetFlow != null) {
                            size = Std.int(tile.height * targetFlow.scaleY);
                            ptTo = Main.ME.localToGlobal(target, cast(targetFlow.minWidth, Int) * (targetFlow.getObjectsCount() + 0.5), cast(targetFlow.minHeight, Int) * 0.5);
                        } else {
                            targetBounds = target.getBounds(null, null);
                            size = Math.round(targetBounds.yMax - targetBounds.yMin);
                            ptTo = Main.ME.localToGlobal(target, (targetBounds.xMax - targetBounds.xMin) * 0.5, (targetBounds.yMax - targetBounds.yMin) * 0.5);
                        }
                    }
                }
            }
        }
        icon.scaleToSize(size, size);
        icon.setCenterRatio(0.5, 0.5);
        this.root.addChildAt(icon, 10);
        icon.blendMode = h2d.BlendMode.Add;
        icon.posChanged = true;
        icon.x = fromX;
        icon.posChanged = true;
        icon.y = fromY;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return icon.x; }, function(value:Dynamic):Void { icon.posChanged = true; icon.x = cast(value, Float); }, null, ptTo.x, TType.TEaseOut, 500.0);
        var t: Tween = _tween;
        var tw3: Tweenie = this.tw;
        var _tween1: Tween = tw3.create_(function(): Dynamic { return icon.y; }, function(value:Dynamic):Void { icon.posChanged = true; icon.y = cast(value, Float); }, null, ptTo.y, TType.TEaseIn, 500.0);
        var tw4: Tweenie = this.tw;
        _tween1 = tw4.create_(function(): Dynamic { return icon.scaleX; }, function(value:Dynamic):Void { icon.posChanged = true; icon.scaleX = cast(value, Float); }, (2:Float), 1.0, TType.TEaseIn, 500.0);
        var tw5: Tweenie = this.tw;
        _tween1 = tw5.create_(function(): Dynamic { return icon.scaleY; }, function(value:Dynamic):Void { icon.posChanged = true; icon.scaleY = cast(value, Float); }, (2:Float), 1.0, TType.TEaseIn, 500.0);
        var tw6: Tweenie = this.tw;
        _tween1 = tw6.create_(function(): Dynamic { return icon.alpha; }, function(value:Dynamic):Void { icon.alpha = cast(value, Float); }, (0:Float), 1.0, TType.TEaseIn, 200.0);
        _tween1.delayMs(50.0);
        this.heroLifeBar.freeze();
        _tween.onUpdate = function():Void {
            var var9: String;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var get3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            var var14: Bool;
            var var84: tool.InventItem;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item.kind;
                switch (kind2) {
                    case Weapon(enumParam90):
                        var9 = enumParam90;
                    case Active(enumParam91):
                        var9 = enumParam91;
                    case Talisman(enumParam92):
                        var9 = enumParam92;
                    case BagItem(enumParam93):
                        var9 = enumParam93;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam94):
                        var9 = enumParam94;
                    case PreciousLoot(enumParam95):
                        var9 = enumParam95;
                    case Meta(enumParam96):
                        var9 = enumParam96;
                    case Perk(enumParam97):
                        var9 = enumParam97;
                    case Skin(enumParam98):
                        var9 = enumParam98;
                    case Head(enumParam99):
                        var9 = enumParam99;
                    case Aspect(enumParam100):
                        var9 = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        var9 = enumParam101;
                }
                var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = dataItem.byId.get(var9);
                item._itemData = (cast get2);
            }
            var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
            if (var39.group != 4 && var39.group != 5 && var39.group != 6) {
                if (item._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item.kind;
                    switch (kind3) {
                        case Weapon(enumParam102):
                            var9 = enumParam102;
                        case Active(enumParam103):
                            var9 = enumParam103;
                        case Talisman(enumParam104):
                            var9 = enumParam104;
                        case BagItem(enumParam105):
                            var9 = enumParam105;
                        case __D_Passive:
                            var9 = null;
                        case Consumable(enumParam106):
                            var9 = enumParam106;
                        case PreciousLoot(enumParam107):
                            var9 = enumParam107;
                        case Meta(enumParam108):
                            var9 = enumParam108;
                        case Perk(enumParam109):
                            var9 = enumParam109;
                        case Skin(enumParam110):
                            var9 = enumParam110;
                        case Head(enumParam111):
                            var9 = enumParam111;
                        case Aspect(enumParam112):
                            var9 = enumParam112;
                        case BossRushStatueUnlock(enumParam113):
                            var9 = enumParam113;
                    }
                    get3 = dataItem2.byId.get(var9);
                    item._itemData = (cast get3);
                }
                var var69: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
                var14 = var69.group == 0 || var69.group == 1 || var69.group == 2 || var69.group == 3;
            } else {
                var14 = true;
            }
            if ((var14 && item.posID == -1) || (targetSkill != null && targetSkill.ii != null && targetSkill.ii != item)) {
                if (icon != null && icon.parent != null) {
                    icon.parent.removeChild(icon);
                }
                this.heroLifeBar.unfreeze(null);
                _tween.endWithoutCallbacks();
            }
        };
        _tween.onEnd = function():Void {
            var var12: String;
            var var31: Bool;
            var kind5: tool.InventItemKind;
            var var170: tool.InventItem;
            var kind6: tool.InventItemKind;
            var var191: Bool;
            var kind7: tool.InventItemKind;
            var var233: tool.InventItem;
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind8: tool.InventItemKind;
            var var35: String;
            var var13: String;
            var kind9: tool.InventItemKind;
            var game2: pr.Game;
            var gameHero: en.Hero;
            var kind4: tool.InventItemKind;
            var var300: Bool;
            var var37: Float;
            var perkStock3: h2d.Flow;
            var perkStock2: h2d.Flow;
            var var38: Null<Int>;
            var var327: tool.InventItem;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind10: tool.InventItemKind;
            var kind11: tool.InventItemKind;
            if (targetSkill != null) {
                targetSkill.highlight();
                var mainTier: String = this.game.hero.inventory.getMainTier(false);
                if (item.hasAffix("BrutalityUp") || (item.hasAffix("ColorlessUp") && mainTier == "Brutality")) {
                    this.setBrutalityTier(this.game.hero.brutalityTier);
                }
                if (item.hasAffix("SurvivalUp") || (item.hasAffix("ColorlessUp") && mainTier == "Survival")) {
                    this.setSurvivalTier(this.game.hero.survivalTier);
                }
                if (item.hasAffix("TacticUp") || (item.hasAffix("ColorlessUp") && mainTier == "Tactic")) {
                    this.setTacticTier(this.game.hero.tacticTier);
                }
                targetSkill.useItem(item);
                if (icon != null && icon.parent != null) {
                    icon.parent.removeChild(icon);
                }
            } else {
                var kind2: tool.InventItemKind = item.kind;
                switch (kind2) {
                    case BagItem(var5):
                        switch (var5) {
                            case "BrutalityUp":
                                this.setBrutalityTier(this.game.hero.brutalityTier);
                            case "QuarterUp":
                                this.keyStock.removeChildren();
                                var var162: Int = 0;
                                var inventoryItems2: Array<tool.InventItem> = this.game.hero.inventory.items;
                                while (true) {
                                    if (var162 >= inventoryItems2.length) {
                                        break;
                                    }
                                    var170 = inventoryItems2[var162];
                                    var162++;
                                    if (!var170.hasTag("Key")) {
                                        kind6 = var170.kind;
                                        switch (kind6) {
                                            case Weapon(enumParam386):
                                                var12 = enumParam386;
                                            case Active(enumParam387):
                                                var12 = enumParam387;
                                            case Talisman(enumParam388):
                                                var12 = enumParam388;
                                            case BagItem(enumParam389):
                                                var12 = enumParam389;
                                            case __D_Passive:
                                                var12 = null;
                                            case Consumable(enumParam390):
                                                var12 = enumParam390;
                                            case PreciousLoot(enumParam391):
                                                var12 = enumParam391;
                                            case Meta(enumParam392):
                                                var12 = enumParam392;
                                            case Perk(enumParam393):
                                                var12 = enumParam393;
                                            case Skin(enumParam394):
                                                var12 = enumParam394;
                                            case Head(enumParam395):
                                                var12 = enumParam395;
                                            case Aspect(enumParam396):
                                                var12 = enumParam396;
                                            case BossRushStatueUnlock(enumParam397):
                                                var12 = enumParam397;
                                        }
                                        var191 = var12 == "QuarterUp";
                                    } else {
                                        var191 = true;
                                    }
                                    if (var191) {
                                        kind7 = var170.kind;
                                        switch (kind7) {
                                            case Weapon(enumParam398):
                                                var12 = enumParam398;
                                            case Active(enumParam399):
                                                var12 = enumParam399;
                                            case Talisman(enumParam400):
                                                var12 = enumParam400;
                                            case BagItem(enumParam401):
                                                var12 = enumParam401;
                                            case __D_Passive:
                                                var12 = null;
                                            case Consumable(enumParam402):
                                                var12 = enumParam402;
                                            case PreciousLoot(enumParam403):
                                                var12 = enumParam403;
                                            case Meta(enumParam404):
                                                var12 = enumParam404;
                                            case Perk(enumParam405):
                                                var12 = enumParam405;
                                            case Skin(enumParam406):
                                                var12 = enumParam406;
                                            case Head(enumParam407):
                                                var12 = enumParam407;
                                            case Aspect(enumParam408):
                                                var12 = enumParam408;
                                            case BossRushStatueUnlock(enumParam409):
                                                var12 = enumParam409;
                                        }
                                        Icon.createItemIcon(var12, this.keyStock);
                                    }
                                }
                            case "SurvivalUp":
                                this.setSurvivalTier(this.game.hero.survivalTier);
                            case "TacticUp":
                                this.setTacticTier(this.game.hero.tacticTier);
                            default:
                                if (item.hasTag("Key")) {
                                    this.keyStock.removeChildren();
                                    var var112: Int;
                                    var112 = 0;
                                    var inventoryItems: Array<tool.InventItem>;
                                    inventoryItems = this.game.hero.inventory.items;
                                    while (true) {
                                        if (var112 >= inventoryItems.length) {
                                            break;
                                        }
                                        var var118: tool.InventItem;
                                        var118 = inventoryItems[var112];
                                        var112++;
                                        if (!var118.hasTag("Key")) {
                                            var kind3: tool.InventItemKind;
                                            kind3 = var118.kind;
                                            switch (kind3) {
                                                case Weapon(enumParam362):
                                                    var12 = enumParam362;
                                                case Active(enumParam363):
                                                    var12 = enumParam363;
                                                case Talisman(enumParam364):
                                                    var12 = enumParam364;
                                                case BagItem(enumParam365):
                                                    var12 = enumParam365;
                                                case __D_Passive:
                                                    var12 = null;
                                                case Consumable(enumParam366):
                                                    var12 = enumParam366;
                                                case PreciousLoot(enumParam367):
                                                    var12 = enumParam367;
                                                case Meta(enumParam368):
                                                    var12 = enumParam368;
                                                case Perk(enumParam369):
                                                    var12 = enumParam369;
                                                case Skin(enumParam370):
                                                    var12 = enumParam370;
                                                case Head(enumParam371):
                                                    var12 = enumParam371;
                                                case Aspect(enumParam372):
                                                    var12 = enumParam372;
                                                case BossRushStatueUnlock(enumParam373):
                                                    var12 = enumParam373;
                                            }
                                            var31 = var12 == "QuarterUp";
                                        } else {
                                            var31 = true;
                                        }
                                        if (var31) {
                                            kind5 = var118.kind;
                                            switch (kind5) {
                                                case Weapon(enumParam374):
                                                    var12 = enumParam374;
                                                case Active(enumParam375):
                                                    var12 = enumParam375;
                                                case Talisman(enumParam376):
                                                    var12 = enumParam376;
                                                case BagItem(enumParam377):
                                                    var12 = enumParam377;
                                                case __D_Passive:
                                                    var12 = null;
                                                case Consumable(enumParam378):
                                                    var12 = enumParam378;
                                                case PreciousLoot(enumParam379):
                                                    var12 = enumParam379;
                                                case Meta(enumParam380):
                                                    var12 = enumParam380;
                                                case Perk(enumParam381):
                                                    var12 = enumParam381;
                                                case Skin(enumParam382):
                                                    var12 = enumParam382;
                                                case Head(enumParam383):
                                                    var12 = enumParam383;
                                                case Aspect(enumParam384):
                                                    var12 = enumParam384;
                                                case BossRushStatueUnlock(enumParam385):
                                                    var12 = enumParam385;
                                            }
                                            Icon.createItemIcon(var12, this.keyStock);
                                        }
                                    }
                                }
                        }
                    case Perk(_):
                        this.perkStock.removeChildren();
                        var var225: Int = 0;
                        var inventoryItems3: Array<tool.InventItem> = this.game.hero.inventory.items;
                        while (true) {
                            if (var225 >= inventoryItems3.length) {
                                break;
                            }
                            var233 = inventoryItems3[var225];
                            var225++;
                            if (var233._itemData == null) {
                                dataItem = Data.item;
                                kind8 = var233.kind;
                                switch (kind8) {
                                    case Weapon(var238):
                                        var35 = var238;
                                        var13 = var238;
                                    case Active(var239):
                                        var35 = var239;
                                        var13 = var239;
                                    case Talisman(var240):
                                        var35 = var240;
                                        var13 = var240;
                                    case BagItem(var241):
                                        var35 = var241;
                                        var13 = var241;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(var243):
                                        var35 = var243;
                                        var13 = var243;
                                    case PreciousLoot(var244):
                                        var35 = var244;
                                        var13 = var244;
                                    case Meta(var245):
                                        var35 = var245;
                                        var13 = var245;
                                    case Perk(var246):
                                        var35 = var246;
                                        var13 = var246;
                                    case Skin(var247):
                                        var35 = var247;
                                        var13 = var247;
                                    case Head(var248):
                                        var35 = var248;
                                        var13 = var248;
                                    case Aspect(var249):
                                        var35 = var249;
                                        var13 = var249;
                                    case BossRushStatueUnlock(var250):
                                        var35 = var250;
                                        var13 = var250;
                                }
                                var233._itemData = dataItem.byId.get(var13);
                            }
                            if (var233._itemData.group == 12) {
                                kind9 = var233.kind;
                                switch (kind9) {
                                    case Weapon(var258):
                                        var35 = var258;
                                        var13 = var258;
                                    case Active(var259):
                                        var35 = var259;
                                        var13 = var259;
                                    case Talisman(var260):
                                        var35 = var260;
                                        var13 = var260;
                                    case BagItem(var261):
                                        var35 = var261;
                                        var13 = var261;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(var263):
                                        var35 = var263;
                                        var13 = var263;
                                    case PreciousLoot(var264):
                                        var35 = var264;
                                        var13 = var264;
                                    case Meta(var265):
                                        var35 = var265;
                                        var13 = var265;
                                    case Perk(var266):
                                        var35 = var266;
                                        var13 = var266;
                                    case Skin(var267):
                                        var35 = var267;
                                        var13 = var267;
                                    case Head(var268):
                                        var35 = var268;
                                        var13 = var268;
                                    case Aspect(var269):
                                        var35 = var269;
                                        var13 = var269;
                                    case BossRushStatueUnlock(var270):
                                        var35 = var270;
                                        var13 = var270;
                                }
                                var createItemIcon2 = Icon.createItemIcon(var13, this.perkStock);
                                if (this.game != null && this.game.hero != null && !this.game.hero.destroyed) {
                                    kind4 = var233.kind;
                                    switch (kind4) {
                                        case Weapon(enumParam410):
                                            var35 = enumParam410;
                                        case Active(enumParam411):
                                            var35 = enumParam411;
                                        case Talisman(enumParam412):
                                            var35 = enumParam412;
                                        case BagItem(enumParam413):
                                            var35 = enumParam413;
                                        case __D_Passive:
                                            var35 = null;
                                        case Consumable(enumParam414):
                                            var35 = enumParam414;
                                        case PreciousLoot(enumParam415):
                                            var35 = enumParam415;
                                        case Meta(enumParam416):
                                            var35 = enumParam416;
                                        case Perk(enumParam417):
                                            var35 = enumParam417;
                                        case Skin(enumParam418):
                                            var35 = enumParam418;
                                        case Head(enumParam419):
                                            var35 = enumParam419;
                                        case Aspect(enumParam420):
                                            var35 = enumParam420;
                                        case BossRushStatueUnlock(enumParam421):
                                            var35 = enumParam421;
                                    }
                                    var300 = this.game.hero.hasPerkCooldownFor(null, var35);
                                } else {
                                    var300 = false;
                                }
                                createItemIcon2.alpha = var300 ? 0.25 : this.get_maxAlpha();
                            }
                        }
                        this.perkStock.set_minWidth(this.perkStock.set_minHeight(this.game.hero.inventory.hasPerk() ? 24 : 0));
                        this.updateLifeSize(null);
                        this.onResize();
                    case Aspect(_):
                        this.aspectStock.removeChildren();
                        var var319: Int = 0;
                        var inventoryItems4: Array<tool.InventItem> = this.game.hero.inventory.items;
                        while (true) {
                            if (var319 >= inventoryItems4.length) {
                                break;
                            }
                            var327 = inventoryItems4[var319];
                            var319++;
                            if (var327._itemData == null) {
                                dataItem2 = Data.item;
                                kind10 = var327.kind;
                                switch (kind10) {
                                    case Weapon(enumParam422):
                                        var13 = enumParam422;
                                    case Active(enumParam423):
                                        var13 = enumParam423;
                                    case Talisman(enumParam424):
                                        var13 = enumParam424;
                                    case BagItem(enumParam425):
                                        var13 = enumParam425;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam426):
                                        var13 = enumParam426;
                                    case PreciousLoot(enumParam427):
                                        var13 = enumParam427;
                                    case Meta(enumParam428):
                                        var13 = enumParam428;
                                    case Perk(enumParam429):
                                        var13 = enumParam429;
                                    case Skin(enumParam430):
                                        var13 = enumParam430;
                                    case Head(enumParam431):
                                        var13 = enumParam431;
                                    case Aspect(enumParam432):
                                        var13 = enumParam432;
                                    case BossRushStatueUnlock(enumParam433):
                                        var13 = enumParam433;
                                }
                                var327._itemData = dataItem2.byId.get(var13);
                            }
                            if (var327._itemData.group == 15) {
                                kind11 = var327.kind;
                                switch (kind11) {
                                    case Weapon(enumParam434):
                                        var13 = enumParam434;
                                    case Active(enumParam435):
                                        var13 = enumParam435;
                                    case Talisman(enumParam436):
                                        var13 = enumParam436;
                                    case BagItem(enumParam437):
                                        var13 = enumParam437;
                                    case __D_Passive:
                                        var13 = null;
                                    case Consumable(enumParam438):
                                        var13 = enumParam438;
                                    case PreciousLoot(enumParam439):
                                        var13 = enumParam439;
                                    case Meta(enumParam440):
                                        var13 = enumParam440;
                                    case Perk(enumParam441):
                                        var13 = enumParam441;
                                    case Skin(enumParam442):
                                        var13 = enumParam442;
                                    case Head(enumParam443):
                                        var13 = enumParam443;
                                    case Aspect(enumParam444):
                                        var13 = enumParam444;
                                    case BossRushStatueUnlock(enumParam445):
                                        var13 = enumParam445;
                                }
                                Icon.createItemIcon(var13, this.aspectStock);
                            }
                        }
                        this.updateLifeSize(null);
                    default:
                }
                if (icon != null && icon.parent != null) {
                    icon.parent.removeChild(icon);
                }
            }
            this.heroLifeBar.unfreeze(null);
        };
    }

    public function toggleVisibilityLeftUI(b: Bool): Void {
        var _tween: Tween;
        if (b && !this.leftUIIsSemiHidden) {
            this.leftUIIsSemiHidden = b;
            var tw2: Tweenie = this.tw;
            _tween = tw2.create_(function(): Dynamic { return this.leftFlow.alpha; }, function(_setV: Dynamic): Void { this.leftFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha() / 3.0, null, 200.0);
        } else {
            if (!b && this.leftUIIsSemiHidden) {
                this.leftUIIsSemiHidden = b;
                var tw3: Tweenie = this.tw;
                _tween = tw3.create_(function(): Dynamic { return this.leftFlow.alpha; }, function(_setV: Dynamic): Void { this.leftFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha(), null, 200.0);
            }
        }
    }

    public function toggleVisibilityRightUI(b: Bool): Void {
        if (b && !this.rightUIIsSemiHidden) {
            this.rightUIIsSemiHidden = b;
            this.tw.create_(function(): Dynamic { return this.rightFlow.alpha; }, function(_setV: Dynamic): Void { this.rightFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha() / 3.0, null, 200.0);
            this.tw.create_(function(): Dynamic { return this.topRightFlow.alpha; }, function(_setV: Dynamic): Void { this.topRightFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha() / 3.0, null, 200.0);
        } else {
            if (!b && this.rightUIIsSemiHidden) {
                this.rightUIIsSemiHidden = b;
                this.tw.create_(function(): Dynamic { return this.rightFlow.alpha; }, function(_setV: Dynamic): Void { this.rightFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha(), null, 200.0);
                this.tw.create_(function(): Dynamic { return this.topRightFlow.alpha; }, function(_setV: Dynamic): Void { this.topRightFlow.alpha = cast(_setV, Float); }, null, this.get_maxAlpha(), null, 200.0);
            }
        }
    }

    public function shouldDisplaySeed(): Bool {
        if (!Main.ME.options.displaySeed) {
            return this.game != null && this.game.data.cgData != null && this.game.data.cgData.fixedSeed != -1;
        }
        return true;
    }

    public override function onResize(): Void {
        inline function setPaddingLeft(f: h2d.Flow, o: h2d.Object<Dynamic>, v: Int): Void {
            f.getProperties(o).paddingLeft = v;
        }
        inline function setPos(o: h2d.Flow, x: Float, y: Float): Void {
            o.posChanged = true;
            o.x = x;
            o.posChanged = true;
            o.y = y;
        }
        super.onResize();
        var wid: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var hei: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var hmargin: Int = Math.ceil(wid * 0.025);
        var vmargin: Int = Math.ceil(hei * 0.025);
        this.leftFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 8.0));
        this.skillPotion.onResize();
        var skill: Skill;
        for (skill_it in this.skills) {
            skill = skill_it;
            skill.onResize();
        }
        this.leftFlowT.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        if (this.skillWeapons.length > 0) {
            setPaddingLeft(this.leftFlowT, this.skillWeapons[0], Std.int(this.get_pixelScale() * 5.0));
        }
        if (this.skillPowers.length > 0) {
            var skillPowers2: Array<Skill> = cast this.skillPowers;
            var var125: Skill = skillPowers2[skillPowers2.length - 1];
            var var132: Int = Std.int(this.get_pixelScale() * 5.0);
            this.leftFlowT.getProperties(var125).paddingLeft = var132;
        }
        var var139: Int = Std.int(this.get_pixelScale() * 5.0);
        this.leftFlowT.getProperties(this.skillBackpack).paddingLeft = var139;
        this.skillPotion.onResize();
        for (s in this.skills) {
            s.onResize();
        }
        this.leftFlowT.reflow();
        this.tierBar.onResize();
        this.updateLifeSize(null);
        this.skillPotion.set_visible(this.game.hero != null && (cast this.game.hero.mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Heal) : tool.mainSkills.Heal) != null);
        this.tierBar.set_visible(this.game.hero != null && !Std.is(this.game.hero, en.hero.Richter));
        this.heartCounter.onResize();
        this.heartCounter.set_visible(this.game.hero != null && Std.is(this.game.hero, en.hero.Richter));
        if (!this.heartCounter.visible) {
            for (skill in this.skills) {
                skill.disableHearts();
            }
        }
        if (this.minimap != null) {
            this.minimap.get_pixelScale = this.get_pixelScale;
            this.minimap.onResize();
        }
        this.bossCellCount.get_pixelScale = this.get_pixelScale;
        this.bossCellCount.onResize();
        this.aboveMapFlow.set_minWidth(this.aboveMapFlow.set_maxWidth(this.minimap != null ? this.minimap.get_outerWid() : 0));
        this.bossCellBG.get_pixelScale = this.get_pixelScale;
        var bossCellBG4: UIBox = this.bossCellBG;
        var bossCellCount3: Count = this.bossCellCount;
        var var198: Float = bossCellCount3.widTile * bossCellCount3.icon.scaleX;
        var text2: Text = bossCellCount3.text;
        var var211: Int = Std.int(var198 + Std.int(text2.get_textWidth() * text2.scaleX) + Std.int(3.0 * bossCellCount3.get_pixelScale()));
        var bossCellCount2: Count = this.bossCellCount;
        var var216: Float = bossCellCount2.icon.tile.height * bossCellCount2.icon.scaleY;
        var text3: Text = bossCellCount2.text;
        var var221: Float = Std.int(text3.get_textHeight() * text3.scaleY);
        var var52: Float = (var221 < var216 ? var216 : var221);
        bossCellBG4.onResize(var211, Std.int(var52));
        var bossCellBG2: UIBox = this.bossCellBG;
        var var228: Int = Std.int(bossCellBG2.padH * bossCellBG2.get_pixelScale());
        this.aboveMapFlow.getProperties(this.bossCellCount).paddingRight = var228;
        this.aboveMapFlow.set_minHeight({ var bossCellBG3: UIBox = this.bossCellBG; bossCellBG3.hei + Std.int(bossCellBG3.padV * bossCellBG3.get_pixelScale()) * 2; });
        this.gameTime.get_pixelScale = this.get_pixelScale;
        this.gameTime.set_textAlign(this.bossCellCount.visible ? h2d.Align.Center : h2d.Align.Right);
        var gameTime3: Text = this.gameTime;
        var aboveMapFlowMinWidth: Null<Int> = this.aboveMapFlow.minWidth;
        var var267: Int;
        if (this.bossCellCount.visible) {
            var bossCellCount4: Count = this.bossCellCount;
            var var255: Float = bossCellCount4.widTile * bossCellCount4.icon.scaleX;
            var text4: Text = bossCellCount4.text;
            var267 = Std.int(var255 + Std.int(text4.get_textWidth() * text4.scaleX) + Std.int(3.0 * bossCellCount4.get_pixelScale()));
        } else {
            var267 = 0;
        }
        var timeWidth: Float;
        timeWidth = cast(aboveMapFlowMinWidth, Int) - var267;
        gameTime3.maxWidthWanted = timeWidth;
        gameTime3.onResize();
        this.gameTime.set_visible(this.minimap != null);
        this.aboveMapFlow.getProperties(this.bossCellCount).horizontalAlign = null;
        this.aboveMapFlow.getProperties(this.gameTime).horizontalAlign = null;
        this.aboveMapFlow.getProperties((this.bossCellCount.visible ? this.bossCellCount : this.gameTime : h2d.Object<Dynamic>)).horizontalAlign = h2d.FlowAlign.Right;
        this.aboveMapFlow.reflow();
        this.curSeed.get_pixelScale = this.get_pixelScale;
        this.curSeed.set_visible(this.shouldDisplaySeed());
        if (this.minimap != null) {
            var curSeed2: Text = this.curSeed;
            var seedWidth: Float;
            seedWidth = this.minimap.get_outerWid();
            curSeed2.maxWidthWanted = seedWidth;
            curSeed2.onResize();
        }
        if (this.bossCellCount.visible) {
            var pixelScale: Int = Std.int(this.get_pixelScale());
            this.rightFlowR.getProperties(this.curSeed).paddingBottom = pixelScale;
        }
        this.moneyCount.get_pixelScale = this.get_pixelScale;
        this.moneyCount.onResize();
        this.moneyCount.set_visible(this.game.hero != null && !Std.is(this.game.hero, en.hero.Richter));
        this.debtCount.get_pixelScale = this.get_pixelScale;
        this.debtCount.onResize();
        this.cellsCount.get_pixelScale = this.get_pixelScale;
        this.cellsCount.onResize();
        this.killCount.get_pixelScale = this.get_pixelScale;
        this.killCount.onResize();
        this.killCount.set_visible(!this.game.isScoring() && Main.ME.options.showKillCount);
        var keyStock2: h2d.Flow = this.keyStock;
        var pixelScale2: Float = this.get_pixelScale();
        keyStock2.posChanged = true;
        keyStock2.scaleX = pixelScale2;
        keyStock2.posChanged = true;
        keyStock2.scaleY = pixelScale2;
        var perkStock2: h2d.Flow = this.perkStock;
        var pixelScale3: Float = this.get_pixelScale();
        perkStock2.posChanged = true;
        perkStock2.scaleX = pixelScale3;
        perkStock2.posChanged = true;
        perkStock2.scaleY = pixelScale3;
        var aspectStock2: h2d.Flow = this.aspectStock;
        var pixelScale4: Float = this.get_pixelScale();
        aspectStock2.posChanged = true;
        aspectStock2.scaleX = pixelScale4;
        aspectStock2.posChanged = true;
        aspectStock2.scaleY = pixelScale4;
        var bmpMod2: h2d.Bitmap = this.bmpMod;
        var pixelScale5: Float = this.get_pixelScale();
        bmpMod2.posChanged = true;
        bmpMod2.scaleX = pixelScale5;
        bmpMod2.posChanged = true;
        bmpMod2.scaleY = pixelScale5;
        var bmpCG2: h2d.Bitmap = this.bmpCG;
        var pixelScale6: Float = this.get_pixelScale();
        bmpCG2.posChanged = true;
        bmpCG2.scaleX = pixelScale6;
        bmpCG2.posChanged = true;
        bmpCG2.scaleY = pixelScale6;
        var bmpSM2: h2d.Bitmap = this.bmpSM;
        var pixelScale7: Float = this.get_pixelScale();
        bmpSM2.posChanged = true;
        bmpSM2.scaleX = pixelScale7;
        bmpSM2.posChanged = true;
        bmpSM2.scaleY = pixelScale7;
        this.rightFlowR.set_verticalSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.rightFlowL.set_verticalSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.rightFlowL.reflow();
        this.rightFlowR.reflow();
        this.topRightFlowT.set_minWidth(this.topRightFlowT.set_maxWidth(Std.int(wid / 3)));
        this.topRightFlowT.set_minHeight(this.topRightFlowT.set_maxHeight(Std.int(hei / 3)));
        this.topRightFlowT.reflow();
        if (this.comboCount != null) {
            this.comboCount.onResize();
        }
        this.leftFlow.reflow();
        setPos(this.leftFlow, hmargin, hei - vmargin - this.leftFlow.get_outerHeight());
        if (this.speedrunTimer != null) {
            this.initSpeedrunPanel();
            var speedrunTimer2: FlowBox = this.speedrunTimer;
            speedrunTimer2.posChanged = true;
            speedrunTimer2.x = hmargin;
            speedrunTimer2.posChanged = true;
            speedrunTimer2.y = vmargin;
        }
        this.rightFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(wid - hmargin * 2));
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(hei - vmargin * 2));
        this.rightFlow.reflow();
        var rightFlow2: h2d.Flow = this.rightFlow;
        rightFlow2.posChanged = true;
        rightFlow2.x = hmargin;
        rightFlow2.posChanged = true;
        rightFlow2.y = vmargin;
        this.topRightFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.topRightFlow.set_minWidth(this.topRightFlow.set_maxWidth(wid - hmargin * 2));
        this.topRightFlow.set_minHeight(this.topRightFlow.set_maxHeight(hei - vmargin * 2));
        this.topRightFlow.reflow();
        var topRightFlow2: h2d.Flow = this.topRightFlow;
        topRightFlow2.posChanged = true;
        topRightFlow2.x = hmargin;
        topRightFlow2.posChanged = true;
        topRightFlow2.y = vmargin;
        var bossLifebar2: LifeBar = this.bossLifebar;
        var var472: Int = Math.round(wid * 0.75);
        var heroLifeBar2: LifeBar = this.heroLifeBar;
        var oldStateOuterHei: Float = heroLifeBar2.oldState.outerHei;
        bossLifebar2.setSize(var472, Std.int((heroLifeBar2.curState.outerHei - oldStateOuterHei) * heroLifeBar2.stateFade + oldStateOuterHei));
        var bossLifebar3: LifeBar = this.bossLifebar;
        var var502: Float;
        if (this.scoringInfo != null) {
            var bossLifebar4: LifeBar = this.bossLifebar;
            var oldStateOuterWid: Float = bossLifebar4.oldState.outerWid;
            var502 = wid - Std.int((bossLifebar4.curState.outerWid - oldStateOuterWid) * bossLifebar4.stateFade + oldStateOuterWid) - Std.int(this.get_pixelScale() * 25.0);
        } else {
            var bossLifebar5: LifeBar = this.bossLifebar;
            var oldStateOuterWid2: Float = bossLifebar5.oldState.outerWid;
            var502 = wid - Std.int((bossLifebar5.curState.outerWid - oldStateOuterWid2) * bossLifebar5.stateFade + oldStateOuterWid2) >> 1;
        }
        bossLifebar3.posChanged = true;
        bossLifebar3.x = var502;
        bossLifebar3.posChanged = true;
        bossLifebar3.y = hmargin;
        this.updateSkillBgs();
        if (this.skillWeapons.length > 1 && this.customWeaponsFg != null) {
            var weaponPos: h2d.col.Point = Main.ME.localToGlobal(this.skillWeapons[0]);
            var posX: Float = weaponPos.x - Std.int(this.get_pixelScale() * 8.75);
            var posY: Float = weaponPos.y - Std.int(this.get_pixelScale() * 11.25);
            var customWeaponsFg2: h2d.Bitmap = this.customWeaponsFg;
            customWeaponsFg2.posChanged = true;
            customWeaponsFg2.x = posX;
            customWeaponsFg2.posChanged = true;
            customWeaponsFg2.y = posY;
            var customWeaponsFg3: h2d.Bitmap = this.customWeaponsFg;
            var pixelScale8: Float = this.get_pixelScale();
            customWeaponsFg3.posChanged = true;
            customWeaponsFg3.scaleX = pixelScale8;
            customWeaponsFg3.posChanged = true;
            customWeaponsFg3.scaleY = pixelScale8;
        }
    }

    public override function update(): Void {
        var count: { var i: Int; @:optional var max: Null<Int>; };
        super.update();
        this.ppool.update(this.tmod, null);
        for (skill in this.skills) {
            if (skill.getItem() != null && (count = skill.getItem().getCountdown()) != null) {
                skill.setCount(count.i, count.max);
            } else {
                skill.disableCount();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.root.alpha = ((ui.Console.ME.flags.exists(ui.Console.HIDE_UI) ? 0.0 : this.alpha));
        if (this.currentBoss != null) {
            var maxLife: Int = this.currentBoss.maxLife;
            var life: Int = this.currentBoss.life;
            if (this.additionnalBoss != null) {
                for (e in this.additionnalBoss) {
                    if (e != null) {
                        maxLife += e.maxLife;
                        life += e.life;
                    }
                }
            }
            var bossLifebar2: LifeBar = this.bossLifebar;
            var curStateMaxLife: Float = bossLifebar2.curState.maxLife;
            if (curStateMaxLife != maxLife) {
                bossLifebar2.curState.maxLife = maxLife;
                bossLifebar2.updateContent();
            }
            var bossLifebar3: LifeBar = this.bossLifebar;
            if (bossLifebar3.curState.life != life) {
                var oldStateLife: Float;
                oldStateLife = bossLifebar3.oldState.life;
                var var104: Float;
                var104 = (bossLifebar3.curState.life - oldStateLife) * bossLifebar3.stateFade + oldStateLife;
                bossLifebar3.curState.life = life;
                bossLifebar3.updateContent();
                if (!bossLifebar3.isInit) {
                    var oldStateLife2: Float;
                    oldStateLife2 = bossLifebar3.oldState.life;
                    if (var104 < (bossLifebar3.curState.life - oldStateLife2) * bossLifebar3.stateFade + oldStateLife2) {
                        var oldStateLife3: Float;
                        oldStateLife3 = bossLifebar3.oldState.life;
                        bossLifebar3.onHeal(var104, (bossLifebar3.curState.life - oldStateLife3) * bossLifebar3.stateFade + oldStateLife3);
                    }
                    var oldStateLife4: Float;
                    oldStateLife4 = bossLifebar3.oldState.life;
                    if ((bossLifebar3.curState.life - oldStateLife4) * bossLifebar3.stateFade + oldStateLife4 < var104) {
                        var oldStateLife5: Float;
                        oldStateLife5 = bossLifebar3.oldState.life;
                        bossLifebar3.onDamage(var104, (bossLifebar3.curState.life - oldStateLife5) * bossLifebar3.stateFade + oldStateLife5);
                    }
                }
            }
        }
        this.heroLifeBar.lowLife = (this.game != null && this.game.hero != null && this.game.hero.getLifeRatio() <= 0.33);
        this.heroLifeBar.postUpdate();
        this.curSeed.set_visible(this.shouldDisplaySeed());
        if (this.gameTime.visible) {
            var cd2: Cooldown = this.cd;
            var var146: Float = 0.33 * this.cd.baseFps;
            var var36: Bool;
            if (cd2.fastCheck.exists(725614592)) {
                var36 = true;
            } else {
                cd2._setCd(725614592, var146, false, null);
                var36 = false;
            }
            if (!var36) {
                this.gameTime.set_textColor((this.game.isGameTimeRunning() ? 5460819 : 8228778));
                var gameTime2: Text;
                gameTime2 = this.gameTime;
                gameTime2.set_text(((!this.game.isGameTimeRunning() ? "[" + GetText.inlineL113(Lang.t, "Pause", null) + "]\n" : "")) + Lang.ftime(this.game.data.gameTimeS, false, false));
                if (this.bossCellBG != null) {
                    var bossCellBG4: UIBox;
                    bossCellBG4 = this.bossCellBG;
                    var outerWidth: Int;
                    outerWidth = this.aboveMapFlow.get_outerWidth();
                    var bossCellBG2: UIBox;
                    bossCellBG2 = this.bossCellBG;
                    var var217: Float;
                    var217 = outerWidth - (bossCellBG2.wid + Std.int(bossCellBG2.padH * bossCellBG2.get_pixelScale()) * 2);
                    var bossCellCountY: Float;
                    bossCellCountY = this.bossCellCount.y;
                    var bossCellBG3: UIBox;
                    bossCellBG3 = this.bossCellBG;
                    var var226: Float;
                    var226 = bossCellCountY - Std.int(bossCellBG3.padV * bossCellBG3.get_pixelScale());
                    bossCellBG4.posChanged = true;
                    bossCellBG4.x = var217;
                    bossCellBG4.posChanged = true;
                    bossCellBG4.y = var226;
                }
            }
        }
        this.skillBackpack.set_visible(this.game != null && this.game.hero != null && this.game.hero.inventory != null && this.game.hero.inventory.hasBackpackSlot());
        this.bmpMod.set_visible(Main.ME.user != null && Main.ME.user.activeMods != null && Main.ME.user.activeMods.length > 0);
        this.bmpCG.set_visible(this.game != null && this.game.data.cgData != null);
        this.bmpSM.set_visible(this.game != null && Main.ME.options.speedrunMode);
        var var31: Bool;
        if (this.curSeed.visible) {
            var cd3: Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            var var261: Bool;
            if (cd3.fastCheck.exists(729808896)) {
                var261 = true;
            } else {
                cd3._setCd(729808896, cdBaseFps, false, null);
                var261 = false;
            }
            if (!var261 && this.game.curLevel != null) {
                this.curSeed.set_textColor(4540523);
                this.curSeed.set_text(GetText.inlineL113(Lang.t, "Seed : ::seed::", { _seed: StringTools.lpad(Std.string(this.game.data.gameSeed), "0", 6) }));
                var curSeed2: Text;
                curSeed2 = this.curSeed;
                var text2: String;
                text2 = curSeed2.text;
                var game2: pr.Game;
                game2 = this.game;
                var var334: String;
                var334 = "#" + StringTools.lpad(Std.string(game2.curLevel.map.seed), "0", 6);
                var var341: Bool;
                if (game2.hero != null && game2.hero.awake) {
                    var hero2: en.Hero;
                    hero2 = game2.hero;
                    var341 = hero2.life > 0 && !hero2.destroyed;
                } else {
                    var341 = false;
                }
                var var70: Bool;
                if (var341) {
                    var hero3: en.Hero;
                    hero3 = game2.hero;
                    var var71: Room;
                    if (hero3._level == null) {
                        var71 = null;
                    } else {
                        var var345: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        var71 = var345.getRoomAt(hero3.cx, hero3.cy);
                    }
                    var70 = var71 != null;
                } else {
                    var70 = false;
                }
                var var359: String;
                if (var70) {
                    var hero4: en.Hero = game2.hero;
                    var359 = "." + (hero4._level == null ? null : (hero4._level == null ? null : hero4._level.map).getRoomAt(hero4.cx, hero4.cy)).getShortTplName();
                } else {
                    var359 = "";
                }
                curSeed2.set_text(text2 + ("\n" + GitVersion.SHORT_HASH + " - " + (var334 + var359)));
            }
        }
        if (this.game != null && this.game.hero != null && this.game.hero._level != null) {
            var tmpPoint2: h2d.col.Point = this.tmpPoint;
            tmpPoint2.x = 0.0;
            tmpPoint2.y = 0.0;
            var pmin: h2d.col.Point = this.leftFlowT.localToGlobal(this.tmpPoint);
            this.toggleVisibilityLeftUI(this.game.hero.get_globalSprX() < pmin.x + this.leftFlowT.get_outerWidth() && this.game.hero.get_globalSprY() > pmin.y);
            if (this.minimap != null && !this.minimap.destroyed && !this.minimap.isFullscreen) {
                var tmpPoint3: h2d.col.Point;
                tmpPoint3 = this.tmpPoint;
                tmpPoint3.x = 0.0;
                tmpPoint3.y = 0.0;
                pmin = this.minimapCont.localToGlobal(this.tmpPoint);
                this.toggleVisibilityRightUI(this.game.hero.get_globalSprX() > pmin.x && this.game.hero.get_globalSprY() > pmin.y);
            }
            if (this.speedrunLastTime != null) {
                var timeT: String;
                timeT = Lang.sprTime(this.game.data.gameTimeS, true);
                this.speedrunLastTime.set_text(timeT);
            }
        }
        var var413: Array<Pkg_libs_Process> = ([] : Array<Pkg_libs_Process>);
        for (var82 in Main.ME.children) {
            if (Std.is(var82, TierSelect)) {
                var413.push(var82);
            }
        }
        if (var413.length == 0) {
            this.hideBuffs();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.ppool.dispose();
        if (this.minimap != null) {
            this.minimap.destroyed = true;
        }
        if (this.scoringInfo != null) {
            this.scoringInfo.destroyed = true;
        }
        if (HUD.ME == this) {
            HUD.ME = null;
        }
    }

    public function refresh(): Void {
        this.tierBar.onResize();
    }

    public override dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale * this.get_hudSize();
    }

    public static function __anon_37006(item: __ClosureCtx_24049): Void {
        var var9: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var get3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var14: Bool;
        var var84: tool.InventItem;
        if ((switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; }).kind;
            switch (kind2) {
                case Weapon(enumParam90):
                    var9 = enumParam90;
                case Active(enumParam91):
                    var9 = enumParam91;
                case Talisman(enumParam92):
                    var9 = enumParam92;
                case BagItem(enumParam93):
                    var9 = enumParam93;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam94):
                    var9 = enumParam94;
                case PreciousLoot(enumParam95):
                    var9 = enumParam95;
                case Meta(enumParam96):
                    var9 = enumParam96;
                case Perk(enumParam97):
                    var9 = enumParam97;
                case Skin(enumParam98):
                    var9 = enumParam98;
                case Head(enumParam99):
                    var9 = enumParam99;
                case Aspect(enumParam100):
                    var9 = enumParam100;
                case BossRushStatueUnlock(enumParam101):
                    var9 = enumParam101;
            }
            var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = dataItem.byId.get(var9);
            (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData = (cast get2);
        }
        var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData);
        if (var39.group != 4 && var39.group != 5 && var39.group != 6) {
            if ((switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData == null) {
                dataItem2 = Data.item;
                kind3 = (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; }).kind;
                switch (kind3) {
                    case Weapon(enumParam102):
                        var9 = enumParam102;
                    case Active(enumParam103):
                        var9 = enumParam103;
                    case Talisman(enumParam104):
                        var9 = enumParam104;
                    case BagItem(enumParam105):
                        var9 = enumParam105;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam106):
                        var9 = enumParam106;
                    case PreciousLoot(enumParam107):
                        var9 = enumParam107;
                    case Meta(enumParam108):
                        var9 = enumParam108;
                    case Perk(enumParam109):
                        var9 = enumParam109;
                    case Skin(enumParam110):
                        var9 = enumParam110;
                    case Head(enumParam111):
                        var9 = enumParam111;
                    case Aspect(enumParam112):
                        var9 = enumParam112;
                    case BossRushStatueUnlock(enumParam113):
                        var9 = enumParam113;
                }
                get3 = dataItem2.byId.get(var9);
                (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData = (cast get3);
            }
            var var69: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData);
            var14 = var69.group == 0 || var69.group == 1 || var69.group == 2 || var69.group == 3;
        } else {
            var14 = true;
        }
        if (var14) {
            var posID2: Int = (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; }).posID;
            if (posID2 != -1) {
                if ((switch (item) { case __ClosureCtx_24049.Ctx(_, _, __param, _, _): __param; }) != null && (switch (item) { case __ClosureCtx_24049.Ctx(_, _, __param, _, _): __param; }).ii != null) {
                    var84 = (switch (item) { case __ClosureCtx_24049.Ctx(_, _, __param, _, _): __param; }).ii;
                    if (var84 != (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })) {
                        if ((switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }) != null && (switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }).parent != null) {
                            (switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }).parent.removeChild((switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }));
                        }
                        (switch (item) { case __ClosureCtx_24049.Ctx(_, _, _, _, __param): __param; }).heroLifeBar.unfreeze(null);
                        (switch (item) { case __ClosureCtx_24049.Ctx(_, _, _, __param, _): __param; }).endWithoutCallbacks();
                    }
                }
            } else {
                if ((switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }) != null && (switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }).parent != null) {
                    (switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }).parent.removeChild((switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }));
                }
                (switch (item) { case __ClosureCtx_24049.Ctx(_, _, _, _, __param): __param; }).heroLifeBar.unfreeze(null);
                (switch (item) { case __ClosureCtx_24049.Ctx(_, _, _, __param, _): __param; }).endWithoutCallbacks();
            }
        } else {
            if ((switch (item) { case __ClosureCtx_24049.Ctx(_, _, __param, _, _): __param; }) != null && (switch (item) { case __ClosureCtx_24049.Ctx(_, _, __param, _, _): __param; }).ii != null) {
                var84 = (switch (item) { case __ClosureCtx_24049.Ctx(_, _, __param, _, _): __param; }).ii;
                if (var84 != (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })) {
                    if ((switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }) != null && (switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }).parent != null) {
                        (switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }).parent.removeChild((switch (item) { case __ClosureCtx_24049.Ctx(_, __param, _, _, _): __param; }));
                    }
                    (switch (item) { case __ClosureCtx_24049.Ctx(_, _, _, _, __param): __param; }).heroLifeBar.unfreeze(null);
                    (switch (item) { case __ClosureCtx_24049.Ctx(_, _, _, __param, _): __param; }).endWithoutCallbacks();
                }
            }
        }
    }

    public static function __anon_37007(item: __ClosureCtx_24051): Void {
        var var12: String;
        var var31: Bool;
        var kind5: tool.InventItemKind;
        var var162: Int;
        var inventoryItems2: Array<Dynamic>;
        var var170: tool.InventItem;
        var kind6: tool.InventItemKind;
        var var191: Bool;
        var kind7: tool.InventItemKind;
        var var225: Int;
        var inventoryItems3: Array<Dynamic>;
        var var233: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var35: String;
        var var13: String;
        var kind9: tool.InventItemKind;
        var createItemIcon2: Icon;
        var game2: pr.Game;
        var gameHero: en.Hero;
        var kind4: tool.InventItemKind;
        var var300: Bool;
        var var37: Float;
        var perkStock3: h2d.Flow;
        var perkStock2: h2d.Flow;
        var var38: Null<Int>;
        var var319: Int;
        var inventoryItems4: Array<Dynamic>;
        var var327: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var kind11: tool.InventItemKind;
        if ((switch (item) { case __ClosureCtx_24051.Ctx(_, _, __param, _): __param; }) != null) {
            (switch (item) { case __ClosureCtx_24051.Ctx(_, _, __param, _): __param; }).highlight();
            var mainTier: String = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.inventory.getMainTier(false);
            if (!(switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).hasAffix("BrutalityUp")) {
                if ((switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).hasAffix("ColorlessUp") && mainTier == "Brutality") {
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setBrutalityTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.brutalityTier);
                }
            } else {
                (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setBrutalityTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.brutalityTier);
            }
            if (!(switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).hasAffix("SurvivalUp")) {
                if ((switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).hasAffix("ColorlessUp") && mainTier == "Survival") {
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setSurvivalTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.survivalTier);
                }
            } else {
                (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setSurvivalTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.survivalTier);
            }
            if (!(switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).hasAffix("TacticUp")) {
                if ((switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).hasAffix("ColorlessUp") && mainTier == "Tactic") {
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setTacticTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.tacticTier);
                }
            } else {
                (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setTacticTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.tacticTier);
            }
            (switch (item) { case __ClosureCtx_24051.Ctx(_, _, __param, _): __param; }).useItem((switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }));
            if ((switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }) != null && (switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }).parent != null) {
                (switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }).parent.removeChild((switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }));
            }
        } else {
            var kind2: tool.InventItemKind = (switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).kind;
            switch (kind2) {
                case BagItem(var5):
                    switch (var5) {
                        case "BrutalityUp":
                            (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setBrutalityTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.brutalityTier);
                        case "QuarterUp":
                            (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).keyStock.removeChildren();
                            var162 = 0;
                            inventoryItems2 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.inventory.items;
                            while (true) {
                                if (var162 >= inventoryItems2.length) {
                                    break;
                                }
                                var170 = inventoryItems2[var162];
                                var162++;
                                if (!var170.hasTag("Key")) {
                                    kind6 = var170.kind;
                                    switch (kind6) {
                                        case Weapon(enumParam386):
                                            var12 = enumParam386;
                                        case Active(enumParam387):
                                            var12 = enumParam387;
                                        case Talisman(enumParam388):
                                            var12 = enumParam388;
                                        case BagItem(enumParam389):
                                            var12 = enumParam389;
                                        case __D_Passive:
                                            var12 = null;
                                        case Consumable(enumParam390):
                                            var12 = enumParam390;
                                        case PreciousLoot(enumParam391):
                                            var12 = enumParam391;
                                        case Meta(enumParam392):
                                            var12 = enumParam392;
                                        case Perk(enumParam393):
                                            var12 = enumParam393;
                                        case Skin(enumParam394):
                                            var12 = enumParam394;
                                        case Head(enumParam395):
                                            var12 = enumParam395;
                                        case Aspect(enumParam396):
                                            var12 = enumParam396;
                                        case BossRushStatueUnlock(enumParam397):
                                            var12 = enumParam397;
                                    }
                                    var191 = var12 == "QuarterUp";
                                } else {
                                    var191 = true;
                                }
                                if (var191) {
                                    kind7 = var170.kind;
                                    switch (kind7) {
                                        case Weapon(enumParam398):
                                            var12 = enumParam398;
                                        case Active(enumParam399):
                                            var12 = enumParam399;
                                        case Talisman(enumParam400):
                                            var12 = enumParam400;
                                        case BagItem(enumParam401):
                                            var12 = enumParam401;
                                        case __D_Passive:
                                            var12 = null;
                                        case Consumable(enumParam402):
                                            var12 = enumParam402;
                                        case PreciousLoot(enumParam403):
                                            var12 = enumParam403;
                                        case Meta(enumParam404):
                                            var12 = enumParam404;
                                        case Perk(enumParam405):
                                            var12 = enumParam405;
                                        case Skin(enumParam406):
                                            var12 = enumParam406;
                                        case Head(enumParam407):
                                            var12 = enumParam407;
                                        case Aspect(enumParam408):
                                            var12 = enumParam408;
                                        case BossRushStatueUnlock(enumParam409):
                                            var12 = enumParam409;
                                    }
                                    Icon.createItemIcon(var12, (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).keyStock);
                                }
                            }
                        case "SurvivalUp":
                            (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setSurvivalTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.survivalTier);
                        case "TacticUp":
                            (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).setTacticTier((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.tacticTier);
                        default:
                            if ((switch (item) { case __ClosureCtx_24051.Ctx(__param, _, _, _): __param; }).hasTag("Key")) {
                                (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).keyStock.removeChildren();
                                var var112: Int;
                                var112 = 0;
                                var inventoryItems: Array<Dynamic>;
                                inventoryItems = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.inventory.items;
                                while (true) {
                                    if (var112 >= inventoryItems.length) {
                                        break;
                                    }
                                    var var118: tool.InventItem;
                                    var118 = inventoryItems[var112];
                                    var112++;
                                    if (!var118.hasTag("Key")) {
                                        var kind3: tool.InventItemKind;
                                        kind3 = var118.kind;
                                        switch (kind3) {
                                            case Weapon(enumParam362):
                                                var12 = enumParam362;
                                            case Active(enumParam363):
                                                var12 = enumParam363;
                                            case Talisman(enumParam364):
                                                var12 = enumParam364;
                                            case BagItem(enumParam365):
                                                var12 = enumParam365;
                                            case __D_Passive:
                                                var12 = null;
                                            case Consumable(enumParam366):
                                                var12 = enumParam366;
                                            case PreciousLoot(enumParam367):
                                                var12 = enumParam367;
                                            case Meta(enumParam368):
                                                var12 = enumParam368;
                                            case Perk(enumParam369):
                                                var12 = enumParam369;
                                            case Skin(enumParam370):
                                                var12 = enumParam370;
                                            case Head(enumParam371):
                                                var12 = enumParam371;
                                            case Aspect(enumParam372):
                                                var12 = enumParam372;
                                            case BossRushStatueUnlock(enumParam373):
                                                var12 = enumParam373;
                                        }
                                        var31 = var12 == "QuarterUp";
                                    } else {
                                        var31 = true;
                                    }
                                    if (var31) {
                                        kind5 = var118.kind;
                                        switch (kind5) {
                                            case Weapon(enumParam374):
                                                var12 = enumParam374;
                                            case Active(enumParam375):
                                                var12 = enumParam375;
                                            case Talisman(enumParam376):
                                                var12 = enumParam376;
                                            case BagItem(enumParam377):
                                                var12 = enumParam377;
                                            case __D_Passive:
                                                var12 = null;
                                            case Consumable(enumParam378):
                                                var12 = enumParam378;
                                            case PreciousLoot(enumParam379):
                                                var12 = enumParam379;
                                            case Meta(enumParam380):
                                                var12 = enumParam380;
                                            case Perk(enumParam381):
                                                var12 = enumParam381;
                                            case Skin(enumParam382):
                                                var12 = enumParam382;
                                            case Head(enumParam383):
                                                var12 = enumParam383;
                                            case Aspect(enumParam384):
                                                var12 = enumParam384;
                                            case BossRushStatueUnlock(enumParam385):
                                                var12 = enumParam385;
                                        }
                                        Icon.createItemIcon(var12, (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).keyStock);
                                    }
                                }
                            }
                    }
                case Perk(_):
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).perkStock.removeChildren();
                    var225 = 0;
                    inventoryItems3 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.inventory.items;
                    while (true) {
                        if (var225 >= inventoryItems3.length) {
                            break;
                        }
                        var233 = inventoryItems3[var225];
                        var225++;
                        if (var233._itemData == null) {
                            dataItem = Data.item;
                            kind8 = var233.kind;
                            switch (kind8) {
                                case Weapon(var238):
                                    var35 = var238;
                                    var13 = var238;
                                case Active(var239):
                                    var35 = var239;
                                    var13 = var239;
                                case Talisman(var240):
                                    var35 = var240;
                                    var13 = var240;
                                case BagItem(var241):
                                    var35 = var241;
                                    var13 = var241;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(var243):
                                    var35 = var243;
                                    var13 = var243;
                                case PreciousLoot(var244):
                                    var35 = var244;
                                    var13 = var244;
                                case Meta(var245):
                                    var35 = var245;
                                    var13 = var245;
                                case Perk(var246):
                                    var35 = var246;
                                    var13 = var246;
                                case Skin(var247):
                                    var35 = var247;
                                    var13 = var247;
                                case Head(var248):
                                    var35 = var248;
                                    var13 = var248;
                                case Aspect(var249):
                                    var35 = var249;
                                    var13 = var249;
                                case BossRushStatueUnlock(var250):
                                    var35 = var250;
                                    var13 = var250;
                            }
                            var233._itemData = dataItem.byId.get(var13);
                        }
                        if (var233._itemData.group == 12) {
                            kind9 = var233.kind;
                            switch (kind9) {
                                case Weapon(var258):
                                    var35 = var258;
                                    var13 = var258;
                                case Active(var259):
                                    var35 = var259;
                                    var13 = var259;
                                case Talisman(var260):
                                    var35 = var260;
                                    var13 = var260;
                                case BagItem(var261):
                                    var35 = var261;
                                    var13 = var261;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(var263):
                                    var35 = var263;
                                    var13 = var263;
                                case PreciousLoot(var264):
                                    var35 = var264;
                                    var13 = var264;
                                case Meta(var265):
                                    var35 = var265;
                                    var13 = var265;
                                case Perk(var266):
                                    var35 = var266;
                                    var13 = var266;
                                case Skin(var267):
                                    var35 = var267;
                                    var13 = var267;
                                case Head(var268):
                                    var35 = var268;
                                    var13 = var268;
                                case Aspect(var269):
                                    var35 = var269;
                                    var13 = var269;
                                case BossRushStatueUnlock(var270):
                                    var35 = var270;
                                    var13 = var270;
                            }
                            createItemIcon2 = Icon.createItemIcon(var13, (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).perkStock);
                            if ((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game != null) {
                                game2 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game;
                                if (game2.hero != null) {
                                    gameHero = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero;
                                    if (!gameHero.destroyed) {
                                        kind4 = var233.kind;
                                        switch (kind4) {
                                            case Weapon(enumParam410):
                                                var35 = enumParam410;
                                            case Active(enumParam411):
                                                var35 = enumParam411;
                                            case Talisman(enumParam412):
                                                var35 = enumParam412;
                                            case BagItem(enumParam413):
                                                var35 = enumParam413;
                                            case __D_Passive:
                                                var35 = null;
                                            case Consumable(enumParam414):
                                                var35 = enumParam414;
                                            case PreciousLoot(enumParam415):
                                                var35 = enumParam415;
                                            case Meta(enumParam416):
                                                var35 = enumParam416;
                                            case Perk(enumParam417):
                                                var35 = enumParam417;
                                            case Skin(enumParam418):
                                                var35 = enumParam418;
                                            case Head(enumParam419):
                                                var35 = enumParam419;
                                            case Aspect(enumParam420):
                                                var35 = enumParam420;
                                            case BossRushStatueUnlock(enumParam421):
                                                var35 = enumParam421;
                                        }
                                        var300 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.hasPerkCooldownFor(null, var35);
                                    } else {
                                        var300 = false;
                                    }
                                } else {
                                    var300 = false;
                                }
                            } else {
                                var300 = false;
                            }
                            if (var300) {
                                var37 = 0.25;
                            } else {
                                var37 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).get_maxAlpha();
                            }
                            createItemIcon2.alpha = var37;
                        }
                    }
                    perkStock3 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).perkStock;
                    perkStock2 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).perkStock;
                    if ((switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.inventory.hasPerk()) {
                        var38 = 24;
                    } else {
                        var38 = 0;
                    }
                    perkStock3.set_minWidth(perkStock2.set_minHeight(var38));
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).updateLifeSize(null);
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).onResize();
                case Aspect(_):
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).aspectStock.removeChildren();
                    var319 = 0;
                    inventoryItems4 = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.inventory.items;
                    while (true) {
                        if (var319 >= inventoryItems4.length) {
                            break;
                        }
                        var327 = inventoryItems4[var319];
                        var319++;
                        if (var327._itemData == null) {
                            dataItem2 = Data.item;
                            kind10 = var327.kind;
                            switch (kind10) {
                                case Weapon(enumParam422):
                                    var13 = enumParam422;
                                case Active(enumParam423):
                                    var13 = enumParam423;
                                case Talisman(enumParam424):
                                    var13 = enumParam424;
                                case BagItem(enumParam425):
                                    var13 = enumParam425;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam426):
                                    var13 = enumParam426;
                                case PreciousLoot(enumParam427):
                                    var13 = enumParam427;
                                case Meta(enumParam428):
                                    var13 = enumParam428;
                                case Perk(enumParam429):
                                    var13 = enumParam429;
                                case Skin(enumParam430):
                                    var13 = enumParam430;
                                case Head(enumParam431):
                                    var13 = enumParam431;
                                case Aspect(enumParam432):
                                    var13 = enumParam432;
                                case BossRushStatueUnlock(enumParam433):
                                    var13 = enumParam433;
                            }
                            var327._itemData = dataItem2.byId.get(var13);
                        }
                        if (var327._itemData.group == 15) {
                            kind11 = var327.kind;
                            switch (kind11) {
                                case Weapon(enumParam434):
                                    var13 = enumParam434;
                                case Active(enumParam435):
                                    var13 = enumParam435;
                                case Talisman(enumParam436):
                                    var13 = enumParam436;
                                case BagItem(enumParam437):
                                    var13 = enumParam437;
                                case __D_Passive:
                                    var13 = null;
                                case Consumable(enumParam438):
                                    var13 = enumParam438;
                                case PreciousLoot(enumParam439):
                                    var13 = enumParam439;
                                case Meta(enumParam440):
                                    var13 = enumParam440;
                                case Perk(enumParam441):
                                    var13 = enumParam441;
                                case Skin(enumParam442):
                                    var13 = enumParam442;
                                case Head(enumParam443):
                                    var13 = enumParam443;
                                case Aspect(enumParam444):
                                    var13 = enumParam444;
                                case BossRushStatueUnlock(enumParam445):
                                    var13 = enumParam445;
                            }
                            Icon.createItemIcon(var13, (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).aspectStock);
                        }
                    }
                    (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).updateLifeSize(null);
                default:
            }
            if ((switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }) != null && (switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }).parent != null) {
                (switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }).parent.removeChild((switch (item) { case __ClosureCtx_24051.Ctx(_, __param, _, _): __param; }));
            }
        }
        (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).heroLifeBar.unfreeze(null);
    }
}
