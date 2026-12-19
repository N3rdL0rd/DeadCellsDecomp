// This file has been completely decompiled.
package ui;

import ui.SpeedrunPopUp as Pkg_libs_Cooldown_SpeedrunPopUp;
import libs.Process as Pkg_libs_Process;
import ui.Text;

import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.SpeedrunPopUp.LineSection as Pkg_ui_SpeedrunPopUp_LineSection;
import ui.SpeedrunPopUp.SpeedrunScoreLine as Pkg_ui_SpeedrunPopUp_SpeedrunScoreLine;
import ui.UIBox;
import ui.hud.Count;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class SpeedrunScoreLine extends h2d.Flow {
    public function new(parent: h2d.Object<Dynamic>, pop: Pkg_libs_Cooldown_SpeedrunPopUp, levelId: String, idx: Int, time: Float, lineHeight: Int) {
        super(parent);
        super.set_isVertical(false);
        super.set_horizontalAlign(h2d.FlowAlign.Left);
        super.set_verticalAlign(h2d.FlowAlign.Middle);
        var lvl: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(levelId);
        var anchoredDeltaT: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getAnchoredLevelDelta(levelId);
        var levelTDelta: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getLevelDelta(levelId);
        var bestLevelTime: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getLevelBestTime(levelId);
        var levelTime: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getLevelTime(levelId);
        super.set_minHeight(super.set_minHeight(lineHeight));
        var var106: Int;
        if (idx % 2 == 0) {
            var106 = Cdb.getGUIColor("spp_lineEvenColor");
        } else {
            var106 = Cdb.getGUIColor("spp_lineOddColor");
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("spp_lineColorAlpha") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "spp_lineColorAlpha";
        }
        super.set_backgroundTile(h2d.Tile.fromColor(var106, null, null, cast(v02, Float), null));
        super.set_paddingLeft(Std.int(pop.get_pixelScale() * 5.0));
        super.set_paddingRight(Std.int(pop.get_pixelScale() * 5.0));
        var var127: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var127 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var127 = hxd.Window.getInstance().get_width();
        }
        var fl_leveltext: LineSection = new LineSection(this, Std.int(var127 * 0.23), null, h2d.FlowAlign.Left, null);
        var t: Text = new Text(fl_leveltext, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        t.set_text(Lang.t.get(lvl.name, null) + "\t\t");
        var var145: Int;
        if (idx % 2 == 0) {
            var145 = Cdb.getGUIColor("shp_levelColorOdd");
        } else {
            var145 = Cdb.getGUIColor("shp_levelColorEven");
        }
        t.set_textColor(var145);
        var var152: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var152 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var152 = hxd.Window.getInstance().get_width();
        }
        var fl_bestLevelTime: LineSection = new LineSection(this, Std.int(var152 * 0.11), null, h2d.FlowAlign.Middle, null);
        var tBestLevelTime: Text = new Text(fl_bestLevelTime, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        tBestLevelTime.set_text(Lang.sprTime(Math.abs(cast(bestLevelTime, Float)), true, false));
        tBestLevelTime.set_textColor(Cdb.getGUIColor("shp_bestTimeTextColor"));
        fl_bestLevelTime.set_backgroundTile(h2d.Tile.fromColor(0, null, null, 0.2, null));
        tBestLevelTime.set_textAlign(h2d.Align.Left);
        var var185: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var185 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var185 = hxd.Window.getInstance().get_width();
        }
        var fl_LevelTime: LineSection = new LineSection(this, Std.int(var185 * 0.11), null, h2d.FlowAlign.Middle, null);
        var tLevelTime: Text = new Text(fl_LevelTime, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        tLevelTime.set_text(Lang.sprTime(cast(levelTime, Float), true, false));
        tLevelTime.set_textAlign(h2d.Align.Left);
        if (cast(levelTDelta, Float) <= 0.0) {
            tLevelTime.set_textColor(Cdb.getGUIColor("shp_bestTimeTextColor"));
        } else {
            tLevelTime.set_textColor(Cdb.getGUIColor("shp_badTimeTextColor"));
        }
        var var217: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var217 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var217 = hxd.Window.getInstance().get_width();
        }
        var fl_textDelta: LineSection = new LineSection(this, Std.int(var217 * 0.11), null, h2d.FlowAlign.Middle, null);
        var tTimeDelta: Text = new Text(fl_textDelta, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        tTimeDelta.set_textAlign(h2d.Align.Left);
        if (anchoredDeltaT != null && anchoredDeltaT != (cast 0)) {
            tTimeDelta.set_text((cast(anchoredDeltaT, Float) >= 0.0 ? "+ " : "- ") + Lang.sprTime(Math.abs(cast(anchoredDeltaT, Float)), true, false));
            if (cast(anchoredDeltaT, Float) < 0.0) {
                tTimeDelta.set_textColor(Cdb.getGUIColor("shp_goodTimeTextColor"));
            } else {
                tTimeDelta.set_textColor(Cdb.getGUIColor("shp_badTimeTextColor"));
            }
        } else {
            tTimeDelta.set_text("---");
        }
        var var258: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var258 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var258 = hxd.Window.getInstance().get_width();
        }
        var fl_timeBestText: LineSection = new LineSection(this, Std.int(var258 * 0.12), Lang.sprTime(cast(pr.Game.ME.user.userStats.speedrunData.getAnchoredLevelBestTime(levelId), Float), true, false), h2d.FlowAlign.Middle, 1.1);
        fl_timeBestText.t.set_textColor(Cdb.getGUIColor("shp_bestTimeTextColor"));
        fl_timeBestText.set_backgroundTile(h2d.Tile.fromColor(0, null, null, 0.2, null));
        var var292: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var292 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var292 = hxd.Window.getInstance().get_width();
        }
        var fl_timeText: LineSection = new LineSection(this, Std.int(var292 * 0.12), Lang.sprTime(time, true, false), null, 1.1);
        if (cast(levelTDelta, Float) <= 0.0) {
            fl_timeText.t.set_textColor(Cdb.getGUIColor("shp_bestTimeTextColor"));
        } else {
            if (cast(anchoredDeltaT, Float) < 0.0) {
                fl_timeText.t.set_textColor(Cdb.getGUIColor("shp_goodTimeTextColor"));
            } else {
                fl_timeText.t.set_textColor(Cdb.getGUIColor("shp_badTimeTextColor"));
            }
        }
        fl_leveltext.set_minHeight(fl_leveltext.set_minHeight(lineHeight));
        fl_bestLevelTime.set_minHeight(fl_bestLevelTime.set_minHeight(lineHeight));
        fl_LevelTime.set_minHeight(fl_LevelTime.set_minHeight(lineHeight));
        fl_textDelta.set_minHeight(fl_textDelta.set_minHeight(lineHeight));
        fl_timeText.set_minHeight(fl_timeText.set_minHeight(lineHeight));
        fl_timeBestText.set_minHeight(fl_timeBestText.set_minHeight(lineHeight));
        super.reflow();
        fl_leveltext.reflow();
        fl_bestLevelTime.reflow();
        fl_LevelTime.reflow();
        fl_textDelta.reflow();
        fl_timeText.reflow();
        fl_timeBestText.reflow();
    }
}

