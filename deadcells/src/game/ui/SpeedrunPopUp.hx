// This file has been completely decompiled.
package ui;

import tool.GameAction;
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
import tool.SpeedrunData.TimedId;

class SpeedrunScoreLine extends h2d.Flow {
    public function new(parent: h2d.Object, pop: Pkg_libs_Cooldown_SpeedrunPopUp, levelId: String, idx: Int, time: Float, lineHeight: Int) {
        super(parent);
        super.set_isVertical(false);
        super.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
        super.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var lvl = Data.level.byId.get(levelId);
        var anchoredDeltaT: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getAnchoredLevelDelta(levelId);
        var levelTDelta: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getLevelDelta(levelId);
        var bestLevelTime: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getLevelBestTime(levelId);
        var levelTime: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getLevelTime(levelId);
        super.set_minHeight(super.set_minHeight(lineHeight));
        var guiColor: Int = (idx % 2 == 0 ? Cdb.getGUIColor("spp_lineEvenColor") : Cdb.getGUIColor("spp_lineOddColor"));
        var layoutKey: String = "spp_lineColorAlpha";
        var v02: Null<Float> = Data.gui.byId.get(layoutKey).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        super.set_backgroundTile(h2d.Tile.fromColor(guiColor, null, null, cast(v02, Float), null));
        super.set_paddingLeft(Std.int(pop.pixelScale * 5.0));
        super.set_paddingRight(Std.int(pop.pixelScale * 5.0));
        var fl_leveltext: LineSection = new LineSection(this, Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width)) * 0.23), null, h2d.Flow.FlowAlign.Left, null);
        var t: Text = new Text(fl_leveltext, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        t.text = Lang.t.get(lvl.name, null) + "\t\t";
        var guiColor2: Int = (idx % 2 == 0 ? Cdb.getGUIColor("shp_levelColorOdd") : Cdb.getGUIColor("shp_levelColorEven"));
        t.textColor = guiColor2;
        var fl_bestLevelTime: LineSection = new LineSection(this, Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width)) * 0.11), null, h2d.Flow.FlowAlign.Middle, null);
        var tBestLevelTime: Text = new Text(fl_bestLevelTime, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        tBestLevelTime.text = Lang.sprTime(Math.abs(cast(bestLevelTime, Float)), true, false);
        tBestLevelTime.textColor = Cdb.getGUIColor("shp_bestTimeTextColor");
        fl_bestLevelTime.backgroundTile = h2d.Tile.fromColor(0, null, null, 0.2, null);
        tBestLevelTime.textAlign = h2d.Text.Align.Left;
        var fl_LevelTime: LineSection = new LineSection(this, Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width)) * 0.11), null, h2d.Flow.FlowAlign.Middle, null);
        var tLevelTime: Text = new Text(fl_LevelTime, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        tLevelTime.text = Lang.sprTime(cast(levelTime, Float), true, false);
        tLevelTime.textAlign = h2d.Text.Align.Left;
        if (cast(levelTDelta, Float) <= 0.0) {
            tLevelTime.textColor = Cdb.getGUIColor("shp_bestTimeTextColor");
        } else {
            tLevelTime.textColor = Cdb.getGUIColor("shp_badTimeTextColor");
        }
        var fl_textDelta: LineSection = new LineSection(this, Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width)) * 0.11), null, h2d.Flow.FlowAlign.Middle, null);
        var tTimeDelta: Text = new Text(fl_textDelta, null, null, 1.1, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
        tTimeDelta.textAlign = h2d.Text.Align.Left;
        if (anchoredDeltaT != null && anchoredDeltaT != (cast 0)) {
            tTimeDelta.text = (cast(anchoredDeltaT, Float) >= 0.0 ? "+ " : "- ") + Lang.sprTime(Math.abs(cast(anchoredDeltaT, Float)), true, false);
            if (cast(anchoredDeltaT, Float) < 0.0) {
                tTimeDelta.textColor = Cdb.getGUIColor("shp_goodTimeTextColor");
            } else {
                tTimeDelta.textColor = Cdb.getGUIColor("shp_badTimeTextColor");
            }
        } else {
            tTimeDelta.text = "---";
        }
        var fl_timeBestText: LineSection = new LineSection(this, Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width)) * 0.12), Lang.sprTime(cast(pr.Game.ME.user.userStats.speedrunData.getAnchoredLevelBestTime(levelId), Float), true, false), h2d.Flow.FlowAlign.Middle, 1.1);
        fl_timeBestText.t.textColor = Cdb.getGUIColor("shp_bestTimeTextColor");
        fl_timeBestText.backgroundTile = h2d.Tile.fromColor(0, null, null, 0.2, null);
        var fl_timeText: LineSection = new LineSection(this, Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width)) * 0.12), Lang.sprTime(time, true, false), null, 1.1);
        if (cast(levelTDelta, Float) <= 0.0) {
            fl_timeText.t.textColor = Cdb.getGUIColor("shp_bestTimeTextColor");
        } else {
            if (cast(anchoredDeltaT, Float) < 0.0) {
                fl_timeText.t.textColor = Cdb.getGUIColor("shp_goodTimeTextColor");
            } else {
                fl_timeText.t.textColor = Cdb.getGUIColor("shp_badTimeTextColor");
            }
        }
        fl_leveltext.minHeight = fl_leveltext.minHeight = lineHeight;
        fl_bestLevelTime.minHeight = fl_bestLevelTime.minHeight = lineHeight;
        fl_LevelTime.minHeight = fl_LevelTime.minHeight = lineHeight;
        fl_textDelta.minHeight = fl_textDelta.minHeight = lineHeight;
        fl_timeText.minHeight = fl_timeText.minHeight = lineHeight;
        fl_timeBestText.minHeight = fl_timeBestText.minHeight = lineHeight;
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

    public function new(parent: h2d.Object, width: Int, text: String, hAlign: h2d.Flow.FlowAlign, textSize: Null<Float>) {
        if (hAlign == null) {
            hAlign = h2d.Flow.FlowAlign.Right;
        }
        if (textSize == null) {
            textSize = 1.0;
        }
        super(parent);
        super.set_isVertical(false);
        super.set_horizontalAlign(hAlign);
        super.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        super.set_minWidth(super.set_maxWidth(width));
        if (text != null) {
            this.t = new Text(this, null, null, textSize, null, { chars: Lang.getCurrentCharset(), font: "monoUbuntu" });
            this.t.text = text;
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
        var menuSelect: hxd.res.Sound = (this.validSfx == null ? hxd.Res.sfx.ui.menu_select : this.validSfx);
        this.validSfx = menuSelect;
        this.bg = new h2d.Graphics(null);
        this.parent.root.addChildAt(this.bg, Const.ROOT_DP_CINE_BARS);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MAX);
        this.controller = Boot.ME.controller.createAccess("speedrunPopUp", true);
        var hSprite: HSprite = Assets.ui.h_get("walterWhite");
        this.blackBG = hSprite;
        var blackBGColor: h3d.Vector = this.blackBG.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var customStageWidth: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (customStageWidth >> 16 & 255) / 255.0;
        blackBGColor.y = (customStageWidth >> 8 & 255) / 255.0;
        blackBGColor.z = (customStageWidth & 255) / 255.0;
        blackBGColor.w = (customStageWidth >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.8;
        this.fb = FlowBox.createBoxInfo(this.root, 1, 3, 0, 0.5);
        this.fb.isVertical = true;
        this.fb.horizontalAlign = h2d.Flow.FlowAlign.Middle;
        this.fb.verticalAlign = h2d.Flow.FlowAlign.Middle;
        this.fb.horizontalSpacing = Std.int(this.pixelScale * 2.0);
        var fl_title: h2d.Flow = new h2d.Flow(this.fb);
        this.title = Assets.makeText(Lang.t._("U34_SPEEDRUN_POPUP"), 16777215, true, fl_title);
        fl_title.isVertical = false;
        fl_title.horizontalAlign = h2d.Flow.FlowAlign.Middle;
        fl_title.verticalAlign = h2d.Flow.FlowAlign.Middle;
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        fl_title.minWidth = fl_title.maxWidth = Std.int(customStageWidth * this.lineWidth);
        this.bossCellCount = new Count(Assets.fx.getTile("bossCellHud"), null);
        this.bossCellCount.text.textColor = 16412813;
        fl_title.addChild(this.bossCellCount);
        fl_title.getProperties(this.bossCellCount).horizontalAlign = h2d.Flow.FlowAlign.Right;
        fl_title.getProperties(this.bossCellCount).verticalAlign = h2d.Flow.FlowAlign.Top;
        this.fb.addSpacing(Std.int(this.pixelScale * 5.0));
        var fl_score: h2d.Flow = new h2d.Flow(this.fb);
        fl_score.isVertical = false;
        fl_score.horizontalAlign = h2d.Flow.FlowAlign.Left;
        fl_score.verticalAlign = h2d.Flow.FlowAlign.Middle;
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        fl_score.minWidth = fl_score.maxWidth = Std.int(customStageWidth * this.lineWidth);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageWidth = hxd.Window.getInstance().height;
        }
        fl_score.minHeight = fl_score.minHeight = Std.int(customStageWidth * 0.08);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW1: Float = customStageWidth * 0.23;
        var fl_leveltext: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(lineW1), Lang.t._("U34_SPEEDRUN_LEVEL"), h2d.Flow.FlowAlign.Left, null);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW2: Float = customStageWidth * 0.11;
        var fl_bestLevelTime: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(lineW2), Lang.t._("U34_SPEEDRUN_BLVLT"), h2d.Flow.FlowAlign.Middle, null);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW3: Float = customStageWidth * 0.11;
        var fl_LevelTime: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(lineW3), Lang.t._("U34_SPEEDRUN_LVLT"), h2d.Flow.FlowAlign.Middle, null);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW4: Float = customStageWidth * 0.11;
        var fl_textDelta: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(lineW4), Lang.t._("U34_SPEEDRUN_DT"), h2d.Flow.FlowAlign.Middle, null);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW5: Float = customStageWidth * 0.12;
        var fl_timeBestText: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(lineW5), Lang.t._("U34_SPEEDRUN_BTIME"), h2d.Flow.FlowAlign.Middle, null);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW6: Float = customStageWidth * 0.12;
        var fl_timeText: Pkg_ui_SpeedrunPopUp_LineSection = new Pkg_ui_SpeedrunPopUp_LineSection(fl_score, Std.int(lineW6), Lang.t._("U34_SPEEDRUN_TIME"), h2d.Flow.FlowAlign.Right, null);
        fl_title.reflow();
        fl_score.reflow();
        fl_leveltext.reflow();
        fl_bestLevelTime.reflow();
        fl_LevelTime.reflow();
        fl_textDelta.reflow();
        fl_timeBestText.reflow();
        fl_timeText.reflow();
        var fl_scoreLinesContainer: h2d.Flow = new h2d.Flow(this.fb);
        fl_scoreLinesContainer.horizontalAlign = h2d.Flow.FlowAlign.Middle;
        fl_scoreLinesContainer.verticalAlign = h2d.Flow.FlowAlign.Middle;
        fl_scoreLinesContainer.isVertical = true;
        if (pr.Game.ME != null && pr.Game.ME.user.userStats.speedrunData != null) {
            var idx: Int = 0;
            var mainLevels: Array<TimedId> = cast pr.Game.ME.data.gameTimePerLevel;
            var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width);
            var n: Int = Std.int((customStageWidth2) * (this.lineWidth * 1.02));
            var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height);
            var maskHei: Float = customStageHeight * 0.58;
            this.mask = new h2d.Mask(n, Std.int(maskHei), null);
            fl_scoreLinesContainer.addChild(this.mask);
            var interactive: h2d.Interactive = new h2d.Interactive(this.mask.width, this.mask.height, this.mask, null);
            this.fl_scoreLines = new h2d.Flow(this.mask);
            this.fl_scoreLines.horizontalAlign = h2d.Flow.FlowAlign.Middle;
            this.fl_scoreLines.verticalAlign = h2d.Flow.FlowAlign.Middle;
            this.fl_scoreLines.isVertical = true;
            for (t in mainLevels) {
                if (t.t > 0.0) {
                    var fl_scoreLines: h2d.Flow;
                    fl_scoreLines = this.fl_scoreLines;
                    var tId: String = t.id;
                    var tT: Float = t.t;
                    var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height);
                    var parentFlow: Pkg_ui_SpeedrunPopUp_SpeedrunScoreLine;
                    var lineHei: Float = customStageHeight2 * 0.075;
                    parentFlow = new Pkg_ui_SpeedrunPopUp_SpeedrunScoreLine(fl_scoreLines, this, tId, idx, tT, Std.int(lineHei));
                    this.lines.push(parentFlow);
                    var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width);
                    var maxWidth: Null<Int> = parentFlow.maxWidth = Std.int(customStageWidth3 * this.lineWidth);
                    parentFlow.minWidth = maxWidth;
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
        fl_total.isVertical = false;
        fl_total.verticalAlign = h2d.Flow.FlowAlign.Middle;
        fl_total.horizontalAlign = h2d.Flow.FlowAlign.Left;
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        fl_total.minWidth = fl_total.maxWidth = Std.int(customStageWidth * this.lineWidth);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageWidth = hxd.Window.getInstance().height;
        }
        fl_total.minHeight = fl_total.minHeight = Std.int(customStageWidth * 0.08);
        fl_total.paddingLeft = Std.int(this.pixelScale * 5.0);
        fl_total.paddingRight = Std.int(this.pixelScale * 5.0);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW7: Float = customStageWidth * 0.23;
        fl_leveltext = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(lineW7), Lang.t._("U34_SPEEDRUN_TOTAL"), h2d.Flow.FlowAlign.Left, 1.15);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW8: Float = customStageWidth * 0.11;
        fl_bestLevelTime = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(lineW8), Lang.sprTime(pr.Game.ME.user.userStats.speedrunData.getRunSumOfBest(), true, false), h2d.Flow.FlowAlign.Middle, 1.15);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW9: Float = customStageWidth * 0.11;
        fl_LevelTime = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(lineW9), " ", h2d.Flow.FlowAlign.Middle, null);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW10: Float = customStageWidth * 0.11;
        fl_textDelta = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(lineW10), " ", h2d.Flow.FlowAlign.Middle, null);
        var time: Null<Float> = pr.Game.ME.user.userStats.speedrunData.getBestRunTime(pr.Game.ME.user.br_numActivated());
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        customStageWidth = Std.int((customStageWidth * 0.12));
        new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, customStageWidth, (time != null && cast(time, Float) > 0.0 ? Lang.sprTime(cast(time, Float), true, false) : "-----"), h2d.Flow.FlowAlign.Middle, 1.15);
        customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        if (customStageWidth > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().width;
        }
        var lineW11: Float = customStageWidth * 0.12;
        fl_timeText = new Pkg_ui_SpeedrunPopUp_LineSection(fl_total, Std.int(lineW11), Lang.sprTime(pr.Game.ME.data.gameTimeS, true, false), h2d.Flow.FlowAlign.Right, 1.15);
        var hSprite2: HSprite = Assets.ui.h_get("walterWhite", this.fb);
        this.line = hSprite2;
        this.line.alpha = 0.2;
        this.fb.addSpacing(Std.int(this.pixelScale * 14.0));
        this.fControl = new h2d.Flow(null);
        this.clYes = new ControlLabel([14], "", null, null, null, null);
        this.clYes.enableInteractive = true;
        this.clYes.interactive.cursor = hxd.Cursor.Button;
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
        var x: Float = this.fb.outerWidth - this.fControl.outerWidth >> 1;
        var fbBox: UIBox = this.fb.box;
        var n2: Int = fbBox.hei + Std.int(fbBox.padV * fbBox.pixelScale) * 2 - this.fControl.outerHeight;
        var n3: Int = Std.int(this.pixelScale * 7.0);
        arg0FControl.x = x;
        arg0FControl.y = n2 - n3;
    };
        this.fb.addChild(this.fControl);
        this.fb.getProperties(this.fControl).isAbsolute = true;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height);
        fb3.y += customStageHeight3;

        this.tw.createMs(this.fb.y, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height), 200.0);
    }

    public function needScroll(): Bool {
        return this.fl_scoreLines.outerHeight > this.mask.height;
    }

    public function scroll(up: Bool): Void {
        if (up) {
            var fl_scoreLines2: h2d.Flow = this.fl_scoreLines;
            var y: Float = fl_scoreLines2.y - Std.int(this.pixelScale * 30.0);
            fl_scoreLines2.y = y;
        } else {
            var fl_scoreLines3: h2d.Flow = this.fl_scoreLines;
            var y2: Float = fl_scoreLines3.y + Std.int(this.pixelScale * 30.0);
            fl_scoreLines3.y = y2;
        }
        var fl_scoreLinesY: Float = this.fl_scoreLines.y;
        if (fl_scoreLinesY > 0.0) {
            var fl_scoreLines4: h2d.Flow = this.fl_scoreLines;
            fl_scoreLines4.y = 0.0;
        }
        var fl_scoreLinesY2: Float = this.fl_scoreLines.y;
        if (fl_scoreLinesY2 < -this.fl_scoreLines.outerHeight + this.mask.height) {
            var fl_scoreLines5: h2d.Flow = this.fl_scoreLines;
            var outerHeight: Int = this.fl_scoreLines.outerHeight;
            var maskHeight: Int = this.mask.height;
            fl_scoreLines5.y = -outerHeight + maskHeight;
        }
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.bg != null) {
            this.bg.clear();
            this.bg.beginFill(0);
            var bg2: h2d.Graphics = this.bg;
            bg2.drawRect(0.0, 0.0, ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width) : Int), ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height) : Int));
            this.bg.endFill();
        }
        this.bossCellCount.setValue(pr.Game.ME.user.br_numActivated());
        this.bossCellCount.visible = pr.Game.ME.user.br_hasAnyActivated();
        this.bossCellCount.get_pixelScale = this.get_pixelScale;
        this.bossCellCount.onResize();
        var blackBG2: HSprite = this.blackBG;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width);
        blackBG2.scaleX = customStageWidth;
        var blackBG3: HSprite = this.blackBG;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height);
        blackBG3.scaleY = customStageHeight;
        var line2: HSprite = this.line;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width);
        line2.scaleX = customStageWidth2 * 0.4;
        var line3: HSprite = this.line;
        var pixelScale: Float = this.pixelScale;
        line3.scaleY = pixelScale;
        this.title.onResize();
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width);
        fb2.minWidth = fb3.maxWidth = Std.int(customStageWidth3 * 0.45);
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        var customStageWidth4: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width);
        var x: Float = customStageWidth4 - this.fb.outerWidth >> 1;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height);
        var n: Int = customStageHeight2 - this.fb.outerHeight;
        fb4.x = x;
        fb4.y = n >> 1;
        this.fControl.horizontalSpacing = Std.int(this.pixelScale * 20.0);
        this.fControl.reflow();
        for (l in this.lines) {
            l.reflow();
        }
    }

    public function close(): Void {
        if (this.mask != null) {
            var mask: h2d.Mask = this.mask;
            if (mask != null && mask.parent != null) {
                mask.parent.removeChild(mask);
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
        this.tw.createMs(this.blackBG.alpha, 0.0, 200.0);
        this.tw.createMs(this.fb.y, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height), 200.0);
        this.cd.setS("destroy", 0.2, true, this.destroy);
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
        var fControl: h2d.Flow = this.fControl;
        if (fControl != null && fControl.parent != null) {
            fControl.parent.removeChild(fControl);
        }
        var clYes: ControlLabel = this.clYes;
        if (clYes != null && clYes.parent != null) {
            clYes.parent.removeChild(clYes);
        }
    }

    public override function update(): Void {
        super.update();
        if (this.controller != null) {
            var controller5: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction220: Int = 14;
            var isPressed: Bool = controller5.isPressed(GameAction.VALIDATE);
            if (isPressed) {
                Audio.ME.playUIEvent(this.validSfx, null);
                if (this.onEnd != null) {
                    this.onEndDone = true;
                    this.onEnd();
                }
                this.close();
                return;
            }
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction2456: Int = 27;
            var isDown: Bool = controller2.isDown(GameAction.MAP_DOWN);
            var flag: Bool;
            if (!isDown) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var scale: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller3.getCameraSticks(true);
                var rightDeadZone2: Null<Float> = controller3.rightDeadZone;
                var axisValue: Float = controller3.axisValue(GameAction.CAM_DOWN, GameAction.CAM_UP, cameraSticks, rightDeadZone2, scale);
                flag = axisValue < 0.0;
            } else {
                flag = true;
            }
            if (flag) {
                this.scroll(true);
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction10795: Int = 26;
            var isDown2: Bool = controller6.isDown(GameAction.MAP_UP);
            var flag2: Bool;
            if (!isDown2) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var scale: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller4.getCameraSticks(true);
                var rightDeadZone3: Null<Float> = controller4.rightDeadZone;
                var axisValue2: Float = controller4.axisValue(GameAction.CAM_DOWN, GameAction.CAM_UP, cameraSticks2, rightDeadZone3, scale);
                flag2 = axisValue2 > 0.0;
            } else {
                flag2 = true;
            }
            if (flag2) {
                this.scroll(false);
            }
        }
    }
}
