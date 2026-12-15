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
        var var103: Float;
        var var148: Null<Int>;
        var var76: Float;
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
        if (ui.Console.ME.flags.exists(ui.Console.HIDE_UI)) {
            var103 = 0.0;
        } else {
            var103 = this.alpha;
        }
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
        var perkStock2: h2d.Flow = this.perkStock;
        var perkStock3: h2d.Flow = this.perkStock;
        if (game.hero.inventory.hasPerk()) {
            var148 = 24;
        } else {
            var148 = 0;
        }
        perkStock2.set_minWidth(perkStock3.set_minHeight(var148));
        this.initLeftFlowT();
        this.topRightFlow = new h2d.Flow(this.root);
        this.topRightFlow.set_isVertical(true);
        this.topRightFlow.set_verticalAlign(h2d.FlowAlign.Top);
        this.topRightFlow.set_horizontalAlign(h2d.FlowAlign.Right);
        var topRightFlow2: h2d.Flow = this.topRightFlow;
        var v02: Null<Float> = (cast Data.gui.byId.get("hud_ccPaddingTop") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccPaddingTop";
        }
        topRightFlow2.set_paddingTop(Std.int(this.get_pixelScale() * cast(v02, Float)));
        var topRightFlow3: h2d.Flow = this.topRightFlow;
        var v03: Null<Float> = (cast Data.gui.byId.get("hud_ccPaddingRight") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccPaddingRight";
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
        var v04: Null<Float> = (cast Data.gui.byId.get("hud_ccTextsOverlap") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_ccTextsOverlap";
        }
        comboCount2.set_verticalSpacing(-Std.int(this.get_pixelScale() * cast(v04, Float)));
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
        this.gameTime = new Text(this.aboveMapFlow, true, null, null, null, null);
        this.gameTime.set_textAlign(h2d.Align.Right);
        this.bossCellCount = new Count(Assets.fx.getTile("bossCellHud", 0, (null : libs.heaps.slib.TileFlipMode)), null);
        this.bossCellCount.text.set_textColor(16412813);
        var bossCellCount3: Count = this.bossCellCount;
        var var260: Float = bossCellCount3.widTile * bossCellCount3.icon.scaleX;
        var text3: Text = bossCellCount3.text;
        var var274: Int = Std.int(var260 + Std.int(text3.get_textWidth() * text3.scaleX) + Std.int(3.0 * bossCellCount3.get_pixelScale()));
        var bossCellCount2: Count = this.bossCellCount;
        var var280: Float = bossCellCount2.icon.tile.height * bossCellCount2.icon.scaleY;
        var text2: Text = bossCellCount2.text;
        var var285: Float = Std.int(text2.get_textHeight() * text2.scaleY);
        if (var285 < var280) {
            var76 = var280;
        } else {
            var76 = var285;
        }
        this.bossCellBG = UIBox.drawBoxHud(var274, Std.int(var76), 2, 2, null);
        var v05: Null<Float> = (cast Data.gui.byId.get("hud_minimapOpacity") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_minimapOpacity";
        }
        this.bossCellBG.alpha = cast(v05, Float);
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
        this.curSeed = new Text(this.rightFlowR, null, null, null, null, null);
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
        this.moneyCount = new Count(Assets.fx.getTile("iconGold", 0, (null : libs.heaps.slib.TileFlipMode)), this.moneyFlowL);
        var moneyCount2: Count = this.moneyCount;
        var get5: Int = cast(Text.COLORS.get("GO"), Int);
        moneyCount2.text.set_textColor(get5);
        this.goldCombo = new Count(Assets.fx.getTile("goldSpeedTime", 0, (null : libs.heaps.slib.TileFlipMode)), this.moneyFlowL);
        var goldCombo2: Count = this.goldCombo;
        goldCombo2.posChanged = true;
        goldCombo2.scaleX *= 0.75;
        goldCombo2.posChanged = true;
        goldCombo2.scaleY *= 0.75;
        var goldCombo3: Count = this.goldCombo;
        var get6: Int = cast(Text.COLORS.get("LE"), Int);
        goldCombo3.text.set_textColor(get6);
        this.debtCount = new Count(Assets.fx.getTile("deficit", 0, (null : libs.heaps.slib.TileFlipMode)), this.rightFlowL);
        var debtCount2: Count = this.debtCount;
        var get7: Int = cast(Text.COLORS.get("LO"), Int);
        debtCount2.text.set_textColor(get7);
        this.cellsCount = new Count(Assets.fx.getTile("iconCell", 0, (null : libs.heaps.slib.TileFlipMode)), this.rightFlowL);
        var cellsCount2: Count = this.cellsCount;
        var get8: Int = cast(Text.COLORS.get("CE"), Int);
        cellsCount2.text.set_textColor(get8);
        this.killCount = new Count(Assets.fx.getTile("iconPerfect0", 0, (null : libs.heaps.slib.TileFlipMode)), this.rightFlowL);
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
        var skillWeapon: Skill;
        var skillPower: Skill;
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
        var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack", 0, (null : libs.heaps.slib.TileFlipMode));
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
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var gameUser: User;
        var userStats2: UserStats;
        var anchoredDeltaT: Null<Float>;
        var gameUser2: User;
        var userStats3: UserStats;
        var levelTDelta: Null<Float>;
        var parentFlow: h2d.Flow;
        var var109: Int;
        var dataGui: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get2: Dynamic;
        var v02: Null<Float>;
        var maxWidth: Null<Int>;
        var dataGui2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get3: Dynamic;
        var v03: Null<Float>;
        var pixelScale: Float;
        var var47: Float;
        var var131: Int;
        var textF1: h2d.Flow;
        var var141: Int;
        var dataGui3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var get4: Dynamic;
        var v05: Null<Float>;
        var maxWidth2: Null<Int>;
        var dataGui4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var get5: Dynamic;
        var v04: Null<Float>;
        var t: Text;
        var var175: Int;
        var textDelta: h2d.Flow;
        var var186: Int;
        var dataGui5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId7: haxe.ds.StringMap<Dynamic>;
        var get6: Dynamic;
        var v06: Null<Float>;
        var var60: Float;
        var maxWidth3: Null<Int>;
        var dataGui6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId8: haxe.ds.StringMap<Dynamic>;
        var get7: Dynamic;
        var v07: Null<Float>;
        var tTimeDelta: Text;
        var var220: String;
        var var61: Float;
        var sprTime2: String;
        var textF2: h2d.Flow;
        var var241: Int;
        var dataGui7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId9: haxe.ds.StringMap<Dynamic>;
        var get8: Dynamic;
        var v08: Null<Float>;
        var maxWidth4: Null<Int>;
        var dataGui8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId10: haxe.ds.StringMap<Dynamic>;
        var get9: Dynamic;
        var v09: Null<Float>;
        var tTime: Text;
        var var303: Int;
        var var322: Int;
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
                dataLevel = Data.level;
                byId2 = dataLevel.byId;
                lvl = dataLevel.byId.get(time.id);
                if (lvl.group == 0) {
                    gameUser = this.game.user;
                    userStats2 = gameUser.userStats;
                    anchoredDeltaT = gameUser.userStats.speedrunData.getAnchoredLevelDelta(time.id);
                    gameUser2 = this.game.user;
                    userStats3 = gameUser2.userStats;
                    levelTDelta = gameUser2.userStats.speedrunData.getLevelDelta(time.id);
                    parentFlow = new h2d.Flow(this.speedrunTimer);
                    parentFlow.set_isVertical(false);
                    parentFlow.set_horizontalAlign(h2d.FlowAlign.Left);
                    parentFlow.set_verticalAlign(h2d.FlowAlign.Middle);
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        var109 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var109 = hxd.Window.getInstance().get_width();
                    }
                    dataGui = Data.gui;
                    byId3 = dataGui.byId;
                    get2 = dataGui.byId.get("shp_levelParentFlowWidth");
                    v02 = (cast get2 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v02 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelParentFlowWidth";
                    }
                    maxWidth = parentFlow.set_maxWidth(Std.int(var109 * cast(v02, Float)));
                    parentFlow.set_minWidth(maxWidth);
                    dataGui2 = Data.gui;
                    byId4 = dataGui2.byId;
                    get3 = dataGui2.byId.get("shp_levelParentFlowVPad");
                    v03 = (cast get3 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v03 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelParentFlowVPad";
                    }
                    pixelScale = this.get_pixelScale();
                    var47 = cast(v03, Float);
                    var131 = Std.int(pixelScale * var47);
                    parentFlow.set_paddingTop(var131);
                    parentFlow.set_paddingBottom(var131);
                    textF1 = new h2d.Flow(parentFlow);
                    textF1.set_isVertical(false);
                    textF1.set_horizontalAlign(h2d.FlowAlign.Left);
                    textF1.set_verticalAlign(h2d.FlowAlign.Middle);
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        var141 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var141 = hxd.Window.getInstance().get_width();
                    }
                    dataGui3 = Data.gui;
                    byId5 = dataGui3.byId;
                    get4 = dataGui3.byId.get("shp_levelNameWidth");
                    v05 = (cast get4 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v05 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelNameWidth";
                    }
                    var47 = cast(v05, Float);
                    maxWidth2 = textF1.set_maxWidth(Std.int(var141 * var47));
                    textF1.set_minWidth(maxWidth2);
                    dataGui4 = Data.gui;
                    byId6 = dataGui4.byId;
                    get5 = dataGui4.byId.get("shp_levelNameTextSize");
                    v04 = (cast get5 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v04 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelNameTextSize";
                    }
                    var47 = cast(v04, Float);
                    t = new Text(textF1, null, null, var47, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
                    t.set_text(Lang.t.get(lvl.name, null) + "\t\t");
                    if (i % 2 == 0) {
                        var175 = Cdb.getGUIColor("shp_levelColorEven");
                    } else {
                        var175 = Cdb.getGUIColor("shp_levelColorOdd");
                    }
                    t.set_textColor(var175);
                    textDelta = new h2d.Flow(parentFlow);
                    textDelta.set_isVertical(false);
                    textDelta.set_horizontalAlign(h2d.FlowAlign.Left);
                    textDelta.set_verticalAlign(h2d.FlowAlign.Middle);
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        var186 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var186 = hxd.Window.getInstance().get_width();
                    }
                    dataGui5 = Data.gui;
                    byId7 = dataGui5.byId;
                    get6 = dataGui5.byId.get("shp_levelDeltaTWidth");
                    v06 = (cast get6 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v06 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelDeltaTWidth";
                    }
                    var60 = cast(v06, Float);
                    maxWidth3 = textDelta.set_maxWidth(Std.int(var186 * var60));
                    textDelta.set_minWidth(maxWidth3);
                    dataGui6 = Data.gui;
                    byId8 = dataGui6.byId;
                    get7 = dataGui6.byId.get("shp_levelDeltaTTextSize");
                    v07 = (cast get7 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v07 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelDeltaTTextSize";
                    }
                    var60 = cast(v07, Float);
                    tTimeDelta = new Text(textDelta, null, null, var60, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
                    if (anchoredDeltaT != null && anchoredDeltaT != (cast 0)) {
                        var220 = (cast(anchoredDeltaT, Float) >= 0.0 ? "+ " : "- ");
                        var61 = cast(anchoredDeltaT, Float);
                        var61 = Math.abs(var61);
                        sprTime2 = Lang.sprTime(var61, true, false);
                        tTimeDelta.set_text(var220 + sprTime2);
                        var61 = cast(anchoredDeltaT, Float);
                        if (var61 < 0.0) {
                            tTimeDelta.set_textColor(Cdb.getGUIColor("shp_goodTimeTextColor"));
                        } else {
                            tTimeDelta.set_textColor(Cdb.getGUIColor("shp_badTimeTextColor"));
                        }
                    } else {
                        tTimeDelta.set_text("---");
                    }
                    textF2 = new h2d.Flow(parentFlow);
                    textF2.set_isVertical(false);
                    textF2.set_horizontalAlign(h2d.FlowAlign.Right);
                    textF2.set_verticalAlign(h2d.FlowAlign.Middle);
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        var241 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var241 = hxd.Window.getInstance().get_width();
                    }
                    dataGui7 = Data.gui;
                    byId9 = dataGui7.byId;
                    get8 = dataGui7.byId.get("shp_levelTimeWidth");
                    v08 = (cast get8 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v08 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelTimeWidth";
                    }
                    var61 = cast(v08, Float);
                    maxWidth4 = textF2.set_maxWidth(Std.int(var241 * var61));
                    textF2.set_minWidth(maxWidth4);
                    dataGui8 = Data.gui;
                    byId10 = dataGui8.byId;
                    get9 = dataGui8.byId.get("shp_levelTimeTextSize");
                    v09 = (cast get9 : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                    if (v09 == null) {
                        throw "Castle - GUI : there is no float value for " + "shp_levelTimeTextSize";
                    }
                    var61 = cast(v09, Float);
                    tTime = new Text(textF2, null, null, var61, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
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
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var303 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var303 = hxd.Window.getInstance().get_width();
                }
                timeFlowP.set_minWidth(timeFlowP.set_maxWidth(Std.int(var303 * 0.17)));
                timeFlowP.set_paddingTop(Std.int(this.get_pixelScale() * 2.0));
            } else {
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var322 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var322 = hxd.Window.getInstance().get_width();
                }
                timeFlowP.set_minWidth(Std.int(var322 * 0.09));
            }
            this.speedrunLastTime = new Text(timeFlowP, true, null, null, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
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
        var var8: HSpriteBatch;
        var ppool2: ParticlePool = this.ppool;
        if (cast(back, Bool)) {
            var8 = this.pbatchBack;
        } else {
            var8 = this.pbatchFront;
        }
        return ppool2.alloc(var8, new tool.FxTileCache.FxTile(null, t), cast(x, Float), cast(y, Float), false, null, null);
    }

    public function hide(instant: Null<Bool> = false): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        this.tw.completeAll();
        this.isHidden = true;
        if (cast(instant, Bool)) {
            this.alpha = 0.0;
        } else {
            var tw2: Tweenie = this.tw;
            var var7: (Void -> Dynamic) = () -> this.alpha;
            if (var7 == null) {
                var8 = null;
            } else {
                var8 = () -> cast(var7(), Float);
            }
            var var9: ((Dynamic) -> Void) = (_setV) -> this.alpha = cast(_setV, Float);
            var10 = var9;
            var _tween: Tween = tw2.create_(var8, var10, null, 0.0, TType.TEaseOut, 250.0);
        }
    }

    public function hideRight(instant: Null<Bool> = false): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var23: (Void -> Float);
        var var25: ((Float) -> Void);
        this.tw.completeAll();
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.rightFlow.alpha;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.rightFlow.alpha = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = tw2.create_(var7, var9, null, 0.0, TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
        var tw3: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> this.topRightFlow.alpha;
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> this.topRightFlow.alpha = cast(_setV, Float);
        var25 = var24;
        _tween = tw3.create_(var23, var25, null, 0.0, TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
    }

    public function showCanBeEquippedHighlightFor(item: tool.InventItem): Void {
        var var9: String = "";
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
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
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
            var var64: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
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
        var var14: Skill;
        var var28: hl.NativeArray<h2d.Tile>;
        var var39: Skill;
        var var44: hl.NativeArray<h2d.Tile>;
        var inv: tool.Inventory = hero.inventory;
        var skillWeaponsLength: Int = this.skillWeapons.length;
        for (i in 0...skillWeaponsLength) {
            if (inv.getEquippedWeaponOn(i) != null && inv.getEquippedWeaponOn(i).isAffectedByTier(hero, tier)) {
                var14 = this.skillWeapons[i];
                var28 = new hl.NativeArray<h2d.Tile>(1);
                var28[0] = Assets.gameElements.getTile("buffLow", 0, (null : libs.heaps.slib.TileFlipMode));
                var14.showBuff(cast hl.types.ArrayObj.alloc(var28));
            }
        }
        var skillPowersLength: Int = this.skillPowers.length;
        for (i in 0...skillPowersLength) {
            if (inv.getActiveOn(i) != null && inv.getActiveOn(i).isAffectedByTier(hero, tier)) {
                var39 = this.skillPowers[i];
                var44 = new hl.NativeArray<h2d.Tile>(1);
                var44[0] = Assets.gameElements.getTile("buffLow", 0, (null : libs.heaps.slib.TileFlipMode));
                var39.showBuff(cast hl.types.ArrayObj.alloc(var44));
            }
        }
        if (inv.getBackpackWeapon() != null && inv.getBackpackWeapon().isAffectedByTier(hero, tier)) {
            var skillBackpack2: Skill = this.skillBackpack;
            var var61: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(1);
            var61[0] = Assets.gameElements.getTile("buffLow", 0, (null : libs.heaps.slib.TileFlipMode));
            skillBackpack2.showBuff(cast hl.types.ArrayObj.alloc(var61));
        }
        if (Const.hasLifeUpgradeAtTier(tier, hero.getTierValueFromTierId(tier))) {
            var heroLifeBar2: LifeBar = this.heroLifeBar;
            var var76: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(1);
            var76[0] = Assets.gameElements.getTile("buffLow", 0, (null : libs.heaps.slib.TileFlipMode));
            heroLifeBar2.showBuff(cast hl.types.ArrayObj.alloc(var76));
        }
    }

    public function hideBuffs(): Void {
        for (skill in this.skills) {
            skill.hideBuff();
        }
        this.heroLifeBar.hideBuff();
    }

    public function hideRightAndPerks(instant: Null<Bool> = false): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        var var40: (Void -> Float);
        var var42: ((Float) -> Void);
        var var51: (Void -> Float);
        var var53: ((Float) -> Void);
        this.tw.completeAll();
        if (cast(instant, Bool)) {
            this.rightFlow.alpha = 0.0;
            this.topRightFlow.alpha = 0.0;
            this.perkStock.alpha = 0.0;
        } else {
            var tw2: Tweenie = this.tw;
            var var8: (Void -> Dynamic) = () -> this.rightFlow.alpha;
            if (var8 == null) {
                var9 = null;
            } else {
                var9 = () -> cast(var8(), Float);
            }
            var var10: ((Dynamic) -> Void) = (_setV) -> this.rightFlow.alpha = cast(_setV, Float);
            var11 = var10;
            var _tween: Tween = tw2.create_(var9, var11, null, 0.0, TType.TEaseOut, 250.0);
            var tw3: Tweenie = this.tw;
            var var28: (Void -> Dynamic) = () -> this.topRightFlow.alpha;
            if (var28 == null) {
                var29 = null;
            } else {
                var29 = () -> cast(var28(), Float);
            }
            var var30: ((Dynamic) -> Void) = (_setV) -> this.topRightFlow.alpha = cast(_setV, Float);
            var31 = var30;
            _tween = tw3.create_(var29, var31, null, 0.0, TType.TEaseOut, 250.0);
            var tw4: Tweenie = this.tw;
            var var39: (Void -> Dynamic) = () -> this.perkStock.alpha;
            if (var39 == null) {
                var40 = null;
            } else {
                var40 = () -> cast(var39(), Float);
            }
            var var41: ((Dynamic) -> Void) = (_setV) -> this.perkStock.alpha = cast(_setV, Float);
            var42 = var41;
            _tween = tw4.create_(var40, var42, null, 0.0, TType.TEaseOut, 250.0);
            var tw5: Tweenie = this.tw;
            var var50: (Void -> Dynamic) = () -> this.aspectStock.alpha;
            if (var50 == null) {
                var51 = null;
            } else {
                var51 = () -> cast(var50(), Float);
            }
            var var52: ((Dynamic) -> Void) = (_setV) -> this.aspectStock.alpha = cast(_setV, Float);
            var53 = var52;
            _tween = tw5.create_(var51, var53, null, 0.0, TType.TEaseOut, 250.0);
        }
    }

    public function hideScore(instant: Null<Bool> = false): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        this.tw.completeAll();
        if (cast(instant, Bool)) {
            this.scoringInfo.root.alpha = 0.0;
        } else {
            var tw2: Tweenie = this.tw;
            var var9: (Void -> Dynamic) = () -> this.scoringInfo.root.alpha;
            if (var9 == null) {
                var10 = null;
            } else {
                var10 = () -> cast(var9(), Float);
            }
            var var11: ((Dynamic) -> Void) = (_setV) -> this.scoringInfo.root.alpha = cast(_setV, Float);
            var12 = var11;
            var _tween: Tween = tw2.create_(var10, var12, null, 0.0, TType.TEaseOut, 250.0);
        }
    }

    public function show(instant: Null<Bool> = false): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        this.tw.completeAll();
        this.isHidden = false;
        if (cast(instant, Bool)) {
            this.alpha = this.get_maxAlpha();
        } else {
            var tw2: Tweenie = this.tw;
            var var7: (Void -> Dynamic) = () -> this.alpha;
            if (var7 == null) {
                var8 = null;
            } else {
                var8 = () -> cast(var7(), Float);
            }
            var var9: ((Dynamic) -> Void) = (_setV) -> this.alpha = cast(_setV, Float);
            var10 = var9;
            var _tween: Tween = tw2.create_(var8, var10, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
        }
    }

    public function showRight(instant: Null<Bool> = false): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var23: (Void -> Float);
        var var25: ((Float) -> Void);
        this.tw.completeAll();
        var tw2: Tweenie = this.tw;
        var var6: (Void -> Dynamic) = () -> this.rightFlow.alpha;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (_setV) -> this.rightFlow.alpha = cast(_setV, Float);
        var9 = var8;
        var _tween: Tween = tw2.create_(var7, var9, null, this.get_maxAlpha(), TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
        var tw3: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> this.topRightFlow.alpha;
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> this.topRightFlow.alpha = cast(_setV, Float);
        var25 = var24;
        _tween = tw3.create_(var23, var25, null, this.get_maxAlpha(), TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
    }

    public function showRightAndPerks(instant: Null<Bool> = false): Void {
        var var9: (Void -> Float);
        var var11: ((Float) -> Void);
        var var29: (Void -> Float);
        var var31: ((Float) -> Void);
        var var40: (Void -> Float);
        var var42: ((Float) -> Void);
        var var51: (Void -> Float);
        var var53: ((Float) -> Void);
        this.tw.completeAll();
        if (cast(instant, Bool)) {
            this.rightFlow.alpha = this.get_maxAlpha();
            this.topRightFlow.alpha = this.get_maxAlpha();
            this.perkStock.alpha = this.get_maxAlpha();
        } else {
            var tw2: Tweenie = this.tw;
            var var8: (Void -> Dynamic) = () -> this.perkStock.alpha;
            if (var8 == null) {
                var9 = null;
            } else {
                var9 = () -> cast(var8(), Float);
            }
            var var10: ((Dynamic) -> Void) = (_setV) -> this.perkStock.alpha = cast(_setV, Float);
            var11 = var10;
            var _tween: Tween = tw2.create_(var9, var11, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
            var tw3: Tweenie = this.tw;
            var var28: (Void -> Dynamic) = () -> this.rightFlow.alpha;
            if (var28 == null) {
                var29 = null;
            } else {
                var29 = () -> cast(var28(), Float);
            }
            var var30: ((Dynamic) -> Void) = (_setV) -> this.rightFlow.alpha = cast(_setV, Float);
            var31 = var30;
            _tween = tw3.create_(var29, var31, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
            var tw4: Tweenie = this.tw;
            var var39: (Void -> Dynamic) = () -> this.topRightFlow.alpha;
            if (var39 == null) {
                var40 = null;
            } else {
                var40 = () -> cast(var39(), Float);
            }
            var var41: ((Dynamic) -> Void) = (_setV) -> this.topRightFlow.alpha = cast(_setV, Float);
            var42 = var41;
            _tween = tw4.create_(var40, var42, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
            var tw5: Tweenie = this.tw;
            var var50: (Void -> Dynamic) = () -> this.aspectStock.alpha;
            if (var50 == null) {
                var51 = null;
            } else {
                var51 = () -> cast(var50(), Float);
            }
            var var52: ((Dynamic) -> Void) = (_setV) -> this.aspectStock.alpha = cast(_setV, Float);
            var53 = var52;
            _tween = tw5.create_(var51, var53, null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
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
        var life: Int;
        this.currentBoss = e;
        if (this.currentBoss != null) {
            life = e.life;
        } else {
            life = 0;
        }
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
        var currentBoss2: en.Mob;
        var var19: Bool;
        if (!force) {
            if (this.currentBoss != null) {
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
        var maxLife: Null<Float>;
        var b: Int = this.leftFlowT.get_outerWidth();
        var tierBar2: TierBar = this.tierBar;
        var startX: Int = Std.int(Math.round(tierBar2.widAsk * tierBar2.get_pixelScale()) * 3 + Std.int(2.0 * tierBar2.get_pixelScale()) * 2) + this.leftFlowB.getProperties(this.heroLifeBar).offsetX;
        var widDiv: Float = 1.0;
        if (Main.ME.options.hudSize > 1.0) {
            widDiv = 1.0 + (Main.ME.options.hudSize - 1.0) * 2.0;
        }
        var minWid: Int = Math.round(Std.int(this.get_pixelScale() * 217.0) - startX);
        var maxWid: Int = Math.round(Std.int(this.get_pixelScale() * 350.0) / widDiv);
        if (overrideMaxLife == null) {
            maxLife = Const.scaleHeroLifeToTier(100.0, this.game.hero.inventory, this.tierBar.brutalityTier.value, this.tierBar.tacticTier.value, this.tierBar.survivalTier.value) / 100.0;
        } else {
            maxLife = overrideMaxLife;
        }
        var lq: Float = Math.log(cast(maxLife, Float)) / Math.log(10.0 + cast(maxLife, Float));
        this.heroLifeBar.setSize(Math.round((maxWid - minWid) * lq + minWid), Std.int(this.get_pixelScale() * 14.0));
    }

    public function updateSkillBgs(): Void {
        var iKind: tool.InventItemKind;
        var k: String;
        for (i in this.game.hero.inventory.items) {
            iKind = i.kind;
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
    }

    public function setHealings(cur: Int, max: Int): Void {
        var var13: h2d.Tile;
        var assetsUi: SpriteLib;
        var assetsUi2: SpriteLib;
        var var39: LibGroup;
        var var44: Int;
        var var18: Int;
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
            if (k == null) {
                var13 = null;
            } else {
                assetsUi = Assets.ui;
                assetsUi2 = Assets.ui;
                if (k == null || 0 < 0 || !assetsUi2.groups.exists(k) || (assetsUi2.groups.get(k) : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + k;
                }
                if (k == null) {
                    var39 = assetsUi2.currentGroup;
                } else {
                    var39 = assetsUi2.groups.get(k);
                }
                var44 = var39.frames.length - 1;
                if (cur < var44) {
                    var18 = cur;
                } else {
                    var18 = var44;
                }
                var13 = assetsUi.getTile(k, var18, (null : libs.heaps.slib.TileFlipMode));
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
        var iKind: tool.InventItemKind;
        var k: String;
        var kind3: tool.InventItemKind;
        var var54: Bool;
        var kind4: tool.InventItemKind;
        var var53: String = "";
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
            iKind = i.kind;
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
        var var33: String = "Bank";
        if (mapId == "Bank" && this.game.data.debt > 0) {
            this.setDebtCountVisibility();
        }
        this.cellsCount.setValue(hero.cells, false);
        var var139: Int = this.game.data.killCount;
        if (this.game.data.maxKillCount >= Std.int(Std.int(cast 60))) {
            this.killCount.setIcon(Assets.fx.getTile("iconPerfect60", 0, (null : libs.heaps.slib.TileFlipMode)));
            this.killCount.onResize();
        } else {
            if (this.game.data.maxKillCount >= Std.int(Std.int(cast 60) * 0.5)) {
                this.killCount.setIcon(Assets.fx.getTile("iconPerfect30", 0, (null : libs.heaps.slib.TileFlipMode)));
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
            if (!var183.hasTag("Key")) {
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
                if (var288) {
                    var289 = 0.25;
                } else {
                    var289 = this.get_maxAlpha();
                }
                createItemIcon2.alpha = var289;
            }
        }
        var perkStock3: h2d.Flow = this.perkStock;
        var perkStock2: h2d.Flow = this.perkStock;
        if (this.game.hero.inventory.hasPerk()) {
            var60 = 24;
        } else {
            var60 = 0;
        }
        perkStock3.set_minWidth(perkStock2.set_minHeight(var60));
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
        var var9: String = "";
        var k: String;
        var targetBounds: h2d.col.Bounds;
        var var287: (Void -> Float);
        var var71: ((Float) -> Void);
        var var291: (Void -> Float);
        var var293: ((Float) -> Void);
        var var302: (Void -> Float);
        var var304: ((Float) -> Void);
        var var315: (Void -> Float);
        var var317: ((Float) -> Void);
        var var328: (Void -> Float);
        var var330: ((Float) -> Void);
        var itemKind: tool.InventItemKind = item.kind;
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
        var size: Int = 0;
        var ptTo: h2d.col.Point = null;
        var targetSkill: Skill = Std.downcast(target, Skill);
        var targetFlow: h2d.Flow = Std.downcast(target, h2d.Flow);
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
        var var69: (Void -> Dynamic) = () -> icon.x;
        if (var69 == null) {
            var287 = null;
        } else {
            var287 = () -> cast(var69(), Float);
        }
        var var70: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.x = cast(_setV, Float);
    };
        var71 = var70;
        var _tween: Tween = tw2.create_(var287, var71, null, ptTo.x, TType.TEaseOut, 500.0);
        var t: Tween = _tween;
        var tw3: Tweenie = this.tw;
        var var290: (Void -> Dynamic) = () -> icon.y;
        if (var290 == null) {
            var291 = null;
        } else {
            var291 = () -> cast(var290(), Float);
        }
        var var292: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.y = cast(_setV, Float);
    };
        var293 = var292;
        var _tween1: Tween = tw3.create_(var291, var293, null, ptTo.y, TType.TEaseIn, 500.0);
        var tw4: Tweenie = this.tw;
        var var301: (Void -> Dynamic) = () -> icon.scaleX;
        if (var301 == null) {
            var302 = null;
        } else {
            var302 = () -> cast(var301(), Float);
        }
        var var303: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleX = cast(_setV, Float);
    };
        var304 = var303;
        _tween1 = tw4.create_(var302, var304, cast 2, 1.0, TType.TEaseIn, 500.0);
        var tw5: Tweenie = this.tw;
        var var314: (Void -> Dynamic) = () -> icon.scaleY;
        if (var314 == null) {
            var315 = null;
        } else {
            var315 = () -> cast(var314(), Float);
        }
        var var316: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleY = cast(_setV, Float);
    };
        var317 = var316;
        _tween1 = tw5.create_(var315, var317, cast 2, 1.0, TType.TEaseIn, 500.0);
        var tw6: Tweenie = this.tw;
        var var327: (Void -> Dynamic) = () -> icon.alpha;
        if (var327 == null) {
            var328 = null;
        } else {
            var328 = () -> cast(var327(), Float);
        }
        var var329: ((Dynamic) -> Void) = (_setV) -> icon.alpha = cast(_setV, Float);
        var330 = var329;
        _tween1 = tw6.create_(var328, var330, cast 0, 1.0, TType.TEaseIn, 200.0);
        _tween1.delayMs(50.0);
        this.heroLifeBar.freeze();
        _tween.onUpdate = (__anon_37006).bind(__ClosureCtx_24049.Ctx(item, icon, targetSkill, _tween, this));
        _tween.onEnd = (__anon_37007).bind(__ClosureCtx_24051.Ctx(item, icon, targetSkill, this));
    }

    public function toggleVisibilityLeftUI(b: Bool): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var _tween: Tween;
        var tw3: Tweenie;
        var var20: (Void -> Dynamic);
        var var21: (Void -> Float);
        var var22: ((Dynamic) -> Void);
        var var23: ((Float) -> Void);
        if (b && !this.leftUIIsSemiHidden) {
            this.leftUIIsSemiHidden = b;
            var tw2: Tweenie = this.tw;
            var var6: (Void -> Dynamic) = () -> this.leftFlow.alpha;
            if (var6 == null) {
                var7 = null;
            } else {
                var7 = () -> cast(var6(), Float);
            }
            var var8: ((Dynamic) -> Void) = (_setV) -> this.leftFlow.alpha = cast(_setV, Float);
            var9 = var8;
            _tween = Tweenie.inlineL357(tw2, var7, var9, null, this.get_maxAlpha() / 3.0, 200.0);
        } else {
            if (!b && this.leftUIIsSemiHidden) {
                this.leftUIIsSemiHidden = b;
                tw3 = this.tw;
                var20 = () -> this.leftFlow.alpha;
                if (var20 == null) {
                    var21 = null;
                } else {
                    var21 = () -> cast(var20(), Float);
                }
                var22 = (_setV) -> this.leftFlow.alpha = cast(_setV, Float);
                var23 = var22;
                _tween = Tweenie.inlineL357(tw3, var21, var23, null, this.get_maxAlpha(), 200.0);
            }
        }
    }

    public function toggleVisibilityRightUI(b: Bool): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var _tween: Tween;
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var tw4: Tweenie;
        var var34: (Void -> Dynamic);
        var var35: (Void -> Float);
        var var36: ((Dynamic) -> Void);
        var var37: ((Float) -> Void);
        var tw5: Tweenie;
        var var45: (Void -> Dynamic);
        var var46: (Void -> Float);
        var var47: ((Dynamic) -> Void);
        var var48: ((Float) -> Void);
        if (b && !this.rightUIIsSemiHidden) {
            this.rightUIIsSemiHidden = b;
            var tw2: Tweenie = this.tw;
            var var6: (Void -> Dynamic) = () -> this.rightFlow.alpha;
            if (var6 == null) {
                var7 = null;
            } else {
                var7 = () -> cast(var6(), Float);
            }
            var var8: ((Dynamic) -> Void) = (_setV) -> this.rightFlow.alpha = cast(_setV, Float);
            var9 = var8;
            _tween = Tweenie.inlineL357(tw2, var7, var9, null, this.get_maxAlpha() / 3.0, 200.0);
            var tw3: Tweenie = this.tw;
            var var20: (Void -> Dynamic) = () -> this.topRightFlow.alpha;
            if (var20 == null) {
                var21 = null;
            } else {
                var21 = () -> cast(var20(), Float);
            }
            var var22: ((Dynamic) -> Void) = (_setV) -> this.topRightFlow.alpha = cast(_setV, Float);
            var23 = var22;
            _tween = Tweenie.inlineL357(tw3, var21, var23, null, this.get_maxAlpha() / 3.0, 200.0);
        } else {
            if (!b && this.rightUIIsSemiHidden) {
                this.rightUIIsSemiHidden = b;
                tw4 = this.tw;
                var34 = () -> this.rightFlow.alpha;
                if (var34 == null) {
                    var35 = null;
                } else {
                    var35 = () -> cast(var34(), Float);
                }
                var36 = (_setV) -> this.rightFlow.alpha = cast(_setV, Float);
                var37 = var36;
                _tween = Tweenie.inlineL357(tw4, var35, var37, null, this.get_maxAlpha(), 200.0);
                tw5 = this.tw;
                var45 = () -> this.topRightFlow.alpha;
                if (var45 == null) {
                    var46 = null;
                } else {
                    var46 = () -> cast(var45(), Float);
                }
                var47 = (_setV) -> this.topRightFlow.alpha = cast(_setV, Float);
                var48 = var47;
                _tween = Tweenie.inlineL357(tw5, var46, var48, null, this.get_maxAlpha(), 200.0);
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
        var wid: Int;
        var hei: Int;
        var var39: Null<Int>;
        var var52: Float;
        var var60: h2d.Align;
        var var267: Int;
        var var69: h2d.Object<Dynamic>;
        var var502: Float;
        super.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            wid = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            wid = hxd.Window.getInstance().get_width();
        }
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            hei = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            hei = hxd.Window.getInstance().get_height();
        }
        var hmargin: Int = Math.ceil(wid * 0.025);
        var vmargin: Int = Math.ceil(hei * 0.025);
        this.leftFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 8.0));
        this.skillPotion.onResize();
        var skill: Skill = null;
        for (skill_it in this.skills) {
            skill = skill_it;
            skill.onResize();
        }
        this.leftFlowT.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        if (this.skillWeapons.length > 0) {
            var leftFlowT2: h2d.Flow = this.leftFlowT;
            var var110: Skill = this.skillWeapons[0];
            var var116: Int = Std.int(this.get_pixelScale() * 5.0);
            leftFlowT2.getProperties(var110).paddingLeft = var116;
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
        var aboveMapFlow2: h2d.Flow = this.aboveMapFlow;
        var aboveMapFlow3: h2d.Flow = this.aboveMapFlow;
        if (this.minimap != null) {
            var39 = this.minimap.get_outerWid();
        } else {
            var39 = 0;
        }
        aboveMapFlow2.set_minWidth(aboveMapFlow3.set_maxWidth(var39));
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
        if (var221 < var216) {
            var52 = var216;
        } else {
            var52 = var221;
        }
        bossCellBG4.onResize(var211, Std.int(var52));
        var bossCellBG2: UIBox = this.bossCellBG;
        var var228: Int = Std.int(bossCellBG2.padH * bossCellBG2.get_pixelScale());
        this.aboveMapFlow.getProperties(this.bossCellCount).paddingRight = var228;
        var bossCellBG3: UIBox = this.bossCellBG;
        this.aboveMapFlow.set_minHeight(bossCellBG3.hei + Std.int(bossCellBG3.padV * bossCellBG3.get_pixelScale()) * 2);
        this.gameTime.get_pixelScale = this.get_pixelScale;
        var gameTime2: Text = this.gameTime;
        if (this.bossCellCount.visible) {
            var60 = h2d.Align.Center;
        } else {
            var60 = h2d.Align.Right;
        }
        gameTime2.set_textAlign(var60);
        var gameTime3: Text = this.gameTime;
        var aboveMapFlowMinWidth: Null<Int> = this.aboveMapFlow.minWidth;
        if (this.bossCellCount.visible) {
            var bossCellCount4: Count = this.bossCellCount;
            var var255: Float = bossCellCount4.widTile * bossCellCount4.icon.scaleX;
            var text4: Text = bossCellCount4.text;
            var267 = Std.int(var255 + Std.int(text4.get_textWidth() * text4.scaleX) + Std.int(3.0 * bossCellCount4.get_pixelScale()));
        } else {
            var267 = 0;
        }
        gameTime3.maxWidthWanted = cast(aboveMapFlowMinWidth, Int) - var267;
        gameTime3.onResize();
        this.gameTime.set_visible(this.minimap != null);
        this.aboveMapFlow.getProperties(this.bossCellCount).horizontalAlign = null;
        this.aboveMapFlow.getProperties(this.gameTime).horizontalAlign = null;
        var aboveMapFlow4: h2d.Flow = this.aboveMapFlow;
        if (this.bossCellCount.visible) {
            var69 = this.bossCellCount;
        } else {
            var69 = this.gameTime;
        }
        aboveMapFlow4.getProperties(var69).horizontalAlign = h2d.FlowAlign.Right;
        this.aboveMapFlow.reflow();
        this.curSeed.get_pixelScale = this.get_pixelScale;
        this.curSeed.set_visible(this.shouldDisplaySeed());
        if (this.minimap != null) {
            var curSeed2: Text = this.curSeed;
            curSeed2.maxWidthWanted = this.minimap.get_outerWid();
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
        var leftFlow2: h2d.Flow = this.leftFlow;
        var outerHeight: Int = this.leftFlow.get_outerHeight();
        leftFlow2.posChanged = true;
        leftFlow2.x = hmargin;
        leftFlow2.posChanged = true;
        leftFlow2.y = hei - vmargin - outerHeight;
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
        var count: { var i: Int; @:optional var max: Null<Int>; } = null;
        var var16: Bool;
        super.update();
        this.ppool.update(this.tmod, null);
        for (skill in this.skills) {
            if (skill.getItem() != null) {
                count = skill.getItem().getCountdown();
                var16 = count != null;
            } else {
                var16 = false;
            }
            if (var16) {
                skill.setCount(count.i, count.max);
            } else {
                skill.disableCount();
            }
        }
    }

    public override function postUpdate(): Void {
        var var2: Float;
        var oldStateLife: Float;
        var var104: Float;
        var oldStateLife2: Float;
        var oldStateLife3: Float;
        var oldStateLife4: Float;
        var oldStateLife5: Float;
        var var36: Bool;
        var var151: Float;
        var var38: CdInst;
        var var172: CdInst;
        var gameTime2: Text;
        var var199: String;
        var bossCellBG4: UIBox;
        var outerWidth: Int;
        var bossCellBG2: UIBox;
        var var217: Float;
        var bossCellCountY: Float;
        var bossCellBG3: UIBox;
        var var226: Float;
        var var261: Bool;
        var var267: Float;
        var var270: CdInst;
        var var291: CdInst;
        var curSeed2: Text;
        var text2: String;
        var game2: pr.Game;
        var var334: String;
        var hero2: en.Hero;
        var var341: Bool;
        var hero3: en.Hero;
        var var71: Room;
        var var345: LevelMap;
        var var70: Bool;
        var hero4: en.Hero;
        var var352: Room;
        var var354: LevelMap;
        var var359: String;
        var globalSprY: Float;
        var tmpPoint3: h2d.col.Point;
        var globalSprX: Float;
        var globalSprY2: Float;
        var timeT: String;
        super.postUpdate();
        if (ui.Console.ME.flags.exists(ui.Console.HIDE_UI)) {
            var2 = 0.0;
        } else {
            var2 = this.alpha;
        }
        this.root.alpha = var2;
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
                oldStateLife = bossLifebar3.oldState.life;
                var104 = (bossLifebar3.curState.life - oldStateLife) * bossLifebar3.stateFade + oldStateLife;
                bossLifebar3.curState.life = life;
                bossLifebar3.updateContent();
                if (!bossLifebar3.isInit) {
                    oldStateLife2 = bossLifebar3.oldState.life;
                    if (var104 < (bossLifebar3.curState.life - oldStateLife2) * bossLifebar3.stateFade + oldStateLife2) {
                        oldStateLife3 = bossLifebar3.oldState.life;
                        bossLifebar3.onHeal(var104, (bossLifebar3.curState.life - oldStateLife3) * bossLifebar3.stateFade + oldStateLife3);
                    }
                    oldStateLife4 = bossLifebar3.oldState.life;
                    if ((bossLifebar3.curState.life - oldStateLife4) * bossLifebar3.stateFade + oldStateLife4 < var104) {
                        oldStateLife5 = bossLifebar3.oldState.life;
                        bossLifebar3.onDamage(var104, (bossLifebar3.curState.life - oldStateLife5) * bossLifebar3.stateFade + oldStateLife5);
                    }
                }
            }
        }
        var var140: Bool = this.game != null && this.game.hero != null && this.game.hero.getLifeRatio() <= 0.33;
        this.heroLifeBar.lowLife = var140;
        this.heroLifeBar.postUpdate();
        this.curSeed.set_visible(this.shouldDisplaySeed());
        if (this.gameTime.visible) {
            var cd2: Cooldown = this.cd;
            var var146: Float = 0.33 * this.cd.baseFps;
            if (cd2.fastCheck.exists(725614592)) {
                var36 = true;
            } else {
                var151 = Math.ffloor(var146 * 1000.0) / 1000.0;
                var38 = cd2._getCdObject(725614592);
                if (var38 == null || var151 >= var38.frames || !false) {
                    if (var151 <= 0.0) {
                        if (var38 != null) {
                            cd2.cdList.remove(var38);
                            var38.frames = 0.0;
                            var38.cb = null;
                            cd2.fastCheck.remove(var38.k);
                        }
                    } else {
                        cd2.fastCheck.set(725614592, true);
                        if (var38 != null) {
                            var38.frames = var151;
                        } else {
                            cd2.cdList.push(new CdInst(725614592, var151));
                        }
                    }
                    if (null != null) {
                        if (var151 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var172 = cd2._getCdObject(725614592);
                            if (var172 == null) {
                                throw 'cannot bind onComplete(${725614592}): cooldown ${725614592} isn\'t running';
                            }
                            var172.cb = null;
                        }
                    }
                }
                var36 = false;
            }
            if (!var36) {
                this.gameTime.set_textColor((this.game.isGameTimeRunning() ? 5460819 : 8228778));
                gameTime2 = this.gameTime;
                if (!this.game.isGameTimeRunning()) {
                    var199 = "[" + GetText.inlineL113(Lang.t, "Pause", null) + "]\n";
                } else {
                    var199 = "";
                }
                gameTime2.set_text(var199 + Lang.ftime(this.game.data.gameTimeS, false, false));
                if (this.bossCellBG != null) {
                    bossCellBG4 = this.bossCellBG;
                    outerWidth = this.aboveMapFlow.get_outerWidth();
                    bossCellBG2 = this.bossCellBG;
                    var217 = outerWidth - (bossCellBG2.wid + Std.int(bossCellBG2.padH * bossCellBG2.get_pixelScale()) * 2);
                    bossCellCountY = this.bossCellCount.y;
                    bossCellBG3 = this.bossCellBG;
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
        var var31: Bool = this.curSeed.visible;
        if (var31) {
            var cd3: Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            var31 = cd3.fastCheck.exists(729808896);
            if (var31) {
                var261 = true;
            } else {
                var267 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                var270 = cd3._getCdObject(729808896);
                if (var270 == null || var267 >= var270.frames || !false) {
                    if (var267 <= 0.0) {
                        if (var270 != null) {
                            cd3.cdList.remove(var270);
                            var270.frames = 0.0;
                            var270.cb = null;
                            cd3.fastCheck.remove(var270.k);
                        }
                    } else {
                        cd3.fastCheck.set(729808896, true);
                        if (var270 != null) {
                            var270.frames = var267;
                        } else {
                            cd3.cdList.push(new CdInst(729808896, var267));
                        }
                    }
                    if (null != null) {
                        if (var267 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var291 = cd3._getCdObject(729808896);
                            if (var291 == null) {
                                throw 'cannot bind onComplete(${729808896}): cooldown ${729808896} isn\'t running';
                            }
                            var291.cb = null;
                        }
                    }
                }
                var261 = false;
            }
            if (!var261 && this.game.curLevel != null) {
                this.curSeed.set_textColor(4540523);
                this.curSeed.set_text(GetText.inlineL113(Lang.t, "Seed : ::seed::", { _seed: StringTools.lpad(Std.string(this.game.data.gameSeed), "0", 6) }));
                curSeed2 = this.curSeed;
                text2 = curSeed2.text;
                game2 = this.game;
                var334 = "#" + StringTools.lpad(Std.string(game2.curLevel.map.seed), "0", 6);
                if (game2.hero != null && game2.hero.awake) {
                    hero2 = game2.hero;
                    var341 = hero2.life > 0 && !hero2.destroyed;
                } else {
                    var341 = false;
                }
                if (var341) {
                    hero3 = game2.hero;
                    if (hero3._level == null) {
                        var71 = null;
                    } else {
                        if (hero3._level == null) {
                            var345 = null;
                        } else {
                            var345 = hero3._level.map;
                        }
                        var71 = var345.getRoomAt(hero3.cx, hero3.cy);
                    }
                    var70 = var71 != null;
                } else {
                    var70 = false;
                }
                if (var70) {
                    hero4 = game2.hero;
                    if (hero4._level == null) {
                        var352 = null;
                    } else {
                        if (hero4._level == null) {
                            var354 = null;
                        } else {
                            var354 = hero4._level.map;
                        }
                        var352 = var354.getRoomAt(hero4.cx, hero4.cy);
                    }
                    var359 = "." + var352.getShortTplName();
                } else {
                    var359 = "";
                }
                curSeed2.set_text(text2 + "\n" + GitVersion.SHORT_HASH + " - " + var334 + var359);
            }
        }
        if (this.game != null && this.game.hero != null && this.game.hero._level != null) {
            var tmpPoint2: h2d.col.Point = this.tmpPoint;
            tmpPoint2.x = 0.0;
            tmpPoint2.y = 0.0;
            var pmin: h2d.col.Point = this.leftFlowT.localToGlobal(this.tmpPoint);
            if (this.game.hero.get_globalSprX() < pmin.x + this.leftFlowT.get_outerWidth()) {
                globalSprY = this.game.hero.get_globalSprY();
                var31 = pmin.y < globalSprY;
            } else {
                var31 = false;
            }
            this.toggleVisibilityLeftUI(var31);
            if (this.minimap != null && !this.minimap.destroyed && !this.minimap.isFullscreen) {
                tmpPoint3 = this.tmpPoint;
                tmpPoint3.x = 0.0;
                tmpPoint3.y = 0.0;
                pmin = this.minimapCont.localToGlobal(this.tmpPoint);
                globalSprX = this.game.hero.get_globalSprX();
                if (pmin.x < globalSprX) {
                    globalSprY2 = this.game.hero.get_globalSprY();
                    var31 = pmin.y < globalSprY2;
                } else {
                    var31 = false;
                }
                this.toggleVisibilityRightUI(var31);
            }
            if (this.speedrunLastTime != null) {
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
        var var9: String = "";
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var get3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
            var get2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = dataItem.byId.get(var9);
            (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData = get2;
        }
        var var39: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData;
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
                (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData = get3;
            }
            var var69: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = (switch (item) { case __ClosureCtx_24049.Ctx(__param, _, _, _, _): __param; })._itemData;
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
        var var112: Int;
        var inventoryItems: Array<Dynamic>;
        var var118: tool.InventItem;
        var kind3: tool.InventItemKind;
        var var12: String = "";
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
        var var35: String = "";
        var var13: String = "";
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
                                var112 = 0;
                                inventoryItems = (switch (item) { case __ClosureCtx_24051.Ctx(_, _, _, __param): __param; }).game.hero.inventory.items;
                                while (true) {
                                    if (var112 >= inventoryItems.length) {
                                        break;
                                    }
                                    var118 = inventoryItems[var112];
                                    var112++;
                                    if (!var118.hasTag("Key")) {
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