class LineSection extends h2d.Flow {
    public var t: Text;

    public function new(parent: h2d.Object<Dynamic>, width: Int, text: String, hAlign: h2d.FlowAlign, textSize: Null<Float>) {
        if (hAlign == null) {
            hAlign = h2d.FlowAlign.Right;
        }
        if (textSize == null) {
            textSize = 1.0;
        }
        super(parent);
        super.set_isVertical(false);
        super.set_horizontalAlign(hAlign);
        super.set_verticalAlign(h2d.FlowAlign.Middle);
        super.set_minWidth(super.set_maxWidth(width));
        if (text != null) {
            this.t = new Text(this, null, null, textSize, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
            this.t.set_text(text);
        }
    }
}

class SpeedrunPopUp extends Process {
    public var bg: h2d.Graphics;
    public var blackBG: HSprite;
    public var fb: FlowBox;
    public var title: Text;
    public var line: HSprite;
    public var fControl: h2d.Flow;
    public var fl_scoreLines: h2d.Flow;
    public var clYes: ControlLabel;
    public var mask: h2d.Mask;
    public var controller: tool.Controller.ControllerAccess;
    public var validSfx: hxd.res.Sound;
    public var closing: Bool;
    public var onEnd: (Void -> Void);
    public var lineWidth: Float;
    public var onEndDone: Bool;
    public var bossCellCount: Count;
    public var lines: Array<Pkg_ui_SpeedrunPopUp_SpeedrunScoreLine>;

