// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import ui.BG;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Pause;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.icon.Icon;

class GameInfos extends Process {
    public var bg: BG;
    public var title: Text;
    public var mainFlow: h2d.Flow;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var controller: tool.Controller.ControllerAccess;
    public var pauseUI: Pause;
    public var fGameplayMod: h2d.Flow;
    public var fBlueprint: FlowBox;
    public var fBossCell: FlowBox;
    public var fTimers: FlowBox;
    public var fInfection: FlowBox;
    public var heiContent: Int;

    public function new(pauseUI: Pause) {
        super(Main.ME);
        this.pauseUI = pauseUI;
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("gameInfos", true);
        this.bg = new BG(this, true);
        this.root.addChildAt(this.bg, 0);
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "INFORMATIONS", null), null, null, null);
        this.root.addChildAt(this.title, 0);
        this.mainFlow = new h2d.Flow(null);
        this.root.addChildAt(this.mainFlow, 1);
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.root.addChildAt(this.boxScroller, 1);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (zzParent != null) {
            zzParent.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.sliderScroller = hSprite;
        this.root.addChildAt(this.sliderScroller, 1);
        if (pr.Game.ME.data.cgData != null || pr.Game.ME.data._twitchMode) {
            this.fGameplayMod = new h2d.Flow(null);
            this.fGameplayMod.set_isVertical(true);
            this.mainFlow.addChild(this.fGameplayMod);
            this.fGameplayMod.onBeforeReflow = function() {
                this.fGameplayMod.removeChildren();
                this.fGameplayMod.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
                var arg0FGameplayMod: h2d.Flow = this.fGameplayMod;
                var customStageWidth: Int = Std.int(this.get_pixelScale() * 5.0);
                arg0FGameplayMod.set_paddingLeft(customStageWidth);
                arg0FGameplayMod.set_paddingRight(customStageWidth);
                this.fGameplayMod.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
                var arg0FGameplayMod2: h2d.Flow = this.fGameplayMod;
                var arg0FGameplayMod3: h2d.Flow = this.fGameplayMod;
                var customStageWidth3: Int;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    customStageWidth3 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    customStageWidth3 = hxd.Window.getInstance().get_width();
                }
                var dim:Float = customStageWidth3 * 0.3;     arg0FGameplayMod2.set_minWidth(arg0FGameplayMod3.set_maxWidth(Std.int(dim)));
                this.fGameplayMod.set_minHeight(this.fGameplayMod.set_maxHeight(this.heiContent));
                var user: User = pr.Game.ME.user;
                var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Modificateurs Gameplay", null), null, true, this.fGameplayMod);
                this.fGameplayMod.getProperties(text).paddingLeft = (Std.int(this.get_pixelScale() * 2.0));
                var zzSmooth1: Null<Bool> = null;
                var arg0FGameplayMod4: h2d.Object = this.fGameplayMod;
                var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
                if (arg0FGameplayMod4 != null) {
                    arg0FGameplayMod4.addChild(line);
                }
                var linePivot: SpritePivot = line.pivot;
                linePivot.centerFactorX = 0.0;
                linePivot.centerFactorY = 0.0;
                linePivot.usingFactor = true;
                linePivot.isUndefined = false;
                if (zzSmooth1 != null) {
                    line.smooth = zzSmooth1;
                }
                var alphaKey = "co_alphaLine";     var v02: Null<Float> = (cast Data.gui.byId.get(alphaKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + alphaKey;
                }
                line.alpha = cast(v02, Float);
                var fGameplayModMinWidth: Float = cast(this.fGameplayMod.minWidth, Int);
                line.scaleX = fGameplayModMinWidth;
                var pixelScale: Float = this.get_pixelScale();
                line.scaleY = pixelScale;
                if (pr.Game.ME.gameplayMods.length == 0) {
                    var noneText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Aucun", null), null, true, this.fGameplayMod);
                    this.fGameplayMod.getProperties(noneText).set_isAbsolute(true);
                    var fGameplayModMaxWidth: Null<Int> = this.fGameplayMod.maxWidth;
                    var x: Float = cast(fGameplayModMaxWidth, Int) - Std.int((noneText.get_textWidth() * noneText.scaleX)) >> 1;
                    var fGameplayModMaxHeight: Null<Int> = this.fGameplayMod.maxHeight;
                    var y: Float = cast(fGameplayModMaxHeight, Int) - Std.int((noneText.get_textHeight() * noneText.scaleY)) >> 1;
                    noneText.x = x;
                    noneText.y = y;
                }
                for (gp in pr.Game.ME.gameplayMods) {
                    text = new Text(this.fGameplayMod, false, null);
                    this.fGameplayMod.getProperties(text).paddingLeft = (Std.int(this.get_pixelScale() * 2.0));
                    text.maxWidthWanted = cast(this.fGameplayMod.maxWidth, Int);
                    text.onResize();
                    text.set_text((Lang.t.untranslated("{iconRare@img} ") : LocaleString).add(Lang.getGPModeDesc(gp)));
                }
            };
        }
        this.fBlueprint = FlowBox.createBoxMain(null, 5, 0, 0);
        this.fBlueprint.box.alpha = 0.2;
        this.fBlueprint.set_isVertical(true);
        this.fBlueprint.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.fBlueprint.padTop = cast 5;
        this.mainFlow.addChild(this.fBlueprint);
        var bpText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Schémas", null), null, true, this.fBlueprint);
        var zzSmooth2: Null<Bool> = null;
        var fBlueprint2: h2d.Object = this.fBlueprint;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fBlueprint2 != null) {
            fBlueprint2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        var line: HSprite = hSprite2;
        var alphaKey = "co_alphaLine";     var v03: Null<Float> = (cast Data.gui.byId.get(alphaKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + alphaKey;
        }
        line.alpha = cast(v03, Float);
        var fBp: h2d.Flow = new h2d.Flow(this.fBlueprint);
        fBp.set_multiline(true);
        var noneText: Text = null;
        if (pr.Game.ME.hero.blueprints.length == 0) {
            noneText = Assets.makeText(GetText.inlineL113(Lang.t, "Aucun", null), null, true, this.fBlueprint);
            this.fBlueprint.getProperties(noneText).set_isAbsolute(true);
        }
        var icons: Array<HSprite> = ([] : Array<HSprite>);
        var icon: Icon;
        for (bp in pr.Game.ME.hero.blueprints) {
            var zzSmooth3: Null<Bool> = null;
            var scroll: HSprite = new HSprite(Assets.gameElements, "scroll", 0);
            if (fBp != null) {
                fBp.addChild(scroll);
            }
            var scrollPivot: SpritePivot = scroll.pivot;
            scrollPivot.centerFactorX = 0.0;
            scrollPivot.centerFactorY = 0.0;
            scrollPivot.usingFactor = true;
            scrollPivot.isUndefined = false;
            if (zzSmooth3 != null) {
                scroll.smooth = zzSmooth3;
            }
            icon = Icon.createItemIcon(bp, scroll);
            var iPoint: h2d.col.IPoint;
            if (!scroll.destroyed && scroll.lib != null && scroll.groupName != null && scroll.frameData != null) {
                var scrollFrameData: FrameData = scroll.frameData;
                scroll.rawTile.setPosition(scrollFrameData.x, scrollFrameData.y);
                scroll.rawTile.setSize(scrollFrameData.wid, scrollFrameData.hei);
                var realX:Float = scrollFrameData.realX;
                var realY2: Float = scrollFrameData.realY;
                var realWid2: Float = scrollFrameData.realWid;
                var realHei2:Float = scrollFrameData.realHei;
                iPoint = new h2d.col.IPoint();
                var rpPivot = scroll.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    iPoint.x = -Std.int(scroll.pivot.coordX + realX);
                    iPoint.y = -Std.int(scroll.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = scroll.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        iPoint.x = -Std.int(realWid2 * scroll.pivot.centerFactorX + realX);
                        iPoint.y = -Std.int(realHei2 * scroll.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var realX:Float = scroll.rawTile.width;
                var rawTileHeight: Float = scroll.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var rpPivot3 = scroll.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    iPoint.x = -Std.int(scroll.pivot.coordX);
                    iPoint.y = -Std.int(scroll.pivot.coordY);
                } else {
                    var rpPivot4 = scroll.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        iPoint.x = -Std.int(realX * scroll.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * scroll.pivot.centerFactorY);
                    }
                }
            }
            scroll.rawTile.dx = iPoint.x;
            scroll.rawTile.dy = iPoint.y;
            var realX:Float = scroll.rawTile.width >> 1;
            var iPoint2: h2d.col.IPoint;
            if (!scroll.destroyed && scroll.lib != null && scroll.groupName != null && scroll.frameData != null) {
                var scrollFrameData2: FrameData = scroll.frameData;
                scroll.rawTile.setPosition(scrollFrameData2.x, scrollFrameData2.y);
                scroll.rawTile.setSize(scrollFrameData2.wid, scrollFrameData2.hei);
                var realX2: Float = scrollFrameData2.realX;
                var realY3: Float = scrollFrameData2.realY;
                var realWid3: Float = scrollFrameData2.realWid;
                var realHei3:Float = scrollFrameData2.realHei;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot5 = scroll.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    iPoint2.x = -Std.int(scroll.pivot.coordX + realX2);
                    iPoint2.y = -Std.int(scroll.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = scroll.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * scroll.pivot.centerFactorX + realX2);
                        iPoint2.y = -Std.int(realHei3 * scroll.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth: Float = scroll.rawTile.width;
                var rawTileHeight2: Float = scroll.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var rpPivot7 = scroll.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    iPoint2.x = -Std.int(scroll.pivot.coordX);
                    iPoint2.y = -Std.int(scroll.pivot.coordY);
                } else {
                    var rpPivot8 = scroll.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth * scroll.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * scroll.pivot.centerFactorY);
                    }
                }
            }
            scroll.rawTile.dx = iPoint2.x;
            scroll.rawTile.dy = iPoint2.y;
            icon.x = realX;
            icon.y = scroll.rawTile.height >> 1;
            icon.setCenterRatio(0.5, 0.5);
            icons.push(scroll);
        }
        fBp.onBeforeReflow = () -> {
            var fBlueprintMaxWidth: Null<Int> = this.fBlueprint.maxWidth;
            fBp.set_maxWidth((cast(fBlueprintMaxWidth, Int) - Std.int((this.get_pixelScale() * 10.0))));
            var verticalSpacing: Int = fBp.set_verticalSpacing((Std.int(this.get_pixelScale() * 3.0)));
            fBp.set_horizontalSpacing(verticalSpacing);
            var value=0; while(value < icons.length) {
                var i: HSprite = icons[value];
                value++;
                var pixelScale2: Float = this.get_pixelScale();
                i.scaleX = pixelScale2;
                i.scaleY = pixelScale2;
            }
            return;
        };
        this.fBlueprint.onBeforeReflow = function(): Void {
            this.fBlueprint.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
            var fBlueprint2: FlowBox = this.fBlueprint;
            var n: Int = Std.int(this.get_pixelScale() * 5.0);
            fBlueprint2.set_paddingLeft(n);
            fBlueprint2.set_paddingRight(n);
            this.fBlueprint.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
            var fBlueprint3: FlowBox = this.fBlueprint;
            var fBlueprint4: FlowBox = this.fBlueprint;
            var childrenLength: Int = this.mainFlow.children.length;
            var n2: Null<Int>;
            if (childrenLength >= 2) {
                n2 = Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) * 0.25);
            } else {
                var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                n2 = Std.int(customStageWidth * 0.2);
            }
            fBlueprint3.set_minWidth(fBlueprint4.set_maxWidth(n2));
            this.fBlueprint.set_minHeight(this.fBlueprint.set_maxHeight(this.heiContent));
            bpText.onResize();
            fBp.reflow();
            this.fBlueprint.getProperties(bpText).paddingLeft = (Std.int(this.get_pixelScale() * 2.0));
            var fBlueprintMinWidth: Float = cast(this.fBlueprint.minWidth, Int);
            line.scaleX = fBlueprintMinWidth;
            var pixelScale: Float = this.get_pixelScale();
            line.scaleY = pixelScale;
            if (noneText != null) {
                noneText.onResize();
                var fBlueprintMaxWidth: Null<Int> = this.fBlueprint.maxWidth;
                var textWidth: Int = noneText.get_textWidth();
                var x2: Float = cast(fBlueprintMaxWidth, Int) - Std.int(textWidth * (noneText).scaleX) >> 1;
                var fBlueprintMaxHeight: Null<Int> = this.fBlueprint.maxHeight;
                var textHeight: Int = noneText.get_textHeight();
                var minWidth: Float = textHeight * (noneText).scaleY;
                var y2: Float = cast(fBlueprintMaxHeight, Int) - Std.int(minWidth) >> 1;
                noneText.x = x2;
                noneText.y = y2;
            }
        };
        if (pr.Game.ME.user.br_hasAny()) {
            this.fBossCell = FlowBox.createBoxMain(null, 5, 0, 0);
            this.fBossCell.box.alpha = 0.1;
            this.fBossCell.set_isVertical(true);
            this.fBossCell.padTop = cast 5;
            this.mainFlow.addChild(this.fBossCell);
            this.fBossCell.onBeforeReflow = function() {
                var get7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                var get8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                this.fBossCell.removeChildren();
                this.fBossCell.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
                var arg0FBossCell: FlowBox = this.fBossCell;
                var customStageWidth2: Int = Std.int(this.get_pixelScale() * 5.0);
                arg0FBossCell.set_paddingLeft(customStageWidth2);
                arg0FBossCell.set_paddingRight(customStageWidth2);
                this.fBossCell.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
                var arg0FBossCell2: FlowBox = this.fBossCell;
                var arg0FBossCell3: FlowBox = this.fBossCell;
                customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                if (customStageWidth2 > 0) {
                    customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    customStageWidth2 = hxd.Window.getInstance().get_width();
                }
                var dim:Float = customStageWidth2 * 0.3;     arg0FBossCell2.set_minWidth(arg0FBossCell3.set_maxWidth(Std.int(dim)));
                this.fBossCell.set_minHeight(this.fBossCell.set_maxHeight(this.heiContent));
                var user: User = pr.Game.ME.user;
                var inlineL113: String;
                if (user.br_numActivated() <= 1) {
                    inlineL113 = GetText.inlineL113(Lang.t, "::num:: Cellule Souche de Boss activée", { _num: user.br_numActivated() });
                } else {
                    inlineL113 = GetText.inlineL113(Lang.t, "::num:: Cellules Souches de Boss activées", { _num: user.br_numActivated() });
                }
                var text: Text = Assets.makeText(inlineL113, null, true, this.fBossCell);
                this.fBossCell.getProperties(text).horizontalAlign = h2d.Flow.FlowAlign.Middle;
                var zzSmooth4: Null<Bool> = null;
                var arg0FBossCell4: h2d.Object = this.fBossCell;
                var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
                if (arg0FBossCell4 != null) {
                    arg0FBossCell4.addChild(line);
                }
                var linePivot: SpritePivot = line.pivot;
                linePivot.centerFactorX = 0.0;
                linePivot.centerFactorY = 0.0;
                linePivot.usingFactor = true;
                linePivot.isUndefined = false;
                if (zzSmooth4 != null) {
                    line.smooth = zzSmooth4;
                }
                var alphaKey = "co_alphaLine";     var v02: Null<Float> = (cast Data.gui.byId.get(alphaKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + alphaKey;
                }
                line.alpha = cast(v02, Float);
                var fBossCellMinWidth: Float = cast(this.fBossCell.minWidth, Int);
                line.scaleX = fBossCellMinWidth;
                var pixelScale: Float = this.get_pixelScale();
                line.scaleY = pixelScale;
                var t: h2d.Tile = Assets.getDifficulty(user.br_getDifficulty());
                if (t != null) {
                    var arg0FBossCell5: FlowBox = this.fBossCell;
                    var difficultyName: String = Lang.getDifficultyName(user.br_getDifficulty());
                    var flow: h2d.Flow = new h2d.Flow(null);
                    flow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                    flow.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    var bitmap: h2d.Bitmap = new h2d.Bitmap(t, flow);
                    var arg0PixelScale: Float = this.get_pixelScale();
                    bitmap.scaleX = arg0PixelScale;
                    bitmap.scaleY = arg0PixelScale;
                    var makeText2: Text = Assets.makeText(difficultyName, 16777215, false, flow);
                    var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap.tile.width * bitmap.scaleX - flow.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText2.maxWidthWanted = wid;
                    makeText2.onResize();
                    arg0FBossCell5.addChild(flow);
                }
                var br_healFountainLockLevel: Int = user.br_healFountainLockLevel();
                switch (br_healFountainLockLevel) {
                    case 0:
                    case 1:
                        var arg0FBossCell7: FlowBox = this.fBossCell;
                        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain1");
                        var sub3: h2d.Tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                        var inlineL113_2: String = GetText.inlineL113(Lang.t, "Réduit le nombre de fontaines de soin", null);
                        var flow3: h2d.Flow = new h2d.Flow(null);
                        flow3.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow3.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap3: h2d.Bitmap = new h2d.Bitmap(sub3, flow3);
                        var arg0PixelScale3: Float = this.get_pixelScale();
                        bitmap3.scaleX = arg0PixelScale3;
                        bitmap3.scaleY = arg0PixelScale3;
                        var makeText4: Text = Assets.makeText(inlineL113_2, 16777215, false, flow3);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap3.tile.width * bitmap3.scaleX - flow3.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText4.maxWidthWanted = wid;
                        makeText4.onResize();
                        arg0FBossCell7.addChild(flow3);
                    case 2:
                        var arg0FBossCell8: FlowBox = this.fBossCell;
                        var item: h2d.Tile = Assets.getItem("FlaskRefill");
                        var realHei3: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (mais laisse des recharges unitaires de fiole de soin à la place)", null);
                        var flow4: h2d.Flow = new h2d.Flow(null);
                        flow4.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow4.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap4: h2d.Bitmap = new h2d.Bitmap(item, flow4);
                        var arg0PixelScale4: Float = this.get_pixelScale();
                        bitmap4.scaleX = arg0PixelScale4;
                        bitmap4.scaleY = arg0PixelScale4;
                        var makeText5: Text = Assets.makeText(realHei3, 16777215, false, flow4);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap4.tile.width * bitmap4.scaleX - flow4.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText5.maxWidthWanted = wid;
                        makeText5.onResize();
                        arg0FBossCell8.addChild(flow4);
                    case 3:
                        var arg0FBossCell9: FlowBox = this.fBossCell;
                        var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                        var sub4: h2d.Tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                        var inlineL113_3: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (ne laisse que quelques recharges unitaires de fiole de soin)", null);
                        var flow5: h2d.Flow = new h2d.Flow(null);
                        flow5.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow5.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap5: h2d.Bitmap = new h2d.Bitmap(sub4, flow5);
                        var arg0PixelScale5: Float = this.get_pixelScale();
                        bitmap5.scaleX = arg0PixelScale5;
                        bitmap5.scaleY = arg0PixelScale5;
                        var makeText6: Text = Assets.makeText(inlineL113_3, 16777215, false, flow5);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap5.tile.width * bitmap5.scaleX - flow5.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText6.maxWidthWanted = wid;
                        makeText6.onResize();
                        arg0FBossCell9.addChild(flow5);
                    default:
                        var arg0FBossCell6: FlowBox = this.fBossCell;
                        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                        var sub2: h2d.Tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                        var inlineL113_4: String = GetText.inlineL113(Lang.t, "Retire tous moyens de remplir votre fiole de soin.", null);
                        var flow2: h2d.Flow = new h2d.Flow(null);
                        flow2.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow2.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap2: h2d.Bitmap = new h2d.Bitmap(sub2, flow2);
                        var arg0PixelScale2: Float = this.get_pixelScale();
                        bitmap2.scaleX = arg0PixelScale2;
                        bitmap2.scaleY = arg0PixelScale2;
                        var makeText3: Text = Assets.makeText(inlineL113_4, 16777215, false, flow2);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap2.tile.width * bitmap2.scaleX - flow2.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText3.maxWidthWanted = wid;
                        makeText3.onResize();
                        arg0FBossCell6.addChild(flow2);
                }
                var br_getCellMultiplier: Int = user.br_getCellMultiplier();
                switch (br_getCellMultiplier) {
                    case 1:
                    case 2:
                        var arg0FBossCell11: FlowBox = this.fBossCell;
                        var get6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell2");
                        var sub6: h2d.Tile = Assets.truelleIcons.sub(get6.tile.x * get6.tile.size, get6.tile.y * get6.tile.size, get6.tile.size, get6.tile.size);
                        var inlineL113_5: String = GetText.inlineL113(Lang.t, "2x plus de cellules sur les ennemis", null);
                        var flow7: h2d.Flow = new h2d.Flow(null);
                        flow7.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow7.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap7: h2d.Bitmap = new h2d.Bitmap(sub6, flow7);
                        var arg0PixelScale7: Float = this.get_pixelScale();
                        bitmap7.scaleX = arg0PixelScale7;
                        bitmap7.scaleY = arg0PixelScale7;
                        var makeText8: Text = Assets.makeText(inlineL113_5, 16777215, false, flow7);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap7.tile.width * bitmap7.scaleX - flow7.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText8.maxWidthWanted = wid;
                        makeText8.onResize();
                        arg0FBossCell11.addChild(flow7);
                    default:
                        var arg0FBossCell10: FlowBox = this.fBossCell;
                        var get5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell3");
                        var sub5: h2d.Tile = Assets.truelleIcons.sub(get5.tile.x * get5.tile.size, get5.tile.y * get5.tile.size, get5.tile.size, get5.tile.size);
                        var inlineL113_6: String = GetText.inlineL113(Lang.t, "3x plus de cellules sur les ennemis", null);
                        var flow6: h2d.Flow = new h2d.Flow(null);
                        flow6.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow6.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap6: h2d.Bitmap = new h2d.Bitmap(sub5, flow6);
                        var arg0PixelScale6: Float = this.get_pixelScale();
                        bitmap6.scaleX = arg0PixelScale6;
                        bitmap6.scaleY = arg0PixelScale6;
                        var makeText7: Text = Assets.makeText(inlineL113_6, 16777215, false, flow6);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap6.tile.width * bitmap6.scaleX - flow6.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText7.maxWidthWanted = wid;
                        makeText7.onResize();
                        arg0FBossCell10.addChild(flow6);
                }
                if (user.br_hasAnyActivated()) {
                    var prctP: Float = user.br_getForgeCappedRatio(1) * 100.0;
                    var prctPP: Float = user.br_getForgeCappedRatio(2) * 100.0;
                    var prctS: Float = user.br_getForgeCappedRatio(3) * 100.0;
                    if (prctS > 0.0) {
                        var arg0FBossCell12: FlowBox = this.fBossCell;
                        get7 = Data.truelle.byId.get("Forge");
                        var sub7: h2d.Tile = Assets.truelleIcons.sub(get7.tile.x * get7.tile.size, get7.tile.y * get7.tile.size, get7.tile.size, get7.tile.size);
                        var inlineL113_7: String = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}\n{::rang3::%@PE} maximum pour le rang {\"::name3::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false), _rang3: prctS, _name3: Lang.getRawItemUpgradeSuffix(3, false) });
                        var flow8: h2d.Flow = new h2d.Flow(null);
                        flow8.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow8.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap8: h2d.Bitmap = new h2d.Bitmap(sub7, flow8);
                        var arg0PixelScale8: Float = this.get_pixelScale();
                        bitmap8.scaleX = arg0PixelScale8;
                        bitmap8.scaleY = arg0PixelScale8;
                        var makeText9: Text = Assets.makeText(inlineL113_7, 16777215, false, flow8);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap8.tile.width * bitmap8.scaleX - flow8.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText9.maxWidthWanted = wid;
                        makeText9.onResize();
                        arg0FBossCell12.addChild(flow8);
                    } else {
                        var arg0FBossCell13: FlowBox = this.fBossCell;
                        get8 = Data.truelle.byId.get("Forge");
                        var sub8: h2d.Tile = Assets.truelleIcons.sub(get8.tile.x * get8.tile.size, get8.tile.y * get8.tile.size, get8.tile.size, get8.tile.size);
                        var inlineL113_8: String = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false) });
                        var flow9: h2d.Flow = new h2d.Flow(null);
                        flow9.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                        flow9.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap9: h2d.Bitmap = new h2d.Bitmap(sub8, flow9);
                        var arg0PixelScale9: Float = this.get_pixelScale();
                        bitmap9.scaleX = arg0PixelScale9;
                        bitmap9.scaleY = arg0PixelScale9;
                        var makeText10: Text = Assets.makeText(inlineL113_8, 16777215, false, flow9);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap9.tile.width * bitmap9.scaleX - flow9.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText10.maxWidthWanted = wid;
                        makeText10.onResize();
                        arg0FBossCell13.addChild(flow9);
                    }
                }
                if (user.br_hasInfection()) {
                    var arg0FBossCell14: FlowBox = this.fBossCell;
                    var get9: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Infection");
                    var sub9: h2d.Tile = Assets.truelleIcons.sub(get9.tile.x * get9.tile.size, get9.tile.y * get9.tile.size, get9.tile.size, get9.tile.size);
                    var inlineL113_9: String = GetText.inlineL113(Lang.t, "Les ennemis sont porteurs du Mal-être et une grande partie de la nourriture est infectée !", null);
                    var flow10: h2d.Flow = new h2d.Flow(null);
                    flow10.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                    flow10.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    var bitmap10: h2d.Bitmap = new h2d.Bitmap(sub9, flow10);
                    var arg0PixelScale10: Float = this.get_pixelScale();
                    bitmap10.scaleX = arg0PixelScale10;
                    bitmap10.scaleY = arg0PixelScale10;
                    var makeText11: Text = Assets.makeText(inlineL113_9, 16777215, false, flow10);
                    var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap10.tile.width * bitmap10.scaleX - flow10.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText11.maxWidthWanted = wid;
                    makeText11.onResize();
                    arg0FBossCell14.addChild(flow10);
                }
                if (user.br_hasAnyActivated() && user.br_numGot() == user.br_numActivated() && user.br_numGot() < 5) {
                    var arg0FBossCell15: FlowBox = this.fBossCell;
                    var get10: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BossCell");
                    var sub10: h2d.Tile = Assets.truelleIcons.sub(get10.tile.x * get10.tile.size, get10.tile.y * get10.tile.size, get10.tile.size, get10.tile.size);
                    var inlineL113_10: String = GetText.inlineL113(Lang.t, "Permet d'obtenir la prochaine Cellule Souche de Boss !", null);
                    var flow11: h2d.Flow = new h2d.Flow(null);
                    flow11.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                    flow11.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    var bitmap11: h2d.Bitmap = new h2d.Bitmap(sub10, flow11);
                    var arg0PixelScale11: Float = this.get_pixelScale();
                    bitmap11.scaleX = arg0PixelScale11;
                    bitmap11.scaleY = arg0PixelScale11;
                    var makeText12: Text = Assets.makeText(inlineL113_10, 16777215, false, flow11);
                    var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap11.tile.width * bitmap11.scaleX - flow11.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText12.maxWidthWanted = wid;
                    makeText12.onResize();
                    arg0FBossCell15.addChild(flow11);
                }
            };
        }
        this.fTimers = FlowBox.createBoxMain(null, 5, 0, 0);
        this.fTimers.box.alpha = 0.2;
        this.fTimers.set_isVertical(true);
        this.fTimers.padTop = cast 5;
        this.fTimers.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.mainFlow.addChild(this.fTimers);
        this.fTimers.onBeforeReflow = function() {
            var customStageWidth: Int;
            var flow: h2d.Flow;
            var get2: Rows.LevelRow2;
            var name: String;
            var minWidth: Int;
            var v03: Null<Int>;
            this.fTimers.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
            this.fTimers.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var arg0FTimers: FlowBox = this.fTimers;
            var arg0FTimers2: FlowBox = this.fTimers;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                customStageWidth = hxd.Window.getInstance().get_width();
            }
            var dim:Float = customStageWidth * 0.35;     arg0FTimers.set_minWidth(arg0FTimers2.set_maxWidth(Std.int(dim)));
            this.fTimers.set_minHeight(this.fTimers.set_maxHeight(this.heiContent));
            this.fTimers.removeChildren();
            var fTimersMinWidth: Null<Int> = this.fTimers.minWidth;
            var fTimersPadH: Float = this.fTimers.padH;
            var realHei2: Float = this.get_pixelScale() * fTimersPadH;
            var widMax: Int = cast(fTimersMinWidth, Int) - Std.int(realHei2) * 2;
            if (pr.Game.ME.data.gameTimePerLevel != null) {
                var prevDt: Int = 0;
                var ar = pr.Game.ME.data.gameTimePerLevel.concat([{ id: pr.Game.ME.subLevels[0].map.id, t: pr.Game.ME.data.gameTimeS }]);
                for (dt in ar) {
                    var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic> = Data.level;
                    var byId: haxe.ds.StringMap<Dynamic> = dataLevel.byId;
                    if ((cast byId.get(dt.id) : Rows.LevelRow2).group != 0) {
                        continue;
                    }
                    var timeS: Int = Std.int(dt.t);
                    flow = new h2d.Flow(this.fTimers);
                    flow.set_verticalAlign(h2d.Flow.FlowAlign.Top);
                    var tName: Text = Assets.makeText(Lang.t.get((cast Data.level.byId.get(dt.id) : Rows.LevelRow2).name, null), null, true, flow);
                    minWidth = Std.int(cast(this.fTimers.minWidth, Int) * 0.6);
                    var properties: h2d.Flow.FlowProperties = flow.getProperties(tName);
                    var xx:Float = cast((properties.minWidth = minWidth), Int);
                    tName.maxWidthWanted = xx;
                    tName.onResize();
                    var tTotal: Text = Assets.makeText(Lang.ftime(timeS, null, null), null, true, flow);
                    tTotal.set_textAlign(h2d.Text.Align.Right);
                    var minWidth2: Int = Std.int(cast(this.fTimers.minWidth, Int) * 0.2);
                    var properties2: h2d.Flow.FlowProperties = flow.getProperties(tTotal);
                    var xx:Float = cast((properties2.minWidth = minWidth2), Int);
                    tTotal.maxWidthWanted = xx;
                    tTotal.onResize();
                    var tTime: Text = Assets.makeText(Lang.ftime(timeS - prevDt, null, null), 5861804, true, flow);
                    tTime.set_textAlign(h2d.Text.Align.Right);
                    var minWidth3: Int = Std.int(cast(this.fTimers.minWidth, Int) * 0.2);
                    var properties3: h2d.Flow.FlowProperties = flow.getProperties(tTime);
                    var xx:Float = cast((properties3.minWidth = minWidth3), Int);
                    tTime.maxWidthWanted = xx;
                    tTime.onResize();
                    prevDt = timeS;
                    flow.reflow();
                    this.fTimers.addSpacing(Std.int(this.get_pixelScale() * 4.0));
                }
            }
        };
        if (pr.Game.ME.user.br_hasInfection()) {
            this.fInfection = FlowBox.createBoxMain(null, 5, 0, 0);
            this.fInfection.box.alpha = 0.1;
            this.fInfection.set_isVertical(true);
            this.fInfection.padTop = cast 5;
            this.mainFlow.addChild(this.fInfection);
            this.fInfection.onBeforeReflow = function() {
                var get2: String;
                var flow: h2d.Flow;
                var bitmap: h2d.Bitmap;
                var arg0PixelScale: Float;
                var makeText2: Text;
                this.fInfection.removeChildren();
                this.fInfection.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
                var arg0FInfection: FlowBox = this.fInfection;
                var customStageWidth2: Int = Std.int(this.get_pixelScale() * 5.0);
                arg0FInfection.set_paddingLeft(customStageWidth2);
                arg0FInfection.set_paddingRight(customStageWidth2);
                this.fInfection.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
                var arg0FInfection2: FlowBox = this.fInfection;
                var arg0FInfection3: FlowBox = this.fInfection;
                customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                if (customStageWidth2 > 0) {
                    customStageWidth2 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    customStageWidth2 = hxd.Window.getInstance().get_width();
                }
                var dim:Float = customStageWidth2 * 0.3;     arg0FInfection2.set_minWidth(arg0FInfection3.set_maxWidth(Std.int(dim)));
                this.fInfection.set_minHeight(this.fInfection.set_maxHeight(this.heiContent));
                var user: User = pr.Game.ME.user;
                var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Niveau d'infection au Malaise : ::level::", { _level: pr.Game.ME.data.infectionTier }), null, true, this.fInfection);
                this.fInfection.getProperties(text).horizontalAlign = h2d.Flow.FlowAlign.Middle;
                var zzSmooth5: Null<Bool> = null;
                var arg0FInfection4: h2d.Object = this.fInfection;
                var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
                if (arg0FInfection4 != null) {
                    arg0FInfection4.addChild(line);
                }
                var linePivot: SpritePivot = line.pivot;
                linePivot.centerFactorX = 0.0;
                linePivot.centerFactorY = 0.0;
                linePivot.usingFactor = true;
                linePivot.isUndefined = false;
                if (zzSmooth5 != null) {
                    line.smooth = zzSmooth5;
                }
                var alphaKey = "co_alphaLine";     var v02: Null<Float> = (cast Data.gui.byId.get(alphaKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + alphaKey;
                }
                line.alpha = cast(v02, Float);
                var fInfectionMinWidth: Float = cast(this.fInfection.minWidth, Int);
                line.scaleX = fInfectionMinWidth;
                var pixelScale: Float = this.get_pixelScale();
                line.scaleY = pixelScale;
                var infectionRules = pr.Infection.getRulesActiveAt(pr.Game.ME.data.infectionTier);
                for (rule in infectionRules) {
                    var arg0FInfection5: FlowBox = this.fInfection;
                    var infectionRule: h2d.Tile = Assets.getInfectionRule(rule.ruleId);
                    get2 = Lang.t.get(rule.title, null);
                    flow = new h2d.Flow(null);
                    flow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                    flow.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    bitmap = new h2d.Bitmap(infectionRule, flow);
                    arg0PixelScale = this.get_pixelScale();
                    bitmap.scaleX = arg0PixelScale;
                    bitmap.scaleY = arg0PixelScale;
                    makeText2 = Assets.makeText(get2, 16777215, false, flow);
                    var wid = cast(this.fBossCell.maxWidth, Int) - bitmap.tile.width * bitmap.scaleX - flow.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText2.maxWidthWanted = wid;
                    makeText2.onResize();
                    arg0FInfection5.addChild(flow);
                }
            };
        }
        super.createControlLabel([
        cast { acts: [11, 13], label: Lang.t.get("Défiler", null), cond: function(): Bool {
                var outerWidth: Int = this.mainFlow.get_outerWidth();
                return outerWidth > ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()));
            } },
        cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }
        ]);
        this.onResize();
    }

    public override function onResize(): Void {
        super.onResize();
        this.bg.onResize();
        this.title.onResize();
        var title3: Text = this.title;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var n: Int = Std.int(customStageWidth - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        var titleX: Float = n;
        title3.x = titleX;
        {
            var title4: Text = this.title;
            var bg2: BG = this.bg;
            var str: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + str;
            }
            var process2: Process = bg2.process;
            var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var title5: Text = this.title;
            var value: Float = title5.get_textHeight() * title5.scaleY;
            var value2: Float = cast(v02, Float) * 0.01 * customStageHeight - Std.int(value);
            var titleY: Float = value2 * 0.5;
            title4.y = titleY;
        }
        var boxScroller2: UIBox = this.boxScroller;
        boxScroller2.onResize(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) * 0.9, 10.0 * this.get_pixelScale());
        var boxScroller5: UIBox = this.boxScroller;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var boxScroller3: UIBox = this.boxScroller;
        var x: Float = customStageWidth2 - (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) >> 1;
        {
            var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bg3: BG = this.bg;
            var str2: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
            var v03: Null<Float> = (cast Data.gui.byId.get(str2) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + str2;
            }
            var process3: Process = bg3.process;
            var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var boxScroller4: UIBox = this.boxScroller;
            var hei: Int = boxScroller4.hei;
            var value3: Float = boxScroller4.padV * boxScroller4.get_pixelScale();
            var y: Float = customStageHeight2 - cast(v03, Float) * 0.01 * customStageHeight3 - (hei + Std.int(value3) * 2) - Std.int(this.get_pixelScale() * 10.0);
            boxScroller5.x = x;
            boxScroller5.y = y;
        }
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller6: UIBox = this.boxScroller;
        var y2: Float = boxScrollerY + (boxScroller6.hei + Std.int(boxScroller6.padV * boxScroller6.get_pixelScale()) * 2 >> 1);
        sliderScroller3.y = y2;
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.mainFlow.get_outerWidth() > ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()))));
        var padV: Int = Std.int(this.get_pixelScale() * 5.0);
        {
            var mainFlow2: h2d.Flow = this.mainFlow;
            var bg4: BG = this.bg;
            var str3: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v04: Null<Float> = (cast Data.gui.byId.get(str3) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + str3;
            }
            var process4: Process = bg4.process;
            var customStageHeight4: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            mainFlow2.y = cast(v04, Float) * 0.01 * customStageHeight4 + padV;
        }
        {
            var mainFlow3: h2d.Flow = this.mainFlow;
            var padName: String = cast "pa_paddingLeftRight";
            var v05: Null<Float> = (cast Data.gui.byId.get(padName) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + padName;
            }
            var n2: Int = Std.int(this.get_pixelScale() * cast(v05, Float));
            mainFlow3.set_paddingLeft(n2);
            mainFlow3.set_paddingRight(n2);
        }
        this.mainFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        var outerWidth2: Int = this.mainFlow.get_outerWidth();
        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value4: Float;
        if (customStageWidth3 < outerWidth2) {
            value4 = this.boxScroller.y - Std.int(this.get_pixelScale() * 10.0);
        } else {
            var customStageHeight5: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bg5: BG = this.bg;
            var str4: String = (bg5.topBotSame ? "op_paddingTop" : "op_paddingBot");
            var v06: Null<Float> = (cast Data.gui.byId.get(str4) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + str4;
            }
            var process5: Process = bg5.process;
            var customStageHeight6: Float = customStageHeight5;
            var value5: Float = cast(v06, Float) * 0.01;
            var customStageHeight7: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            value4 = customStageHeight6 - value5 * customStageHeight7 - padV;
        }
        this.heiContent = Std.int(value4 - this.mainFlow.y);
        if (this.fGameplayMod != null) {
            this.fGameplayMod.reflow();
        }
        this.fBlueprint.reflow();
        if (this.fBossCell != null) {
            this.fBossCell.reflow();
        }
        this.fTimers.reflow();
        if (this.fInfection != null) {
            this.fInfection.reflow();
        }
        this.mainFlow.reflow();
        var mainFlow4: h2d.Flow = this.mainFlow;
        var outerWidth3: Int = this.mainFlow.get_outerWidth();
        var customStageWidth4: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x2: Float;
        if (customStageWidth4 < outerWidth3) {
            x2 = 0.0;
        } else {
            var customStageWidth5: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            x2 = customStageWidth5 - this.mainFlow.get_outerWidth() >> 1;
        }
        mainFlow4.x = x2;
        var sliderScroller5: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller8: UIBox = this.boxScroller;
        var n3: Int = boxScroller8.wid + Std.int(boxScroller8.padH * boxScroller8.get_pixelScale()) * 2;
        var mainFlowX: Float = this.mainFlow.x;
        var outerWidth4: Int = this.mainFlow.get_outerWidth();
        var customStageWidth6: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var value6: Float = -(mainFlowX / (outerWidth4 - customStageWidth6));
        sliderScroller5.x = boxScrollerX + n3 * (value6 < 0.0 ? 0.0 : (value6 > 1.0 ? 1.0 : value6));
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.controller.dispose();
        this.bg.removeChildren();
    }

    public override function update(): Void {
        inline function setFlowX(o: h2d.Flow, v: Float): Void {
            o.x = v;
        }
        inline function setX(o: HSprite, v: Float): Void {
            o.x = v;
        }
                super.update();
        if (this.mainFlow.get_outerWidth() > (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var flag: Bool;
            var rtInputAction422: Int = 13;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent2: tool.Controller = controller2.parent;
                var isDown: Bool;
                if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction422]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction422]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction422])) {
                    var primary: Int = parent2.get_bindings().primary[rtInputAction422];
                    var isDown2: Bool;
                    if (!((parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary)))) {
                        var secondary: Int = parent2.get_bindings().secondary[rtInputAction422];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                            isDown2 = false;
                        } else {
                            isDown2 = hxd.Key.isDown(secondary);
                        }
                    } else {
                        isDown2 = true;
                    }
                    if (!isDown2) {
                        var third: Int = parent2.get_bindings().third[rtInputAction422];
                        isDown = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third));
                    } else {
                        isDown = true;
                    }
                } else {
                    isDown = true;
                }
                flag = isDown || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction422)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction422)[1]);
            } else {
                flag = false;
            }
            if (flag) {
                var mainFlow2: h2d.Flow;
                mainFlow2 = this.mainFlow;
                setFlowX(mainFlow2, mainFlow2.x - Std.int(this.get_pixelScale() * 5.0));
                if (this.mainFlow.x < (-this.mainFlow.get_outerWidth() + ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())))) {
                    var mainFlow3: h2d.Flow;
                    mainFlow3 = this.mainFlow;
                    var minX: Int;
                    minX = -this.mainFlow.get_outerWidth();
                    var stageWid: Int;
                    stageWid = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                    mainFlow3.x = minX + stageWid;
                }
                var sliderScroller2: HSprite;
                sliderScroller2 = this.sliderScroller;
                setX(sliderScroller2, this.boxScroller.x + ({ var box: UIBox = this.boxScroller; box.wid + Std.int(box.padH * box.get_pixelScale()) * 2; }) * ({ var ratio: Float = -(this.mainFlow.x / (this.mainFlow.get_outerWidth() - ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())))); ratio < 0.0 ? 0.0 : (ratio > 1.0 ? 1.0 : ratio); }));
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var flag2: Bool;
            var rtInputAction4818: Int = 11;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent3: tool.Controller = controller3.parent;
                var isDown3: Bool;
                if (!parent3.padIsDown(parent3.get_bindings().padA[rtInputAction4818]) && !parent3.padIsDown(parent3.get_bindings().padB[rtInputAction4818]) && !parent3.padIsDown(parent3.get_bindings().padC[rtInputAction4818])) {
                    var primary2: Int = parent3.get_bindings().primary[rtInputAction4818];
                    var isDown4: Bool;
                    if (!((parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isDown(primary2)))) {
                        var secondary2: Int = parent3.get_bindings().secondary[rtInputAction4818];
                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                            isDown4 = false;
                        } else {
                            isDown4 = hxd.Key.isDown(secondary2);
                        }
                    } else {
                        isDown4 = true;
                    }
                    if (!isDown4) {
                        var third2: Int = parent3.get_bindings().third[rtInputAction4818];
                        isDown3 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isDown(third2));
                    } else {
                        isDown3 = true;
                    }
                } else {
                    isDown3 = true;
                }
                flag2 = isDown3 || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction4818)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction4818)[1]);
            } else {
                flag2 = false;
            }
            if (flag2) {
                var mainFlow4: h2d.Flow;
                mainFlow4 = this.mainFlow;
                setFlowX(mainFlow4, mainFlow4.x + Std.int(this.get_pixelScale() * 5.0));
                if (this.mainFlow.x > 0.0) {
                    var mainFlow5: h2d.Flow;
                    mainFlow5 = this.mainFlow;
                    mainFlow5.x = 0.0;
                }
                var sliderScroller3: HSprite;
                sliderScroller3 = this.sliderScroller;
                setX(sliderScroller3, this.boxScroller.x + ({ var box: UIBox = this.boxScroller; box.wid + Std.int(box.padH * box.get_pixelScale()) * 2; }) * ({ var ratio: Float = -(this.mainFlow.x / (this.mainFlow.get_outerWidth() - ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())))); ratio < 0.0 ? 0.0 : (ratio > 1.0 ? 1.0 : ratio); }));
            }
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var isPressed: Bool;
        var rtInputAction8613: Int = 16;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[rtInputAction8613]) && !parent4.padIsPressed(parent4.get_bindings().padB[rtInputAction8613]) && !parent4.padIsPressed(parent4.get_bindings().padC[rtInputAction8613])) {
                var primary3: Int = parent4.get_bindings().primary[rtInputAction8613];
                var isPressed2: Bool;
                if (!((parent4.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0 ? false : hxd.Key.isPressed(primary3)))) {
                    var secondary3: Int = parent4.get_bindings().secondary[rtInputAction8613];
                    if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                        isPressed2 = false;
                    } else {
                        isPressed2 = hxd.Key.isPressed(secondary3);
                    }
                } else {
                    isPressed2 = true;
                }
                if (!isPressed2) {
                    var third3: Int = parent4.get_bindings().third[rtInputAction8613];
                    isPressed = (parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0 ? false : hxd.Key.isPressed(third3));
                } else {
                    isPressed = true;
                }
            } else {
                isPressed = true;
            }
        } else {
            isPressed = false;
        }
        if (isPressed) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.destroyed = true;
            if (this.pauseUI != null && this.pauseUI.root != null) {
                this.pauseUI.root.set_visible(true);
            }
        }
    }
}
