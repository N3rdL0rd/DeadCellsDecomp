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
        var alpha: Float = (ui.Console.ME.flags.exists(ui.Console.HIDE_UI) ? 0.0 : this.alpha);
        this.root.alpha = alpha;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pbatchBack = new HSpriteBatch(assetsFx2.pages[0], this.root);
        this.pbatchBack.hasRotationScale = true;
        this.pbatchBack.blendMode = h2d.BlendMode.Add;
        this.bossLifebar = new LifeBar(LifeBarColorMode.Boss, this.root);
        this.bossLifebar.set_visible(false);
        var bossLifebar: LifeBar = this.bossLifebar;
        var curStateRecover: Float = bossLifebar.curState.recover;
        if (curStateRecover != 0.0) {
            bossLifebar.curState.recover = 0.0;
            bossLifebar.updateContent();
        }
        this.leftFlow = new h2d.Flow(this.root);
        this.leftFlow.set_isVertical(true);
        this.aspectStock = new h2d.Flow(this.leftFlow);
        this.aspectStock.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.aspectStock.set_minWidth(this.aspectStock.set_minHeight(24));
        this.perkStock = new h2d.Flow(this.leftFlow);
        this.perkStock.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.perkStock.set_minWidth(this.perkStock.set_minHeight(((game.hero.inventory.hasPerk() ? 24 : 0))));
        this.initLeftFlowT();
        this.topRightFlow = new h2d.Flow(this.root);
        this.topRightFlow.set_isVertical(true);
        this.topRightFlow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
        this.topRightFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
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
        this.topRightFlowT.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.topRightFlowT.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.comboCount = new ComboCount(this.topRightFlowT);
        this.comboCount.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.comboCount.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        var comboCount: ComboCount = this.comboCount;
        var key2: String;
        key2 = "hud_ccTextsOverlap";
        var v04: Null<Float> = (cast Data.gui.byId.get(key2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + key2;
        }
        comboCount.set_verticalSpacing(-Std.int(this.get_pixelScale() * cast(v04, Float)));
        }
        this.comboCount.set_visible(false);
        this.rightFlow = new h2d.Flow(this.root);
        this.rightFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.rightFlow.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        this.rightFlowR = new h2d.Flow(this.rightFlow);
        this.rightFlowR.set_isVertical(true);
        this.rightFlowR.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        this.minimapCont = new h2d.Layers(this.rightFlowR);
        this.aboveMapFlow = new h2d.Flow(this.rightFlowR);
        this.aboveMapFlow.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        this.gameTime = new Text(this.aboveMapFlow, true, null);
        this.gameTime.set_textAlign(h2d.Text.Align.Right);
        this.bossCellCount = new Count(Assets.fx.getTile("bossCellHud"), null);
        this.bossCellCount.text.set_textColor(16412813);
        var bossCellCount3: Count = this.bossCellCount;
        var value: Float = bossCellCount3.widTile * bossCellCount3.icon.scaleX;
        var text3: Text = bossCellCount3.text;
        var n: Int = Std.int(value + Std.int(text3.get_textWidth() * text3.scaleX) + Std.int(3.0 * bossCellCount3.get_pixelScale()));
        var bossCellCount2: Count = this.bossCellCount;
        var value2: Float = bossCellCount2.icon.tile.height * bossCellCount2.icon.scaleY;
        var text2: Text = bossCellCount2.text;
        var value3: Float = Std.int(text2.get_textHeight() * text2.scaleY);
        var value4: Float = (value3 < value2 ? value2 : value3);
        this.bossCellBG = UIBox.drawBoxHud(n, Std.int(value4), 2, 2, null);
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
        this.rightFlowR.getProperties(flowBmp).horizontalAlign = h2d.Flow.FlowAlign.Right;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("UseMod");
        this.bmpMod = new h2d.Bitmap(Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size), flowBmp);
        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("UseCustomGame");
        this.bmpCG = new h2d.Bitmap(Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size), flowBmp);
        var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("SpeedrunMode");
        this.bmpSM = new h2d.Bitmap(Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size), flowBmp);
        this.curSeed = new Text(this.rightFlowR, null, null);
        this.curSeed.set_textAlign(h2d.Text.Align.Right);
        this.rightFlowL = new h2d.Flow(this.rightFlow);
        this.rightFlowL.set_isVertical(true);
        this.rightFlowL.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.rightFlowL.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        this.moneyFlowL = new h2d.Flow(this.rightFlowL);
        this.moneyFlowL.set_isVertical(false);
        this.moneyFlowL.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.moneyFlowL.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.moneyFlowL.set_horizontalSpacing(20);
        this.moneyCount = new Count(Assets.fx.getTile("iconGold"), this.moneyFlowL);
        var moneyCount: Count = this.moneyCount;
        var get5: Int = cast(Text.COLORS.get("GO"), Int);
        moneyCount.text.set_textColor(get5);
        this.goldCombo = new Count(Assets.fx.getTile("goldSpeedTime"), this.moneyFlowL);
        var goldCombo2: Count = this.goldCombo;
        goldCombo2.scaleX *= 0.75;
        goldCombo2.scaleY *= 0.75;
        var goldCombo3: Count = this.goldCombo;
        var get6: Int = cast(Text.COLORS.get("LE"), Int);
        goldCombo3.text.set_textColor(get6);
        this.debtCount = new Count(Assets.fx.getTile("deficit"), this.rightFlowL);
        var debtCount: Count = this.debtCount;
        var get7: Int = cast(Text.COLORS.get("LO"), Int);
        debtCount.text.set_textColor(get7);
        this.cellsCount = new Count(Assets.fx.getTile("iconCell"), this.rightFlowL);
        var cellsCount: Count = this.cellsCount;
        var get8: Int = cast(Text.COLORS.get("CE"), Int);
        cellsCount.text.set_textColor(get8);
        this.killCount = new Count(Assets.fx.getTile("iconPerfect0"), this.rightFlowL);
        this.keyStock = new h2d.Flow(this.rightFlowL);
        this.keyStock.set_horizontalSpacing(1);
        this.keyStock.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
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
        this.leftFlowT.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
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
        this.leftFlowB.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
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
            var speedrunTimer: FlowBox = this.speedrunTimer;
            if (speedrunTimer != null && speedrunTimer.parent != null) {
                speedrunTimer.parent.removeChild(speedrunTimer);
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
                var lvl: Rows.LevelRow2;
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
                    parentFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
                    parentFlow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                    var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
                    maxWidth = parentFlow.set_maxWidth(Std.int(customStageWidth * cast(v02, Float)));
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
                            var value = Std.int(this.get_pixelScale() * cast(v03, Float));
                            parentFlow.set_paddingTop(value);
                            parentFlow.set_paddingBottom(value);
                        }
                    }
                    var textF1: h2d.Flow;
                    textF1 = new h2d.Flow(parentFlow);
                    textF1.set_isVertical(false);
                    textF1.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
                    textF1.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                    var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
                        maxWidth2 = textF1.set_maxWidth(Std.int(customStageWidth2 * cast(v05, Float)));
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
                        var guiColor: Int = (i % 2 == 0 ? Cdb.getGUIColor("shp_levelColorEven") : Cdb.getGUIColor("shp_levelColorOdd"));
                        t.set_textColor(guiColor);
                    }
                    {
                        var textDelta: h2d.Flow;
                        textDelta = new h2d.Flow(parentFlow);
                        textDelta.set_isVertical(false);
                        textDelta.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
                        textDelta.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
                        var value2: Float;
                        var maxWidth3: Null<Int>;
                        maxWidth3 = textDelta.set_maxWidth(Std.int(customStageWidth3 * cast(v06, Float)));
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
                            var str: String;
                            str = (cast(anchoredDeltaT, Float) >= 0.0 ? "+ " : "- ");

                            var sprTime: String;
                            sprTime = Lang.sprTime(Math.abs(cast(anchoredDeltaT, Float)), true, false);
                            tTimeDelta.set_text(str + sprTime);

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
                    textF2.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
                    textF2.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                    var customStageWidth4: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
                    maxWidth4 = textF2.set_maxWidth(Std.int(customStageWidth4 * cast(v08, Float)));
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
            timeFlowP.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            timeFlowP.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
            if (i > 0) {
                var customStageWidth5: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                timeFlowP.set_minWidth(timeFlowP.set_maxWidth(Std.int(customStageWidth5 * 0.17)));
                timeFlowP.set_paddingTop(Std.int(this.get_pixelScale() * 2.0));
            } else {
                var customStageWidth6: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                timeFlowP.set_minWidth(Std.int(customStageWidth6 * 0.09));
            }
            this.speedrunLastTime = new Text(timeFlowP, true, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
            this.speedrunLastTime.set_textAlign(h2d.Text.Align.Right);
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
        var getter: (Void -> Dynamic) = () -> cast this.rightFlow.alpha;

        var _tween: Tween = this.tw.create_(getter, function(_setV: Dynamic) { this.rightFlow.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);

        _tween = this.tw.create_(function(): Dynamic { return cast this.topRightFlow.alpha; }, function(_setV: Dynamic) { this.topRightFlow.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
    }

    public function showCanBeEquippedHighlightFor(item: tool.InventItem): Void {
        var enumParam: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var itemKind2: tool.InventItemKind;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam91):
                    enumParam = enumParam91;
                case Active(enumParam92):
                    enumParam = enumParam92;
                case Talisman(enumParam93):
                    enumParam = enumParam93;
                case BagItem(enumParam94):
                    enumParam = enumParam94;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam95):
                    enumParam = enumParam95;
                case PreciousLoot(enumParam96):
                    enumParam = enumParam96;
                case Meta(enumParam97):
                    enumParam = enumParam97;
                case Perk(enumParam98):
                    enumParam = enumParam98;
                case Skin(enumParam99):
                    enumParam = enumParam99;
                case Head(enumParam100):
                    enumParam = enumParam100;
                case Aspect(enumParam101):
                    enumParam = enumParam101;
                case BossRushStatueUnlock(enumParam102):
                    enumParam = enumParam102;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast item._itemData);
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            if (item._itemData == null) {
                dataItem2 = Data.item;
                itemKind2 = item.kind;
                switch (itemKind2) {
                    case Weapon(enumParam103):
                        enumParam = enumParam103;
                    case Active(enumParam104):
                        enumParam = enumParam104;
                    case Talisman(enumParam105):
                        enumParam = enumParam105;
                    case BagItem(enumParam106):
                        enumParam = enumParam106;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam107):
                        enumParam = enumParam107;
                    case PreciousLoot(enumParam108):
                        enumParam = enumParam108;
                    case Meta(enumParam109):
                        enumParam = enumParam109;
                    case Perk(enumParam110):
                        enumParam = enumParam110;
                    case Skin(enumParam111):
                        enumParam = enumParam111;
                    case Head(enumParam112):
                        enumParam = enumParam112;
                    case Aspect(enumParam113):
                        enumParam = enumParam113;
                    case BossRushStatueUnlock(enumParam114):
                        enumParam = enumParam114;
                }
                item._itemData = dataItem2.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = (cast item._itemData);
            if (itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3) {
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
            var getter: (Void -> Dynamic) = () -> cast this.scoringInfo.root.alpha;
            var setter: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.scoringInfo.root.alpha = cast(_setV, Float); };
            var _tween: Tween = this.tw.create_(getter, setter,  null, 0.0, TType.TEaseOut, 250.0);
        }
    }

    public function show(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        this.isHidden = false;
        if (cast(instant, Bool)) {
            this.alpha = this.get_maxAlpha();
        } else {
            var getter: (Void -> Dynamic) = () -> cast this.alpha;
            var setter: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.alpha = cast(_setV, Float); };
            var _tween: Tween = this.tw.create_(getter, setter,  null, this.get_maxAlpha(), TType.TEaseIn, 250.0);
        }
    }

    public function showRight(instant: Null<Bool> = false): Void {
        this.tw.completeAll();
        var getter10: (Void -> Dynamic) = () -> cast this.rightFlow.alpha;
        var setter: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.rightFlow.alpha = cast(_setV, Float); };
        var _tween: Tween = this.tw.create_(getter10, setter,  null, this.get_maxAlpha(), TType.TEaseOut, (cast(instant, Bool) ? 0.0 : 0.25) * 1000.0);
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
            var getter: (Void -> Dynamic) = () -> cast this.perkStock.alpha;
            var setter: ((Dynamic) -> Void) = function(_setV: Dynamic) { this.perkStock.alpha = cast(_setV, Float); };
            var _tween: Tween = this.tw.create_(getter, setter,  null, this.get_maxAlpha(), TType.TEaseIn, 250.0);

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
            var flag: Bool;
            if (this.currentBoss != null) {
                var currentBoss: en.Mob;
                currentBoss = this.currentBoss;
                flag = currentBoss.life > 0 && !currentBoss.destroyed;
            } else {
                flag = false;
            }
            if (flag) {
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
            var customWeaponsFg: h2d.Bitmap = this.customWeaponsFg;
            if (customWeaponsFg != null && customWeaponsFg.parent != null) {
                customWeaponsFg.parent.removeChild(customWeaponsFg);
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
        var tierBar: TierBar = this.tierBar;
        var startX: Int = Std.int(Math.round(tierBar.widAsk * tierBar.get_pixelScale()) * 3 + Std.int(2.0 * tierBar.get_pixelScale()) * 2) + this.leftFlowB.getProperties(this.heroLifeBar).offsetX;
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
            var skillPotion: Skill = this.skillPotion;
            var tile: h2d.Tile;
            if (k == null) {
                tile = null;
            } else {
                var assetsUi: SpriteLib = Assets.ui;
                var assetsUi2: SpriteLib = Assets.ui;
                var zero: Int = 0;
                if (k == null || zero < 0 || !assetsUi2.groups.exists(k) || (assetsUi2.groups.get(k) : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + k;
                }
                var currentGroup: LibGroup = (k == null ? assetsUi2.currentGroup : assetsUi2.groups.get(k));
                var n: Int = currentGroup.frames.length - 1;
                tile = assetsUi.getTile(k, cur < n ? cur : n);
            }
            skillPotion.setIcon(tile);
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
        var enumParam: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var kind6: tool.InventItemKind;
        var createItemIcon: Icon;
        var kind2: tool.InventItemKind;
        var hasPerkCooldownFor: Bool;
        var value: Float;
        var n: Null<Int>;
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
        var enumParam2: String;
        if (mapId == "Bank" && this.game.data.debt > 0) {
            this.setDebtCountVisibility();
        }
        this.cellsCount.setValue(hero.cells, false);
        var killCount: Int = this.game.data.killCount;
        if (this.game.data.maxKillCount >= Std.int(Std.int(cast 60))) {
            this.killCount.setIcon(Assets.fx.getTile("iconPerfect60"));
            this.killCount.onResize();
        } else {
            if (this.game.data.maxKillCount >= Std.int(Std.int(cast 60) * 0.5)) {
                this.killCount.setIcon(Assets.fx.getTile("iconPerfect30"));
                this.killCount.onResize();
            }
        }
        if (killCount < 0) {
            killCount = 0;
        }
        this.killCount.setValue(killCount, false);
        this.setSurvivalTier(hero.survivalTier, false);
        this.setTacticTier(hero.tacticTier, false);
        this.setBrutalityTier(hero.brutalityTier, false);
        this.keyStock.removeChildren();
        for (item in this.game.hero.inventory.items) {
            var flag: Bool;
            if (!item.hasTag("Key")) {
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam360):
                        enumParam2 = enumParam360;
                    case Active(enumParam361):
                        enumParam2 = enumParam361;
                    case Talisman(enumParam362):
                        enumParam2 = enumParam362;
                    case BagItem(enumParam363):
                        enumParam2 = enumParam363;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam364):
                        enumParam2 = enumParam364;
                    case PreciousLoot(enumParam365):
                        enumParam2 = enumParam365;
                    case Meta(enumParam366):
                        enumParam2 = enumParam366;
                    case Perk(enumParam367):
                        enumParam2 = enumParam367;
                    case Skin(enumParam368):
                        enumParam2 = enumParam368;
                    case Head(enumParam369):
                        enumParam2 = enumParam369;
                    case Aspect(enumParam370):
                        enumParam2 = enumParam370;
                    case BossRushStatueUnlock(enumParam371):
                        enumParam2 = enumParam371;
                }
                flag = enumParam2 == "QuarterUp";
            } else {
                flag = true;
            }
            if (flag) {
                var kind4: tool.InventItemKind;
                kind4 = item.kind;
                switch (kind4) {
                    case Weapon(var204):
                        enumParam = var204;
                        enumParam2 = var204;
                    case Active(var205):
                        enumParam = var205;
                        enumParam2 = var205;
                    case Talisman(var206):
                        enumParam = var206;
                        enumParam2 = var206;
                    case BagItem(var207):
                        enumParam = var207;
                        enumParam2 = var207;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(var209):
                        enumParam = var209;
                        enumParam2 = var209;
                    case PreciousLoot(var210):
                        enumParam = var210;
                        enumParam2 = var210;
                    case Meta(var211):
                        enumParam = var211;
                        enumParam2 = var211;
                    case Perk(var212):
                        enumParam = var212;
                        enumParam2 = var212;
                    case Skin(var213):
                        enumParam = var213;
                        enumParam2 = var213;
                    case Head(var214):
                        enumParam = var214;
                        enumParam2 = var214;
                    case Aspect(var215):
                        enumParam = var215;
                        enumParam2 = var215;
                    case BossRushStatueUnlock(var216):
                        enumParam = var216;
                        enumParam2 = var216;
                }
                Icon.createItemIcon(enumParam2, this.keyStock);
            }
        }
        this.perkStock.removeChildren();
        for (item2 in this.game.hero.inventory.items) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind5 = item2.kind;
                switch (kind5) {
                    case Weapon(var231):
                        enumParam = var231;
                        enumParam2 = var231;
                    case Active(var232):
                        enumParam = var232;
                        enumParam2 = var232;
                    case Talisman(var233):
                        enumParam = var233;
                        enumParam2 = var233;
                    case BagItem(var234):
                        enumParam = var234;
                        enumParam2 = var234;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(var236):
                        enumParam = var236;
                        enumParam2 = var236;
                    case PreciousLoot(var237):
                        enumParam = var237;
                        enumParam2 = var237;
                    case Meta(var238):
                        enumParam = var238;
                        enumParam2 = var238;
                    case Perk(var239):
                        enumParam = var239;
                        enumParam2 = var239;
                    case Skin(var240):
                        enumParam = var240;
                        enumParam2 = var240;
                    case Head(var241):
                        enumParam = var241;
                        enumParam2 = var241;
                    case Aspect(var242):
                        enumParam = var242;
                        enumParam2 = var242;
                    case BossRushStatueUnlock(var243):
                        enumParam = var243;
                        enumParam2 = var243;
                }
                item2._itemData = dataItem.byId.get(enumParam2);
            }
            if (item2._itemData.group == 12) {
                kind6 = item2.kind;
                switch (kind6) {
                    case Weapon(var251):
                        enumParam = var251;
                        enumParam2 = var251;
                    case Active(var252):
                        enumParam = var252;
                        enumParam2 = var252;
                    case Talisman(var253):
                        enumParam = var253;
                        enumParam2 = var253;
                    case BagItem(var254):
                        enumParam = var254;
                        enumParam2 = var254;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(var256):
                        enumParam = var256;
                        enumParam2 = var256;
                    case PreciousLoot(var257):
                        enumParam = var257;
                        enumParam2 = var257;
                    case Meta(var258):
                        enumParam = var258;
                        enumParam2 = var258;
                    case Perk(var259):
                        enumParam = var259;
                        enumParam2 = var259;
                    case Skin(var260):
                        enumParam = var260;
                        enumParam2 = var260;
                    case Head(var261):
                        enumParam = var261;
                        enumParam2 = var261;
                    case Aspect(var262):
                        enumParam = var262;
                        enumParam2 = var262;
                    case BossRushStatueUnlock(var263):
                        enumParam = var263;
                        enumParam2 = var263;
                }
                createItemIcon = Icon.createItemIcon(enumParam2, this.perkStock);
                if (this.game != null && this.game.hero != null && !this.game.hero.destroyed) {
                    kind2 = item2.kind;
                    switch (kind2) {
                        case Weapon(enumParam372):
                            enumParam = enumParam372;
                        case Active(enumParam373):
                            enumParam = enumParam373;
                        case Talisman(enumParam374):
                            enumParam = enumParam374;
                        case BagItem(enumParam375):
                            enumParam = enumParam375;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam376):
                            enumParam = enumParam376;
                        case PreciousLoot(enumParam377):
                            enumParam = enumParam377;
                        case Meta(enumParam378):
                            enumParam = enumParam378;
                        case Perk(enumParam379):
                            enumParam = enumParam379;
                        case Skin(enumParam380):
                            enumParam = enumParam380;
                        case Head(enumParam381):
                            enumParam = enumParam381;
                        case Aspect(enumParam382):
                            enumParam = enumParam382;
                        case BossRushStatueUnlock(enumParam383):
                            enumParam = enumParam383;
                    }
                    hasPerkCooldownFor = this.game.hero.hasPerkCooldownFor(null, enumParam);
                } else {
                    hasPerkCooldownFor = false;
                }
                createItemIcon.alpha = hasPerkCooldownFor ? 0.25 : this.get_maxAlpha();
            }
        }
        this.perkStock.set_minWidth(this.perkStock.set_minHeight(this.game.hero.inventory.hasPerk() ? 24 : 0));
        this.updateLifeSize(null);
        this.onResize();
        this.aspectStock.removeChildren();
        for (item3 in this.game.hero.inventory.items) {
            if (item3._itemData == null) {
                dataItem2 = Data.item;
                kind7 = item3.kind;
                switch (kind7) {
                    case Weapon(enumParam384):
                        enumParam2 = enumParam384;
                    case Active(enumParam385):
                        enumParam2 = enumParam385;
                    case Talisman(enumParam386):
                        enumParam2 = enumParam386;
                    case BagItem(enumParam387):
                        enumParam2 = enumParam387;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam388):
                        enumParam2 = enumParam388;
                    case PreciousLoot(enumParam389):
                        enumParam2 = enumParam389;
                    case Meta(enumParam390):
                        enumParam2 = enumParam390;
                    case Perk(enumParam391):
                        enumParam2 = enumParam391;
                    case Skin(enumParam392):
                        enumParam2 = enumParam392;
                    case Head(enumParam393):
                        enumParam2 = enumParam393;
                    case Aspect(enumParam394):
                        enumParam2 = enumParam394;
                    case BossRushStatueUnlock(enumParam395):
                        enumParam2 = enumParam395;
                }
                item3._itemData = dataItem2.byId.get(enumParam2);
            }
            if (item3._itemData.group == 15) {
                kind8 = item3.kind;
                switch (kind8) {
                    case Weapon(enumParam396):
                        enumParam2 = enumParam396;
                    case Active(enumParam397):
                        enumParam2 = enumParam397;
                    case Talisman(enumParam398):
                        enumParam2 = enumParam398;
                    case BagItem(enumParam399):
                        enumParam2 = enumParam399;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(enumParam400):
                        enumParam2 = enumParam400;
                    case PreciousLoot(enumParam401):
                        enumParam2 = enumParam401;
                    case Meta(enumParam402):
                        enumParam2 = enumParam402;
                    case Perk(enumParam403):
                        enumParam2 = enumParam403;
                    case Skin(enumParam404):
                        enumParam2 = enumParam404;
                    case Head(enumParam405):
                        enumParam2 = enumParam405;
                    case Aspect(enumParam406):
                        enumParam2 = enumParam406;
                    case BossRushStatueUnlock(enumParam407):
                        enumParam2 = enumParam407;
                }
                Icon.createItemIcon(enumParam2, this.aspectStock);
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
        var enumParam: String;
        switch (itemKind) {
            case Weapon(enumParam321):
                enumParam = enumParam321;
            case Active(enumParam322):
                enumParam = enumParam322;
            case Talisman(enumParam323):
                enumParam = enumParam323;
            case BagItem(enumParam324):
                enumParam = enumParam324;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam325):
                enumParam = enumParam325;
            case PreciousLoot(enumParam326):
                enumParam = enumParam326;
            case Meta(enumParam327):
                enumParam = enumParam327;
            case Perk(enumParam328):
                enumParam = enumParam328;
            case Skin(enumParam329):
                enumParam = enumParam329;
            case Head(enumParam330):
                enumParam = enumParam330;
            case Aspect(enumParam331):
                enumParam = enumParam331;
            case BossRushStatueUnlock(enumParam332):
                enumParam = enumParam332;
        }
        var icon: Icon = Icon.createItemIcon(enumParam, null);
        var tile: h2d.Tile = icon.tile;
        var target: h2d.Object = null;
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
            var iconSize: Int = Skill.ICON_SIZE;
            var pixelScale: Float = targetSkill.get_pixelScale();
            pixelScale *= iconSize;
            size = Std.int(pixelScale);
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
        icon.x = fromX;
        icon.y = fromY;
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return icon.x; }, function(value:Dynamic):Void { icon.x = cast(value, Float); }, null, ptTo.x, TType.TEaseOut, 500.0);
        var t: Tween = _tween;
        var tw3: Tweenie = this.tw;
        var _tween1: Tween = tw3.create_(function(): Dynamic { return icon.y; }, function(value:Dynamic):Void { icon.y = cast(value, Float); }, null, ptTo.y, TType.TEaseIn, 500.0);
        var tw4: Tweenie = this.tw;
        _tween1 = tw4.create_(function(): Dynamic { return icon.scaleX; }, function(value:Dynamic):Void { icon.scaleX = cast(value, Float); }, (2:Float), 1.0, TType.TEaseIn, 500.0);
        var tw5: Tweenie = this.tw;
        _tween1 = tw5.create_(function(): Dynamic { return icon.scaleY; }, function(value:Dynamic):Void { icon.scaleY = cast(value, Float); }, (2:Float), 1.0, TType.TEaseIn, 500.0);
        var tw6: Tweenie = this.tw;
        _tween1 = tw6.create_(function(): Dynamic { return icon.alpha; }, function(value:Dynamic):Void { icon.alpha = cast(value, Float); }, (0:Float), 1.0, TType.TEaseIn, 200.0);
        _tween1.delayMs(50.0);
        this.heroLifeBar.freeze();
        _tween.onUpdate = function():Void {
            var enumParam: String;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var get3: Rows.ItemRow2;
            var flag: Bool;
            var inventItem: tool.InventItem;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item.kind;
                switch (kind2) {
                    case Weapon(enumParam90):
                        enumParam = enumParam90;
                    case Active(enumParam91):
                        enumParam = enumParam91;
                    case Talisman(enumParam92):
                        enumParam = enumParam92;
                    case BagItem(enumParam93):
                        enumParam = enumParam93;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam94):
                        enumParam = enumParam94;
                    case PreciousLoot(enumParam95):
                        enumParam = enumParam95;
                    case Meta(enumParam96):
                        enumParam = enumParam96;
                    case Perk(enumParam97):
                        enumParam = enumParam97;
                    case Skin(enumParam98):
                        enumParam = enumParam98;
                    case Head(enumParam99):
                        enumParam = enumParam99;
                    case Aspect(enumParam100):
                        enumParam = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        enumParam = enumParam101;
                }
                var get2: Rows.ItemRow2 = dataItem.byId.get(enumParam);
                item._itemData = (cast get2);
            }
            var itemData: Rows.ItemRow2 = (cast item._itemData);
            if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
                if (item._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item.kind;
                    switch (kind3) {
                        case Weapon(enumParam102):
                            enumParam = enumParam102;
                        case Active(enumParam103):
                            enumParam = enumParam103;
                        case Talisman(enumParam104):
                            enumParam = enumParam104;
                        case BagItem(enumParam105):
                            enumParam = enumParam105;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam106):
                            enumParam = enumParam106;
                        case PreciousLoot(enumParam107):
                            enumParam = enumParam107;
                        case Meta(enumParam108):
                            enumParam = enumParam108;
                        case Perk(enumParam109):
                            enumParam = enumParam109;
                        case Skin(enumParam110):
                            enumParam = enumParam110;
                        case Head(enumParam111):
                            enumParam = enumParam111;
                        case Aspect(enumParam112):
                            enumParam = enumParam112;
                        case BossRushStatueUnlock(enumParam113):
                            enumParam = enumParam113;
                    }
                    get3 = dataItem2.byId.get(enumParam);
                    item._itemData = (cast get3);
                }
                var itemData2: Rows.ItemRow2 = (cast item._itemData);
                flag = itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3;
            } else {
                flag = true;
            }
            if ((flag && item.posID == -1) || (targetSkill != null && targetSkill.ii != null && targetSkill.ii != item)) {
                if (icon != null && icon.parent != null) {
                    icon.parent.removeChild(icon);
                }
                this.heroLifeBar.unfreeze(null);
                _tween.endWithoutCallbacks();
            }
        };
        _tween.onEnd = function():Void {
            var enumParam2: String;
            var flag2: Bool;
            var kind5: tool.InventItemKind;
            var inventoryItem: tool.InventItem;
            var kind6: tool.InventItemKind;
            var flag3: Bool;
            var kind7: tool.InventItemKind;
            var inventoryItem2: tool.InventItem;
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind8: tool.InventItemKind;
            var enumParam3: String;
            var enumParam4: String;
            var kind9: tool.InventItemKind;
            var game: pr.Game;
            var gameHero: en.Hero;
            var kind4: tool.InventItemKind;
            var hasPerkCooldownFor: Bool;
            var value2: Float;
            var perkStock3: h2d.Flow;
            var perkStock2: h2d.Flow;
            var n: Null<Int>;
            var inventoryItem3: tool.InventItem;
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
                                var n2: Int = 0;
                                var inventoryItems2: Array<tool.InventItem> = this.game.hero.inventory.items;
                                while (true) {
                                    if (n2 >= inventoryItems2.length) {
                                        break;
                                    }
                                    inventoryItem = inventoryItems2[n2];
                                    n2++;
                                    if (!inventoryItem.hasTag("Key")) {
                                        kind6 = inventoryItem.kind;
                                        switch (kind6) {
                                            case Weapon(enumParam386):
                                                enumParam2 = enumParam386;
                                            case Active(enumParam387):
                                                enumParam2 = enumParam387;
                                            case Talisman(enumParam388):
                                                enumParam2 = enumParam388;
                                            case BagItem(enumParam389):
                                                enumParam2 = enumParam389;
                                            case __D_Passive:
                                                enumParam2 = null;
                                            case Consumable(enumParam390):
                                                enumParam2 = enumParam390;
                                            case PreciousLoot(enumParam391):
                                                enumParam2 = enumParam391;
                                            case Meta(enumParam392):
                                                enumParam2 = enumParam392;
                                            case Perk(enumParam393):
                                                enumParam2 = enumParam393;
                                            case Skin(enumParam394):
                                                enumParam2 = enumParam394;
                                            case Head(enumParam395):
                                                enumParam2 = enumParam395;
                                            case Aspect(enumParam396):
                                                enumParam2 = enumParam396;
                                            case BossRushStatueUnlock(enumParam397):
                                                enumParam2 = enumParam397;
                                        }
                                        flag3 = enumParam2 == "QuarterUp";
                                    } else {
                                        flag3 = true;
                                    }
                                    if (flag3) {
                                        kind7 = inventoryItem.kind;
                                        switch (kind7) {
                                            case Weapon(enumParam398):
                                                enumParam2 = enumParam398;
                                            case Active(enumParam399):
                                                enumParam2 = enumParam399;
                                            case Talisman(enumParam400):
                                                enumParam2 = enumParam400;
                                            case BagItem(enumParam401):
                                                enumParam2 = enumParam401;
                                            case __D_Passive:
                                                enumParam2 = null;
                                            case Consumable(enumParam402):
                                                enumParam2 = enumParam402;
                                            case PreciousLoot(enumParam403):
                                                enumParam2 = enumParam403;
                                            case Meta(enumParam404):
                                                enumParam2 = enumParam404;
                                            case Perk(enumParam405):
                                                enumParam2 = enumParam405;
                                            case Skin(enumParam406):
                                                enumParam2 = enumParam406;
                                            case Head(enumParam407):
                                                enumParam2 = enumParam407;
                                            case Aspect(enumParam408):
                                                enumParam2 = enumParam408;
                                            case BossRushStatueUnlock(enumParam409):
                                                enumParam2 = enumParam409;
                                        }
                                        Icon.createItemIcon(enumParam2, this.keyStock);
                                    }
                                }
                            case "SurvivalUp":
                                this.setSurvivalTier(this.game.hero.survivalTier);
                            case "TacticUp":
                                this.setTacticTier(this.game.hero.tacticTier);
                            default:
                                if (item.hasTag("Key")) {
                                    this.keyStock.removeChildren();
                                    var n3: Int;
                                    n3 = 0;
                                    var inventoryItems: Array<tool.InventItem>;
                                    inventoryItems = this.game.hero.inventory.items;
                                    while (true) {
                                        if (n3 >= inventoryItems.length) {
                                            break;
                                        }
                                        var inventoryItem4: tool.InventItem;
                                        inventoryItem4 = inventoryItems[n3];
                                        n3++;
                                        if (!inventoryItem4.hasTag("Key")) {
                                            var kind3: tool.InventItemKind;
                                            kind3 = inventoryItem4.kind;
                                            switch (kind3) {
                                                case Weapon(enumParam362):
                                                    enumParam2 = enumParam362;
                                                case Active(enumParam363):
                                                    enumParam2 = enumParam363;
                                                case Talisman(enumParam364):
                                                    enumParam2 = enumParam364;
                                                case BagItem(enumParam365):
                                                    enumParam2 = enumParam365;
                                                case __D_Passive:
                                                    enumParam2 = null;
                                                case Consumable(enumParam366):
                                                    enumParam2 = enumParam366;
                                                case PreciousLoot(enumParam367):
                                                    enumParam2 = enumParam367;
                                                case Meta(enumParam368):
                                                    enumParam2 = enumParam368;
                                                case Perk(enumParam369):
                                                    enumParam2 = enumParam369;
                                                case Skin(enumParam370):
                                                    enumParam2 = enumParam370;
                                                case Head(enumParam371):
                                                    enumParam2 = enumParam371;
                                                case Aspect(enumParam372):
                                                    enumParam2 = enumParam372;
                                                case BossRushStatueUnlock(enumParam373):
                                                    enumParam2 = enumParam373;
                                            }
                                            flag2 = enumParam2 == "QuarterUp";
                                        } else {
                                            flag2 = true;
                                        }
                                        if (flag2) {
                                            kind5 = inventoryItem4.kind;
                                            switch (kind5) {
                                                case Weapon(enumParam374):
                                                    enumParam2 = enumParam374;
                                                case Active(enumParam375):
                                                    enumParam2 = enumParam375;
                                                case Talisman(enumParam376):
                                                    enumParam2 = enumParam376;
                                                case BagItem(enumParam377):
                                                    enumParam2 = enumParam377;
                                                case __D_Passive:
                                                    enumParam2 = null;
                                                case Consumable(enumParam378):
                                                    enumParam2 = enumParam378;
                                                case PreciousLoot(enumParam379):
                                                    enumParam2 = enumParam379;
                                                case Meta(enumParam380):
                                                    enumParam2 = enumParam380;
                                                case Perk(enumParam381):
                                                    enumParam2 = enumParam381;
                                                case Skin(enumParam382):
                                                    enumParam2 = enumParam382;
                                                case Head(enumParam383):
                                                    enumParam2 = enumParam383;
                                                case Aspect(enumParam384):
                                                    enumParam2 = enumParam384;
                                                case BossRushStatueUnlock(enumParam385):
                                                    enumParam2 = enumParam385;
                                            }
                                            Icon.createItemIcon(enumParam2, this.keyStock);
                                        }
                                    }
                                }
                        }
                    case Perk(_):
                        this.perkStock.removeChildren();
                        var n4: Int = 0;
                        var inventoryItems3: Array<tool.InventItem> = this.game.hero.inventory.items;
                        while (true) {
                            if (n4 >= inventoryItems3.length) {
                                break;
                            }
                            inventoryItem2 = inventoryItems3[n4];
                            n4++;
                            if (inventoryItem2._itemData == null) {
                                dataItem = Data.item;
                                kind8 = inventoryItem2.kind;
                                switch (kind8) {
                                    case Weapon(var238):
                                        enumParam3 = var238;
                                        enumParam4 = var238;
                                    case Active(var239):
                                        enumParam3 = var239;
                                        enumParam4 = var239;
                                    case Talisman(var240):
                                        enumParam3 = var240;
                                        enumParam4 = var240;
                                    case BagItem(var241):
                                        enumParam3 = var241;
                                        enumParam4 = var241;
                                    case __D_Passive:
                                        enumParam4 = null;
                                    case Consumable(var243):
                                        enumParam3 = var243;
                                        enumParam4 = var243;
                                    case PreciousLoot(var244):
                                        enumParam3 = var244;
                                        enumParam4 = var244;
                                    case Meta(var245):
                                        enumParam3 = var245;
                                        enumParam4 = var245;
                                    case Perk(var246):
                                        enumParam3 = var246;
                                        enumParam4 = var246;
                                    case Skin(var247):
                                        enumParam3 = var247;
                                        enumParam4 = var247;
                                    case Head(var248):
                                        enumParam3 = var248;
                                        enumParam4 = var248;
                                    case Aspect(var249):
                                        enumParam3 = var249;
                                        enumParam4 = var249;
                                    case BossRushStatueUnlock(var250):
                                        enumParam3 = var250;
                                        enumParam4 = var250;
                                }
                                inventoryItem2._itemData = dataItem.byId.get(enumParam4);
                            }
                            if (inventoryItem2._itemData.group == 12) {
                                kind9 = inventoryItem2.kind;
                                switch (kind9) {
                                    case Weapon(var258):
                                        enumParam3 = var258;
                                        enumParam4 = var258;
                                    case Active(var259):
                                        enumParam3 = var259;
                                        enumParam4 = var259;
                                    case Talisman(var260):
                                        enumParam3 = var260;
                                        enumParam4 = var260;
                                    case BagItem(var261):
                                        enumParam3 = var261;
                                        enumParam4 = var261;
                                    case __D_Passive:
                                        enumParam4 = null;
                                    case Consumable(var263):
                                        enumParam3 = var263;
                                        enumParam4 = var263;
                                    case PreciousLoot(var264):
                                        enumParam3 = var264;
                                        enumParam4 = var264;
                                    case Meta(var265):
                                        enumParam3 = var265;
                                        enumParam4 = var265;
                                    case Perk(var266):
                                        enumParam3 = var266;
                                        enumParam4 = var266;
                                    case Skin(var267):
                                        enumParam3 = var267;
                                        enumParam4 = var267;
                                    case Head(var268):
                                        enumParam3 = var268;
                                        enumParam4 = var268;
                                    case Aspect(var269):
                                        enumParam3 = var269;
                                        enumParam4 = var269;
                                    case BossRushStatueUnlock(var270):
                                        enumParam3 = var270;
                                        enumParam4 = var270;
                                }
                                var createItemIcon = Icon.createItemIcon(enumParam4, this.perkStock);
                                if (this.game != null && this.game.hero != null && !this.game.hero.destroyed) {
                                    kind4 = inventoryItem2.kind;
                                    switch (kind4) {
                                        case Weapon(enumParam410):
                                            enumParam3 = enumParam410;
                                        case Active(enumParam411):
                                            enumParam3 = enumParam411;
                                        case Talisman(enumParam412):
                                            enumParam3 = enumParam412;
                                        case BagItem(enumParam413):
                                            enumParam3 = enumParam413;
                                        case __D_Passive:
                                            enumParam3 = null;
                                        case Consumable(enumParam414):
                                            enumParam3 = enumParam414;
                                        case PreciousLoot(enumParam415):
                                            enumParam3 = enumParam415;
                                        case Meta(enumParam416):
                                            enumParam3 = enumParam416;
                                        case Perk(enumParam417):
                                            enumParam3 = enumParam417;
                                        case Skin(enumParam418):
                                            enumParam3 = enumParam418;
                                        case Head(enumParam419):
                                            enumParam3 = enumParam419;
                                        case Aspect(enumParam420):
                                            enumParam3 = enumParam420;
                                        case BossRushStatueUnlock(enumParam421):
                                            enumParam3 = enumParam421;
                                    }
                                    hasPerkCooldownFor = this.game.hero.hasPerkCooldownFor(null, enumParam3);
                                } else {
                                    hasPerkCooldownFor = false;
                                }
                                createItemIcon.alpha = hasPerkCooldownFor ? 0.25 : this.get_maxAlpha();
                            }
                        }
                        this.perkStock.set_minWidth(this.perkStock.set_minHeight(this.game.hero.inventory.hasPerk() ? 24 : 0));
                        this.updateLifeSize(null);
                        this.onResize();
                    case Aspect(_):
                        this.aspectStock.removeChildren();
                        var n5: Int = 0;
                        var inventoryItems4: Array<tool.InventItem> = this.game.hero.inventory.items;
                        while (true) {
                            if (n5 >= inventoryItems4.length) {
                                break;
                            }
                            inventoryItem3 = inventoryItems4[n5];
                            n5++;
                            if (inventoryItem3._itemData == null) {
                                dataItem2 = Data.item;
                                kind10 = inventoryItem3.kind;
                                switch (kind10) {
                                    case Weapon(enumParam422):
                                        enumParam4 = enumParam422;
                                    case Active(enumParam423):
                                        enumParam4 = enumParam423;
                                    case Talisman(enumParam424):
                                        enumParam4 = enumParam424;
                                    case BagItem(enumParam425):
                                        enumParam4 = enumParam425;
                                    case __D_Passive:
                                        enumParam4 = null;
                                    case Consumable(enumParam426):
                                        enumParam4 = enumParam426;
                                    case PreciousLoot(enumParam427):
                                        enumParam4 = enumParam427;
                                    case Meta(enumParam428):
                                        enumParam4 = enumParam428;
                                    case Perk(enumParam429):
                                        enumParam4 = enumParam429;
                                    case Skin(enumParam430):
                                        enumParam4 = enumParam430;
                                    case Head(enumParam431):
                                        enumParam4 = enumParam431;
                                    case Aspect(enumParam432):
                                        enumParam4 = enumParam432;
                                    case BossRushStatueUnlock(enumParam433):
                                        enumParam4 = enumParam433;
                                }
                                inventoryItem3._itemData = dataItem2.byId.get(enumParam4);
                            }
                            if (inventoryItem3._itemData.group == 15) {
                                kind11 = inventoryItem3.kind;
                                switch (kind11) {
                                    case Weapon(enumParam434):
                                        enumParam4 = enumParam434;
                                    case Active(enumParam435):
                                        enumParam4 = enumParam435;
                                    case Talisman(enumParam436):
                                        enumParam4 = enumParam436;
                                    case BagItem(enumParam437):
                                        enumParam4 = enumParam437;
                                    case __D_Passive:
                                        enumParam4 = null;
                                    case Consumable(enumParam438):
                                        enumParam4 = enumParam438;
                                    case PreciousLoot(enumParam439):
                                        enumParam4 = enumParam439;
                                    case Meta(enumParam440):
                                        enumParam4 = enumParam440;
                                    case Perk(enumParam441):
                                        enumParam4 = enumParam441;
                                    case Skin(enumParam442):
                                        enumParam4 = enumParam442;
                                    case Head(enumParam443):
                                        enumParam4 = enumParam443;
                                    case Aspect(enumParam444):
                                        enumParam4 = enumParam444;
                                    case BossRushStatueUnlock(enumParam445):
                                        enumParam4 = enumParam445;
                                }
                                Icon.createItemIcon(enumParam4, this.aspectStock);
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
        inline function setPaddingLeft(f: h2d.Flow, o: h2d.Object, v: Int): Void {
            f.getProperties(o).paddingLeft = v;
        }
        inline function setPos(o: h2d.Flow, x: Float, y: Float): Void {
            o.x = x;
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
            var skillPowers: Array<Skill> = cast this.skillPowers;
            var skillPower: Skill = skillPowers[skillPowers.length - 1];
            var paddingLeft: Int = Std.int(this.get_pixelScale() * 5.0);
            this.leftFlowT.getProperties(skillPower).paddingLeft = paddingLeft;
        }
        var paddingLeft2: Int = Std.int(this.get_pixelScale() * 5.0);
        this.leftFlowT.getProperties(this.skillBackpack).paddingLeft = paddingLeft2;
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
        var value: Float = bossCellCount3.widTile * bossCellCount3.icon.scaleX;
        var text2: Text = bossCellCount3.text;
        var n: Int = Std.int(value + Std.int(text2.get_textWidth() * text2.scaleX) + Std.int(3.0 * bossCellCount3.get_pixelScale()));
        var bossCellCount2: Count = this.bossCellCount;
        var value2: Float = bossCellCount2.icon.tile.height * bossCellCount2.icon.scaleY;
        var text3: Text = bossCellCount2.text;
        var value3: Float = Std.int(text3.get_textHeight() * text3.scaleY);
        var value4: Float = (value3 < value2 ? value2 : value3);
        bossCellBG4.onResize(n, Std.int(value4));
        var bossCellBG2: UIBox = this.bossCellBG;
        var paddingRight: Int = Std.int(bossCellBG2.padH * bossCellBG2.get_pixelScale());
        this.aboveMapFlow.getProperties(this.bossCellCount).paddingRight = paddingRight;
        this.aboveMapFlow.set_minHeight({ var bossCellBG3: UIBox = this.bossCellBG; bossCellBG3.hei + Std.int(bossCellBG3.padV * bossCellBG3.get_pixelScale()) * 2; });
        this.gameTime.get_pixelScale = this.get_pixelScale;
        this.gameTime.set_textAlign(this.bossCellCount.visible ? h2d.Text.Align.Center : h2d.Text.Align.Right);
        var gameTime: Text = this.gameTime;
        var aboveMapFlowMinWidth: Null<Int> = this.aboveMapFlow.minWidth;
        var n2: Int;
        if (this.bossCellCount.visible) {
            var bossCellCount4: Count = this.bossCellCount;
            var value5: Float = bossCellCount4.widTile * bossCellCount4.icon.scaleX;
            var text4: Text = bossCellCount4.text;
            n2 = Std.int(value5 + Std.int(text4.get_textWidth() * text4.scaleX) + Std.int(3.0 * bossCellCount4.get_pixelScale()));
        } else {
            n2 = 0;
        }
        var timeWidth: Float;
        timeWidth = cast(aboveMapFlowMinWidth, Int) - n2;
        gameTime.maxWidthWanted = timeWidth;
        gameTime.onResize();
        this.gameTime.set_visible(this.minimap != null);
        this.aboveMapFlow.getProperties(this.bossCellCount).horizontalAlign = null;
        this.aboveMapFlow.getProperties(this.gameTime).horizontalAlign = null;
        this.aboveMapFlow.getProperties((this.bossCellCount.visible ? this.bossCellCount : this.gameTime : h2d.Object)).horizontalAlign = h2d.Flow.FlowAlign.Right;
        this.aboveMapFlow.reflow();
        this.curSeed.get_pixelScale = this.get_pixelScale;
        this.curSeed.set_visible(this.shouldDisplaySeed());
        if (this.minimap != null) {
            var curSeed: Text = this.curSeed;
            var seedWidth: Float;
            seedWidth = this.minimap.get_outerWid();
            curSeed.maxWidthWanted = seedWidth;
            curSeed.onResize();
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
        var keyStock: h2d.Flow = this.keyStock;
        var pixelScale2: Float = this.get_pixelScale();
        keyStock.scaleX = pixelScale2;
        keyStock.scaleY = pixelScale2;
        var perkStock: h2d.Flow = this.perkStock;
        var pixelScale3: Float = this.get_pixelScale();
        perkStock.scaleX = pixelScale3;
        perkStock.scaleY = pixelScale3;
        var aspectStock: h2d.Flow = this.aspectStock;
        var pixelScale4: Float = this.get_pixelScale();
        aspectStock.scaleX = pixelScale4;
        aspectStock.scaleY = pixelScale4;
        var bmpMod: h2d.Bitmap = this.bmpMod;
        var pixelScale5: Float = this.get_pixelScale();
        bmpMod.scaleX = pixelScale5;
        bmpMod.scaleY = pixelScale5;
        var bmpCG2: h2d.Bitmap = this.bmpCG;
        var pixelScale6: Float = this.get_pixelScale();
        bmpCG2.scaleX = pixelScale6;
        bmpCG2.scaleY = pixelScale6;
        var bmpSM2: h2d.Bitmap = this.bmpSM;
        var pixelScale7: Float = this.get_pixelScale();
        bmpSM2.scaleX = pixelScale7;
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
            var speedrunTimer: FlowBox = this.speedrunTimer;
            speedrunTimer.x = hmargin;
            speedrunTimer.y = vmargin;
        }
        this.rightFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.rightFlow.set_minWidth(this.rightFlow.set_maxWidth(wid - hmargin * 2));
        this.rightFlow.set_minHeight(this.rightFlow.set_maxHeight(hei - vmargin * 2));
        this.rightFlow.reflow();
        var rightFlow: h2d.Flow = this.rightFlow;
        rightFlow.x = hmargin;
        rightFlow.y = vmargin;
        this.topRightFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
        this.topRightFlow.set_minWidth(this.topRightFlow.set_maxWidth(wid - hmargin * 2));
        this.topRightFlow.set_minHeight(this.topRightFlow.set_maxHeight(hei - vmargin * 2));
        this.topRightFlow.reflow();
        var topRightFlow: h2d.Flow = this.topRightFlow;
        topRightFlow.x = hmargin;
        topRightFlow.y = vmargin;
        var bossLifebar2: LifeBar = this.bossLifebar;
        var n3: Int = Math.round(wid * 0.75);
        var heroLifeBar: LifeBar = this.heroLifeBar;
        var oldStateOuterHei: Float = heroLifeBar.oldState.outerHei;
        bossLifebar2.setSize(n3, Std.int((heroLifeBar.curState.outerHei - oldStateOuterHei) * heroLifeBar.stateFade + oldStateOuterHei));
        var bossLifebar3: LifeBar = this.bossLifebar;
        var x2: Float;
        if (this.scoringInfo != null) {
            var bossLifebar4: LifeBar = this.bossLifebar;
            var oldStateOuterWid: Float = bossLifebar4.oldState.outerWid;
            x2 = wid - Std.int((bossLifebar4.curState.outerWid - oldStateOuterWid) * bossLifebar4.stateFade + oldStateOuterWid) - Std.int(this.get_pixelScale() * 25.0);
        } else {
            var bossLifebar5: LifeBar = this.bossLifebar;
            var oldStateOuterWid2: Float = bossLifebar5.oldState.outerWid;
            x2 = wid - Std.int((bossLifebar5.curState.outerWid - oldStateOuterWid2) * bossLifebar5.stateFade + oldStateOuterWid2) >> 1;
        }
        bossLifebar3.x = x2;
        bossLifebar3.y = hmargin;
        this.updateSkillBgs();
        if (this.skillWeapons.length > 1 && this.customWeaponsFg != null) {
            var weaponPos: h2d.col.Point = Main.ME.localToGlobal(this.skillWeapons[0]);
            var posX: Float = weaponPos.x - Std.int(this.get_pixelScale() * 8.75);
            var posY: Float = weaponPos.y - Std.int(this.get_pixelScale() * 11.25);
            var customWeaponsFg2: h2d.Bitmap = this.customWeaponsFg;
            customWeaponsFg2.x = posX;
            customWeaponsFg2.y = posY;
            var customWeaponsFg3: h2d.Bitmap = this.customWeaponsFg;
            var pixelScale8: Float = this.get_pixelScale();
            customWeaponsFg3.scaleX = pixelScale8;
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
                var value: Float;
                value = (bossLifebar3.curState.life - oldStateLife) * bossLifebar3.stateFade + oldStateLife;
                bossLifebar3.curState.life = life;
                bossLifebar3.updateContent();
                if (!bossLifebar3.isInit) {
                    var oldStateLife2: Float;
                    oldStateLife2 = bossLifebar3.oldState.life;
                    if (value < (bossLifebar3.curState.life - oldStateLife2) * bossLifebar3.stateFade + oldStateLife2) {
                        var oldStateLife3: Float;
                        oldStateLife3 = bossLifebar3.oldState.life;
                        bossLifebar3.onHeal(value, (bossLifebar3.curState.life - oldStateLife3) * bossLifebar3.stateFade + oldStateLife3);
                    }
                    var oldStateLife4: Float;
                    oldStateLife4 = bossLifebar3.oldState.life;
                    if ((bossLifebar3.curState.life - oldStateLife4) * bossLifebar3.stateFade + oldStateLife4 < value) {
                        var oldStateLife5: Float;
                        oldStateLife5 = bossLifebar3.oldState.life;
                        bossLifebar3.onDamage(value, (bossLifebar3.curState.life - oldStateLife5) * bossLifebar3.stateFade + oldStateLife5);
                    }
                }
            }
        }
        this.heroLifeBar.lowLife = (this.game != null && this.game.hero != null && this.game.hero.getLifeRatio() <= 0.33);
        this.heroLifeBar.postUpdate();
        this.curSeed.set_visible(this.shouldDisplaySeed());
        if (this.gameTime.visible) {
            var cd2: Cooldown = this.cd;
            var value2: Float = 0.33 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.fastCheck.exists(725614592)) {
                flag = true;
            } else {
                cd2._setCd(725614592, value2, false, null);
                flag = false;
            }
            if (!flag) {
                this.gameTime.set_textColor((this.game.isGameTimeRunning() ? 5460819 : 8228778));
                var gameTime: Text;
                gameTime = this.gameTime;
                gameTime.set_text(((!this.game.isGameTimeRunning() ? "[" + GetText.inlineL113(Lang.t, "Pause", null) + "]\n" : "")) + Lang.ftime(this.game.data.gameTimeS, false, false));
                if (this.bossCellBG != null) {
                    var bossCellBG4: UIBox;
                    bossCellBG4 = this.bossCellBG;
                    var outerWidth: Int;
                    outerWidth = this.aboveMapFlow.get_outerWidth();
                    var bossCellBG2: UIBox;
                    bossCellBG2 = this.bossCellBG;
                    var x: Float;
                    x = outerWidth - (bossCellBG2.wid + Std.int(bossCellBG2.padH * bossCellBG2.get_pixelScale()) * 2);
                    var bossCellCountY: Float;
                    bossCellCountY = this.bossCellCount.y;
                    var bossCellBG3: UIBox;
                    bossCellBG3 = this.bossCellBG;
                    var y: Float;
                    y = bossCellCountY - Std.int(bossCellBG3.padV * bossCellBG3.get_pixelScale());
                    bossCellBG4.x = x;
                    bossCellBG4.y = y;
                }
            }
        }
        this.skillBackpack.set_visible(this.game != null && this.game.hero != null && this.game.hero.inventory != null && this.game.hero.inventory.hasBackpackSlot());
        this.bmpMod.set_visible(Main.ME.user != null && Main.ME.user.activeMods != null && Main.ME.user.activeMods.length > 0);
        this.bmpCG.set_visible(this.game != null && this.game.data.cgData != null);
        this.bmpSM.set_visible(this.game != null && Main.ME.options.speedrunMode);
        var flag2: Bool;
        if (this.curSeed.visible) {
            var cd3: Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            var flag3: Bool;
            if (cd3.fastCheck.exists(729808896)) {
                flag3 = true;
            } else {
                cd3._setCd(729808896, cdBaseFps, false, null);
                flag3 = false;
            }
            if (!flag3 && this.game.curLevel != null) {
                this.curSeed.set_textColor(4540523);
                this.curSeed.set_text(GetText.inlineL113(Lang.t, "Seed : ::seed::", { _seed: StringTools.lpad(Std.string(this.game.data.gameSeed), "0", 6) }));
                var curSeed: Text;
                curSeed = this.curSeed;
                var text: String;
                text = curSeed.text;
                var game: pr.Game;
                game = this.game;
                var str: String;
                str = "#" + StringTools.lpad(Std.string(game.curLevel.map.seed), "0", 6);
                var flag4: Bool;
                if (game.hero != null && game.hero.awake) {
                    var hero2: en.Hero;
                    hero2 = game.hero;
                    flag4 = hero2.life > 0 && !hero2.destroyed;
                } else {
                    flag4 = false;
                }
                var flag5: Bool;
                if (flag4) {
                    var hero3: en.Hero;
                    hero3 = game.hero;
                    var roomAt: Room;
                    if (hero3._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = (hero3._level == null ? null : hero3._level.map);
                        roomAt = levelMap.getRoomAt(hero3.cx, hero3.cy);
                    }
                    flag5 = roomAt != null;
                } else {
                    flag5 = false;
                }
                var str2: String;
                if (flag5) {
                    var hero4: en.Hero = game.hero;
                    str2 = "." + (hero4._level == null ? null : (hero4._level == null ? null : hero4._level.map).getRoomAt(hero4.cx, hero4.cy)).getShortTplName();
                } else {
                    str2 = "";
                }
                curSeed.set_text(text + ("\n" + GitVersion.SHORT_HASH + " - " + (str + str2)));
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
        var processes: Array<Pkg_libs_Process> = ([] : Array<Pkg_libs_Process>);
        for (item in Main.ME.children) {
            if (Std.is(item, TierSelect)) {
                processes.push(item);
            }
        }
        if (processes.length == 0) {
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
}