    public function new(onEnd: (Void -> Void)) {
        this.lines = ([] : Array<Pkg_ui_SpeedrunPopUp_SpeedrunScoreLine>);
        this.onEndDone = false;
        this.lineWidth = 0.8;
        this.closing = false;
        super(Main.ME);
        this.onEnd = onEnd;
        var var18: hxd.res.Sound;
        if (this.validSfx == null) {
            var18 = (cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            var18 = this.validSfx;
        }
        this.validSfx = var18;
        this.bg = new h2d.Graphics(null);
        this.parent.root.addChildAt(this.bg, Const.ROOT_DP_CINE_BARS);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MAX);
        this.controller = Boot.ME.controller.createAccess("speedrunPopUp", true);
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.blackBG = hSprite;
        var blackBGColor: h3d.Vector = this.blackBG.color;
        var var38: Null<Float> = 1.0;
        if (var38 == null) {
            var38 = 1.0;
        }
        var var40: Int = Std.int(cast(var38, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (var40 >> 16 & 255) / 255.0;
        blackBGColor.y = (var40 >> 8 & 255) / 255.0;
        blackBGColor.z = (var40 & 255) / 255.0;
        blackBGColor.w = (var40 >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.8;
        this.fb = FlowBox.createBoxInfo(this.root, 1, 3, 0, 0.5);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fb.set_verticalAlign(h2d.FlowAlign.Middle);
        this.fb.set_horizontalSpacing(Std.int(this.get_pixelScale() * 2.0));
        var fl_title: h2d.Flow = new h2d.Flow(this.fb);
        this.title = Assets.makeText(GetText.inlineL113(Lang.t, "U34_SPEEDRUN_POPUP", null), 16777215, true, fl_title);
        fl_title.set_isVertical(false);
        fl_title.set_horizontalAlign(h2d.FlowAlign.Middle);
        fl_title.set_verticalAlign(h2d.FlowAlign.Middle);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_title.set_minWidth(fl_title.set_maxWidth(Std.int(var40 * this.lineWidth)));
        this.bossCellCount = new Count(Assets.fx.getTile("bossCellHud", 0, (null : libs.heaps.slib.TileFlipMode)), null);
        this.bossCellCount.text.set_textColor(16412813);
        fl_title.addChild(this.bossCellCount);
        fl_title.getProperties(this.bossCellCount).horizontalAlign = h2d.FlowAlign.Right;
        fl_title.getProperties(this.bossCellCount).verticalAlign = h2d.FlowAlign.Top;
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 5.0));
        var fl_score: h2d.Flow = new h2d.Flow(this.fb);
        fl_score.set_isVertical(false);
        fl_score.set_horizontalAlign(h2d.FlowAlign.Left);
        fl_score.set_verticalAlign(h2d.FlowAlign.Middle);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_score.set_minWidth(fl_score.set_maxWidth(Std.int(var40 * this.lineWidth)));
        var40 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var40 = hxd.Window.getInstance().get_height();
        }
        fl_score.set_minHeight(fl_score.set_minHeight(Std.int(var40 * 0.08)));
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        var fl_leveltext: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(var40 * 0.23), GetText.inlineL113(Lang.t, "U34_SPEEDRUN_LEVEL", null), h2d.FlowAlign.Left, null);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        var fl_bestLevelTime: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(var40 * 0.11), GetText.inlineL113(Lang.t, "U34_SPEEDRUN_BLVLT", null), h2d.FlowAlign.Middle, null);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        var fl_LevelTime: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(var40 * 0.11), GetText.inlineL113(Lang.t, "U34_SPEEDRUN_LVLT", null), h2d.FlowAlign.Middle, null);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        var fl_textDelta: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(var40 * 0.11), GetText.inlineL113(Lang.t, "U34_SPEEDRUN_DT", null), h2d.FlowAlign.Middle, null);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        var fl_timeBestText: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(var40 * 0.12), GetText.inlineL113(Lang.t, "U34_SPEEDRUN_BTIME", null), h2d.FlowAlign.Middle, null);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        var fl_timeText: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(var40 * 0.12), GetText.inlineL113(Lang.t, "U34_SPEEDRUN_TIME", null), h2d.FlowAlign.Right, null);
        fl_title.reflow();
        fl_score.reflow();
        fl_leveltext.reflow();
        fl_bestLevelTime.reflow();
        fl_LevelTime.reflow();
        fl_textDelta.reflow();
        fl_timeBestText.reflow();
        fl_timeText.reflow();
        var fl_scoreLinesContainer: h2d.Flow = new h2d.Flow(this.fb);
        fl_scoreLinesContainer.set_horizontalAlign(h2d.FlowAlign.Middle);
        fl_scoreLinesContainer.set_verticalAlign(h2d.FlowAlign.Middle);
        fl_scoreLinesContainer.set_isVertical(true);
        if (pr.Game.ME != null && pr.Game.ME.user.userStats.speedrunData != null) {
            var idx: Int = 0;
            var mainLevels: Array<{ var id: String; var t: Float; }> = cast pr.Game.ME.data.gameTimePerLevel;
            var var343: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var343 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var343 = hxd.Window.getInstance().get_width();
            }
            var var345: Float = var343;
            var var348: Int = Std.int(var345 * (this.lineWidth * 1.02));
            var var352: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var352 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var352 = hxd.Window.getInstance().get_height();
            }
            this.mask = new h2d.Mask(var348, Std.int(var352 * 0.58), null);
            fl_scoreLinesContainer.addChild(this.mask);
            var interactive: h2d.Interactive = new h2d.Interactive(this.mask.width, this.mask.height, this.mask, null);
            this.fl_scoreLines = new h2d.Flow(this.mask);
            this.fl_scoreLines.set_horizontalAlign(h2d.FlowAlign.Middle);
            this.fl_scoreLines.set_verticalAlign(h2d.FlowAlign.Middle);
            this.fl_scoreLines.set_isVertical(true);
            for (t in mainLevels) {
                if (t.t > 0.0) {
                    var fl_scoreLines2: h2d.Flow;
                    fl_scoreLines2 = this.fl_scoreLines;
                    var tId: String;
                    tId = t.id;
                    var tT: Float;
                    tT = t.t;
                    var var387: Int;
                    if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                        var387 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                    } else {
                        var387 = hxd.Window.getInstance().get_height();
                    }
                    var parentFlow: Pkg_ui_SpeedrunPopUp_SpeedrunScoreLine;
                    parentFlow = new Pkg_ui_SpeedrunPopUp_SpeedrunScoreLine(fl_scoreLines2, this, tId, idx, tT, Std.int(var387 * 0.075));
                    this.lines.push(parentFlow);
                    var var397: Int;
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        var397 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var397 = hxd.Window.getInstance().get_width();
                    }
                    var maxWidth: Null<Int>;
                    maxWidth = parentFlow.set_maxWidth(Std.int(var397 * this.lineWidth));
                    parentFlow.set_minWidth(maxWidth);
                    idx++;
                }
            }
            interactive.onWheel = function(e: hxd.Event) {
        if (this.needScroll()) {
            if (e.wheelDelta > 0.0) {
                this.scroll(true);
            } else {
                if (e.wheelDelta < 1.0) {
                    this.scroll(false);
                }
            }
        }
    };
        }
        fl_scoreLinesContainer.reflow();
        this.fl_scoreLines.reflow();
        var clScroll: ControlLabel = new ControlLabel([26, 27], Lang.t.untranslated(""), null, null, null, null);
        this.fb.addChild(clScroll);
        var fl_total: h2d.Flow = new h2d.Flow(this.fb);
        fl_total.set_isVertical(false);
        fl_total.set_verticalAlign(h2d.FlowAlign.Middle);
        fl_total.set_horizontalAlign(h2d.FlowAlign.Left);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_total.set_minWidth(fl_total.set_maxWidth(Std.int(var40 * this.lineWidth)));
        var40 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var40 = hxd.Window.getInstance().get_height();
        }
        fl_total.set_minHeight(fl_total.set_minHeight(Std.int(var40 * 0.08)));
        fl_total.set_paddingLeft(Std.int(this.get_pixelScale() * 5.0));
        fl_total.set_paddingRight(Std.int(this.get_pixelScale() * 5.0));
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_leveltext = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(var40 * 0.23), GetText.inlineL113(Lang.t, "U34_SPEEDRUN_TOTAL", null), h2d.FlowAlign.Left, 1.15);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_bestLevelTime = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(var40 * 0.11), Lang.sprTime(pr.Game.ME.user.userStats.speedrunData.getRunSumOfBest(), true, false), h2d.FlowAlign.Middle, 1.15);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_LevelTime = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(var40 * 0.11), " ", h2d.FlowAlign.Middle, null);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_textDelta = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(var40 * 0.11), " ", h2d.FlowAlign.Middle, null);
        var time: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getBestRunTime(pr.Game.ME.user.br_numActivated());
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        var var514: Float = var40 * 0.12;
        var40 = Std.int(var514);
        var var519: String;
        if (time != null && cast(time, Float) > 0.0) {
            var519 = Lang.sprTime(cast(time, Float), true, false);
        } else {
            var519 = "-----";
        }
        new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, var40, var519, h2d.FlowAlign.Middle, 1.15);
        var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (var40 > 0) {
            var40 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var40 = hxd.Window.getInstance().get_width();
        }
        fl_timeText = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(var40 * 0.12), Lang.sprTime(pr.Game.ME.data.gameTimeS, true, false), h2d.FlowAlign.Right, 1.15);
        var fb2: FlowBox = this.fb;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fb2 != null) {
            fb2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.line = hSprite2;
        this.line.alpha = 0.2;
        this.fb.addSpacing(Std.int(this.get_pixelScale() * 14.0));
        this.fControl = new h2d.Flow(null);
        this.clYes = new ControlLabel([14], "", null, null, null, null);
        this.clYes.set_enableInteractive(true);
        this.clYes.interactive.set_cursor(hxd.Cursor.Button);
        this.clYes.interactive.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            Audio.ME.playUIEvent(this.validSfx, null);
            this.close();
        }
    };
        this.fControl.addChild(this.clYes);
        this.fControl.onBeforeReflow = () -> this.clYes.reflow();
        this.fControl.onAfterReflow = function() {
        var arg0FControl: h2d.Flow = this.fControl;
        var var7: Float = this.fb.get_outerWidth() - this.fControl.get_outerWidth() >> 1;
        var fbBox: UIBox = this.fb.box;
        var var27: Int = fbBox.hei + Std.int(fbBox.padV * fbBox.get_pixelScale()) * 2 - this.fControl.get_outerHeight();
        var var31: Int = Std.int(this.get_pixelScale() * 7.0);
        arg0FControl.posChanged = true;
        arg0FControl.x = var7;
        arg0FControl.posChanged = true;
        arg0FControl.y = var27 - var31;
    };
        this.fb.addChild(this.fControl);
        this.fb.getProperties(this.fControl).set_isAbsolute(true);
        this.onResize();
        var fb3: FlowBox = this.fb;
        var var595: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var595 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var595 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y += var595;
        var tw2: Tweenie = this.tw;
        var var137: (Void -> Dynamic) = () -> this.fb.y;
        var var600: (Void -> Float);
        if (var137 == null) {
            var600 = null;
        } else {
            var600 = () -> cast(var137(), Float);
        }
        var var138: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var139: ((Float) -> Void);
        var139 = var138;
        var fbY: Float = this.fb.y;
        var var608: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var608 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var608 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var600, var139, null, fbY - var608, 200.0);
    }

    public function needScroll(): Bool {
        return this.fl_scoreLines.get_outerHeight() > this.mask.height;
    }

    public function scroll(up: Bool): Void {
        if (up) {
            var fl_scoreLines2: h2d.Flow = this.fl_scoreLines;
            var var15: Float = fl_scoreLines2.y - Std.int(this.get_pixelScale() * 30.0);
            fl_scoreLines2.posChanged = true;
            fl_scoreLines2.y = var15;
        } else {
            var fl_scoreLines3: h2d.Flow = this.fl_scoreLines;
            var var24: Float = fl_scoreLines3.y + Std.int(this.get_pixelScale() * 30.0);
            fl_scoreLines3.posChanged = true;
            fl_scoreLines3.y = var24;
        }
        var fl_scoreLinesY: Float = this.fl_scoreLines.y;
        if (fl_scoreLinesY > 0.0) {
            var fl_scoreLines4: h2d.Flow = this.fl_scoreLines;
            fl_scoreLines4.posChanged = true;
            fl_scoreLines4.y = 0.0;
        }
        var fl_scoreLinesY2: Float = this.fl_scoreLines.y;
        if (fl_scoreLinesY2 < -this.fl_scoreLines.get_outerHeight() + this.mask.height) {
            var fl_scoreLines5: h2d.Flow = this.fl_scoreLines;
            var outerHeight: Int = this.fl_scoreLines.get_outerHeight();
            var maskHeight: Int = this.mask.height;
            fl_scoreLines5.posChanged = true;
            fl_scoreLines5.y = -outerHeight + maskHeight;
        }
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.bg != null) {
            this.bg.clear();
            this.bg.beginFill(0);
            var bg2: h2d.Graphics = this.bg;
            var var39: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var39 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var39 = hxd.Window.getInstance().get_width();
            }
            var var12: Float = var39;
            var var44: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var44 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var44 = hxd.Window.getInstance().get_height();
            }
            bg2.drawRect(0.0, 0.0, var12, var44);
            this.bg.endFill();
        }
        this.bossCellCount.setValue(pr.Game.ME.user.br_numActivated());
        this.bossCellCount.set_visible(pr.Game.ME.user.br_hasAnyActivated());
        this.bossCellCount.get_pixelScale = this.get_pixelScale;
        this.bossCellCount.onResize();
        var blackBG2: HSprite = this.blackBG;
        var var60: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var60 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var60 = hxd.Window.getInstance().get_width();
        }
        blackBG2.posChanged = true;
        blackBG2.scaleX = var60;
        var blackBG3: HSprite = this.blackBG;
        var var69: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var69 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var69 = hxd.Window.getInstance().get_height();
        }
        blackBG3.posChanged = true;
        blackBG3.scaleY = var69;
        var line2: HSprite = this.line;
        var var78: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var78 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var78 = hxd.Window.getInstance().get_width();
        }
        line2.posChanged = true;
        line2.scaleX = var78 * 0.4;
        var line3: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line3.posChanged = true;
        line3.scaleY = pixelScale;
        this.title.onResize();
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var var92: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var92 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var92 = hxd.Window.getInstance().get_width();
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(var92 * 0.45)));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        var var105: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var105 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var105 = hxd.Window.getInstance().get_width();
        }
        var var111: Float = var105 - this.fb.get_outerWidth() >> 1;
        var var116: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var116 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var116 = hxd.Window.getInstance().get_height();
        }
        var var120: Int = var116 - this.fb.get_outerHeight();
        fb4.posChanged = true;
        fb4.x = var111;
        fb4.posChanged = true;
        fb4.y = var120 >> 1;
        this.fControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * 20.0));
        this.fControl.reflow();
        for (l in this.lines) {
            l.reflow();
        }
    }

    public function close(): Void {
        if (this.mask != null) {
            var mask2: h2d.Mask = this.mask;
            if (mask2 != null && mask2.parent != null) {
                mask2.parent.removeChild(mask2);
            }
            this.mask = null;
        }
        if (this.bg != null) {
            var bg2: h2d.Graphics = this.bg;
            if (bg2 != null && bg2.parent != null) {
                bg2.parent.removeChild(bg2);
            }
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> this.blackBG.alpha;
        var var10: (Void -> Float);
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = (_setV) -> this.blackBG.alpha = cast(_setV, Float);
        var var12: ((Float) -> Void);
        var12 = var11;
        var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, null, 0.0, 200.0);
        var tw3: Tweenie = this.tw;
        var var49: (Void -> Dynamic) = () -> this.fb.y;
        var var50: (Void -> Float);
        if (var49 == null) {
            var50 = null;
        } else {
            var50 = () -> cast(var49(), Float);
        }
        var var51: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var52: ((Float) -> Void);
        var52 = var51;
        var fbY: Float = this.fb.y;
        var var56: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var56 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var56 = hxd.Window.getInstance().get_height();
        }
        _tween = Tweenie.inlineL357(tw3, var50, var52, null, fbY + var56, 200.0);
        var cd2: Cooldown = this.cd;
        var var65: Float = 0.2 * this.cd.baseFps;
        var destroy2: (Void -> Void) = this.destroy;
        var var69: Float = Math.ffloor(var65 * 1000.0) / 1000.0;
        var var28: CdInst = cd2._getCdObject(268435456);
        if (var28 == null || !(var69 < var28.frames) || !false) {
            if (var69 <= 0.0) {
                if (var28 != null) {
                    cd2.cdList.remove(var28);
                    var28.frames = 0.0;
                    var28.cb = null;
                    cd2.fastCheck.remove(var28.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (var28 != null) {
                    var28.frames = var69;
                } else {
                    cd2.cdList.push(new CdInst(268435456, var69));
                }
            }
            if (destroy2 != null) {
                if (var69 <= 0.0) {
                    destroy2();
                } else {
                    var var86: CdInst;
                    var86 = cd2._getCdObject(268435456);
                    if (var86 == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    var86.cb = destroy2;
                }
            }
        }
        if (!this.onEndDone && this.onEnd != null) {
            this.onEndDone = true;
            this.onEnd();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (!this.onEndDone && this.onEnd != null) {
            this.onEndDone = true;
            this.onEnd();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        var blackBG2: HSprite = this.blackBG;
        if (blackBG2 != null && blackBG2.parent != null) {
            blackBG2.parent.removeChild(blackBG2);
        }
        var fb2: FlowBox = this.fb;
        if (fb2 != null && fb2.parent != null) {
            fb2.parent.removeChild(fb2);
        }
        var fControl2: h2d.Flow = this.fControl;
        if (fControl2 != null && fControl2.parent != null) {
            fControl2.parent.removeChild(fControl2);
        }
        var clYes2: ControlLabel = this.clYes;
        if (clYes2 != null && clYes2.parent != null) {
            clYes2.parent.removeChild(clYes2);
        }
    }

    public override function update(): Void {
        super.update();
        if (this.controller != null) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var var123: Bool;
            if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller5.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[14]) && !parent3.padIsPressed(parent3.get_bindings().padB[14]) && !parent3.padIsPressed(parent3.get_bindings().padC[14])) {
                    var var89: Int;
                    var89 = parent3.get_bindings().primary[14];
                    var var97: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var89 >= 0) {
                        var97 = hxd.Key.isPressed(var89);
                    } else {
                        var97 = false;
                    }
                    var var20: Bool;
                    if (!var97) {
                        var var101: Int;
                        var101 = parent3.get_bindings().secondary[14];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var101 >= 0) {
                            var20 = hxd.Key.isPressed(var101);
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                    if (!var20) {
                        var var113: Int;
                        var113 = parent3.get_bindings().third[14];
                        var var22: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var113 >= 0) {
                            var22 = hxd.Key.isPressed(var113);
                        } else {
                            var22 = false;
                        }
                        var123 = var22;
                    } else {
                        var123 = true;
                    }
                } else {
                    var123 = true;
                }
            } else {
                var123 = false;
            }
            if (var123) {
                Audio.ME.playUIEvent(this.validSfx, null);
                if (this.onEnd != null) {
                    this.onEndDone = true;
                    this.onEnd();
                }
                this.close();
                return;
            }
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var206: Bool;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent4: tool.Controller;
                parent4 = controller2.parent;
                if (!parent4.padIsDown(parent4.get_bindings().padA[27]) && !parent4.padIsDown(parent4.get_bindings().padB[27]) && !parent4.padIsDown(parent4.get_bindings().padC[27])) {
                    var var169: Int;
                    var169 = parent4.get_bindings().primary[27];
                    var var179: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var169 >= 0) {
                        var179 = hxd.Key.isDown(var169);
                    } else {
                        var179 = false;
                    }
                    var var192: Bool;
                    if (!var179) {
                        var var183: Int;
                        var183 = parent4.get_bindings().secondary[27];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var183 >= 0) {
                            var192 = hxd.Key.isDown(var183);
                        } else {
                            var192 = false;
                        }
                    } else {
                        var192 = true;
                    }
                    if (!var192) {
                        var var196: Int;
                        var196 = parent4.get_bindings().third[27];
                        var var31: Bool;
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var196 >= 0) {
                            var31 = hxd.Key.isDown(var196);
                        } else {
                            var31 = false;
                        }
                        var206 = var31;
                    } else {
                        var206 = true;
                    }
                } else {
                    var206 = true;
                }
            } else {
                var206 = false;
            }
            var var396: Bool;
            if (!var206) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var var211: Int;
                var211 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int>;
                cameraSticks = controller3.getCameraSticks(true);
                var rightDeadZone2: Null<Float>;
                rightDeadZone2 = controller3.rightDeadZone;
                var var229: Float;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller3.parent;
                    var var232: Int;
                    var232 = parent5.get_bindings().primary[31];
                    var var241: Bool;
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var232 >= 0) {
                        var241 = hxd.Key.isDown(var232);
                    } else {
                        var241 = false;
                    }
                    var var254: Bool;
                    if (!var241) {
                        var var245: Int;
                        var245 = parent5.get_bindings().secondary[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var245 >= 0) {
                            var254 = hxd.Key.isDown(var245);
                        } else {
                            var254 = false;
                        }
                    } else {
                        var254 = true;
                    }
                    var var41: Bool;
                    if (!var254) {
                        var var258: Int;
                        var258 = parent5.get_bindings().third[31];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var258 >= 0) {
                            var41 = hxd.Key.isDown(var258);
                        } else {
                            var41 = false;
                        }
                    } else {
                        var41 = true;
                    }
                    if (!(!var41 && !parent5.padIsDown(parent5.get_bindings().padA[31]) && !parent5.padIsDown(parent5.get_bindings().padB[31])) || parent5.padIsDown(parent5.get_bindings().padC[31])) {
                        var229 = -1.0 * var211;
                    } else {
                        var parent2: tool.Controller;
                        parent2 = controller3.parent;
                        var var297: Int;
                        var297 = parent2.get_bindings().primary[29];
                        var var307: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var297 >= 0) {
                            var307 = hxd.Key.isDown(var297);
                        } else {
                            var307 = false;
                        }
                        var var43: Bool;
                        if (!var307) {
                            var var311: Int;
                            var311 = parent2.get_bindings().secondary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var311 >= 0) {
                                var43 = hxd.Key.isDown(var311);
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                        var var45: Bool;
                        if (!var43) {
                            var var323: Int;
                            var323 = parent2.get_bindings().third[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var323 >= 0) {
                                var45 = hxd.Key.isDown(var323);
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = true;
                        }
                        if (!(!var45 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                            var229 = 1.0 * var211;
                        } else {
                            if (controller3.parent.gc == null) {
                                var229 = 0.0;
                            } else {
                                var var361: Float;
                                var361 = 0.0;
                                for (var365 in cameraSticks) {
                                    var parentGc: GamePad;
                                    parentGc = controller3.parent.gc;
                                    var var371: Float;
                                    if (rightDeadZone2 == null) {
                                        var371 = -1.0;
                                    } else {
                                        var var372: Float;
                                        var372 = cast(rightDeadZone2, Float);
                                        var371 = (var372 < 0.0 ? 0.0 : (var372 > 1.0 ? 1.0 : var372));
                                    }
                                    var var390: Float;
                                    if (parentGc.device != null) {
                                        var var375: Int;
                                        var375 = GamePad.MAPPING[var365];
                                        var var384: Float;
                                        if (var375 > -1 && var375 < parentGc.device.values.length) {
                                            var384 = parentGc.device.values[var375];
                                        } else {
                                            var384 = 0.0;
                                        }
                                        var var389: Float;
                                        if (var371 < 0.0) {
                                            var389 = parentGc.deadZone;
                                        } else {
                                            var389 = var371;
                                        }
                                        var390 = (-var389 < var384 && var384 < var389 ? 0.0 : var384);
                                    } else {
                                        var390 = 0.0;
                                    }
                                    var361 += var390;
                                }
                                var229 = var361 * var211;
                            }
                        }
                    }
                } else {
                    var229 = 0.0;
                }
                var396 = var229 < 0.0;
            } else {
                var396 = true;
            }
            if (var396) {
                this.scroll(true);
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var478: Bool;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                var parent6: tool.Controller;
                parent6 = controller6.parent;
                if (!parent6.padIsDown(parent6.get_bindings().padA[26]) && !parent6.padIsDown(parent6.get_bindings().padB[26]) && !parent6.padIsDown(parent6.get_bindings().padC[26])) {
                    var var439: Int;
                    var439 = parent6.get_bindings().primary[26];
                    var var449: Bool;
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var439 >= 0) {
                        var449 = hxd.Key.isDown(var439);
                    } else {
                        var449 = false;
                    }
                    var var463: Bool;
                    if (!var449) {
                        var var453: Int;
                        var453 = parent6.get_bindings().secondary[26];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var453 >= 0) {
                            var463 = hxd.Key.isDown(var453);
                        } else {
                            var463 = false;
                        }
                    } else {
                        var463 = true;
                    }
                    if (!var463) {
                        var var467: Int;
                        var467 = parent6.get_bindings().third[26];
                        var var477: Bool;
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var467 >= 0) {
                            var477 = hxd.Key.isDown(var467);
                        } else {
                            var477 = false;
                        }
                        var478 = var477;
                    } else {
                        var478 = true;
                    }
                } else {
                    var478 = true;
                }
            } else {
                var478 = false;
            }
            var var691: Bool;
            if (!var478) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var var486: Int;
                var486 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller4.getCameraSticks(true);
                var rightDeadZone3: Null<Float>;
                rightDeadZone3 = controller4.rightDeadZone;
                var var505: Float;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    var parent7: tool.Controller;
                    parent7 = controller4.parent;
                    var var510: Int;
                    var510 = parent7.get_bindings().primary[31];
                    var var520: Bool;
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var510 >= 0) {
                        var520 = hxd.Key.isDown(var510);
                    } else {
                        var520 = false;
                    }
                    var var534: Bool;
                    if (!var520) {
                        var var524: Int;
                        var524 = parent7.get_bindings().secondary[31];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var524 >= 0) {
                            var534 = hxd.Key.isDown(var524);
                        } else {
                            var534 = false;
                        }
                    } else {
                        var534 = true;
                    }
                    var var548: Bool;
                    if (!var534) {
                        var var538: Int;
                        var538 = parent7.get_bindings().third[31];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var538 >= 0) {
                            var548 = hxd.Key.isDown(var538);
                        } else {
                            var548 = false;
                        }
                    } else {
                        var548 = true;
                    }
                    if (!(!var548 && !parent7.padIsDown(parent7.get_bindings().padA[31]) && !parent7.padIsDown(parent7.get_bindings().padB[31])) || parent7.padIsDown(parent7.get_bindings().padC[31])) {
                        var505 = -1.0 * var486;
                    } else {
                        var parent8: tool.Controller;
                        parent8 = controller4.parent;
                        var var580: Int;
                        var580 = parent8.get_bindings().primary[29];
                        var var590: Bool;
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var580 >= 0) {
                            var590 = hxd.Key.isDown(var580);
                        } else {
                            var590 = false;
                        }
                        var var57: Bool;
                        if (!var590) {
                            var var594: Int;
                            var594 = parent8.get_bindings().secondary[29];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var594 >= 0) {
                                var57 = hxd.Key.isDown(var594);
                            } else {
                                var57 = false;
                            }
                        } else {
                            var57 = true;
                        }
                        var var58: Bool;
                        if (!var57) {
                            var var607: Int;
                            var607 = parent8.get_bindings().third[29];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var607 >= 0) {
                                var58 = hxd.Key.isDown(var607);
                            } else {
                                var58 = false;
                            }
                        } else {
                            var58 = true;
                        }
                        if (!(!var58 && !parent8.padIsDown(parent8.get_bindings().padA[29]) && !parent8.padIsDown(parent8.get_bindings().padB[29])) || parent8.padIsDown(parent8.get_bindings().padC[29])) {
                            var505 = 1.0 * var486;
                        } else {
                            if (controller4.parent.gc == null) {
                                var505 = 0.0;
                            } else {
                                var var647: Float;
                                var647 = 0.0;
                                for (var651 in cameraSticks2) {
                                    var parentGc2: GamePad;
                                    parentGc2 = controller4.parent.gc;
                                    var var658: Float;
                                    if (rightDeadZone3 == null) {
                                        var658 = -1.0;
                                    } else {
                                        var var659: Float;
                                        var659 = cast(rightDeadZone3, Float);
                                        var658 = (var659 < 0.0 ? 0.0 : (var659 > 1.0 ? 1.0 : var659));
                                    }
                                    var var685: Float;
                                    if (parentGc2.device != null) {
                                        var var667: Int;
                                        var667 = GamePad.MAPPING[var651];
                                        var var677: Float;
                                        if (var667 > -1 && var667 < parentGc2.device.values.length) {
                                            var677 = parentGc2.device.values[var667];
                                        } else {
                                            var677 = 0.0;
                                        }
                                        var var682: Float;
                                        if (var658 < 0.0) {
                                            var682 = parentGc2.deadZone;
                                        } else {
                                            var682 = var658;
                                        }
                                        var685 = (-var682 < var677 && var677 < var682 ? 0.0 : var677);
                                    } else {
                                        var685 = 0.0;
                                    }
                                    var647 += var685;
                                }
                                var505 = var647 * var486;
                            }
                        }
                    }
                } else {
                    var505 = 0.0;
                }
                var691 = var505 > 0.0;
            } else {
                var691 = true;
            }
            if (var691) {
                this.scroll(false);
            }
        }
    }
}
