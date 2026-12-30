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

enum __ClosureCtx_24013 {
    Ctx(arg0: GameInfos, arg1: Text, arg2: HSprite, arg3: h2d.Flow, arg4: Text);
}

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
        var var33: Null<Float> = 0.5;
        var var34: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var zzParent0: h2d.Object<Dynamic> = null;
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var33 == null) {
            var33 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var33, Float);
        pivot2.centerFactorY = cast(var34, Float);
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
                var var65: Int = Std.int(this.get_pixelScale() * 5.0);
                arg0FGameplayMod.set_paddingLeft(var65);
                arg0FGameplayMod.set_paddingRight(var65);
                this.fGameplayMod.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
                var arg0FGameplayMod2: h2d.Flow = this.fGameplayMod;
                var arg0FGameplayMod3: h2d.Flow = this.fGameplayMod;
                var var75: Int;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var75 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var75 = hxd.Window.getInstance().get_width();
                }
                var dim:Float = var75 * 0.3;     arg0FGameplayMod2.set_minWidth(arg0FGameplayMod3.set_maxWidth(Std.int(dim)));
                this.fGameplayMod.set_minHeight(this.fGameplayMod.set_maxHeight(this.heiContent));
                var user: User = pr.Game.ME.user;
                var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Modificateurs Gameplay", null), null, true, this.fGameplayMod);
                this.fGameplayMod.getProperties(text).paddingLeft = (Std.int(this.get_pixelScale() * 2.0));
                var zzSmooth1: Null<Bool> = null;
                var arg0FGameplayMod4: h2d.Object<Dynamic> = this.fGameplayMod;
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
                line.posChanged = true;
                line.scaleX = fGameplayModMinWidth;
                var pixelScale: Float = this.get_pixelScale();
                line.posChanged = true;
                line.scaleY = pixelScale;
                if (pr.Game.ME.gameplayMods.length == 0) {
                    var noneText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Aucun", null), null, true, this.fGameplayMod);
                    this.fGameplayMod.getProperties(noneText).set_isAbsolute(true);
                    var fGameplayModMaxWidth: Null<Int> = this.fGameplayMod.maxWidth;
                    var var136: Float = cast(fGameplayModMaxWidth, Int) - Std.int((noneText.get_textWidth() * noneText.scaleX)) >> 1;
                    var fGameplayModMaxHeight: Null<Int> = this.fGameplayMod.maxHeight;
                    var var142: Float = cast(fGameplayModMaxHeight, Int) - Std.int((noneText.get_textHeight() * noneText.scaleY)) >> 1;
                    noneText.posChanged = true;
                    noneText.x = var136;
                    noneText.posChanged = true;
                    noneText.y = var142;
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
        this.fBlueprint.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fBlueprint.padTop = cast 5;
        this.mainFlow.addChild(this.fBlueprint);
        var bpText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Schémas", null), null, true, this.fBlueprint);
        var zzSmooth2: Null<Bool> = null;
        var fBlueprint2: h2d.Object<Dynamic> = this.fBlueprint;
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
            var var82: h2d.col.IPoint;
            if (!scroll.destroyed && scroll.lib != null && scroll.groupName != null && scroll.frameData != null) {
                var scrollFrameData: FrameData = scroll.frameData;
                scroll.rawTile.setPosition(scrollFrameData.x, scrollFrameData.y);
                scroll.rawTile.setSize(scrollFrameData.wid, scrollFrameData.hei);
                var var28:Float = scrollFrameData.realX;
                var realY2: Float = scrollFrameData.realY;
                var realWid2: Float = scrollFrameData.realWid;
                var realHei2:Float = scrollFrameData.realHei;
                var82 = new h2d.col.IPoint();
                var rpPivot = scroll.pivot;
                if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                    var82.x = -Std.int(scroll.pivot.coordX + var28);
                    var82.y = -Std.int(scroll.pivot.coordY + realY2);
                } else {
                    var rpPivot2 = scroll.pivot;
                    if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                        var82.x = -Std.int(realWid2 * scroll.pivot.centerFactorX + var28);
                        var82.y = -Std.int(realHei2 * scroll.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var var28:Float = scroll.rawTile.width;
                var rawTileHeight: Float = scroll.rawTile.height;
                var82 = new h2d.col.IPoint();
                var rpPivot3 = scroll.pivot;
                if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                    var82.x = -Std.int(scroll.pivot.coordX);
                    var82.y = -Std.int(scroll.pivot.coordY);
                } else {
                    var rpPivot4 = scroll.pivot;
                    if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                        var82.x = -Std.int(var28 * scroll.pivot.centerFactorX);
                        var82.y = -Std.int(rawTileHeight * scroll.pivot.centerFactorY);
                    }
                }
            }
            scroll.rawTile.dx = var82.x;
            scroll.rawTile.dy = var82.y;
            var var28:Float = scroll.rawTile.width >> 1;
            var var292: h2d.col.IPoint;
            if (!scroll.destroyed && scroll.lib != null && scroll.groupName != null && scroll.frameData != null) {
                var scrollFrameData2: FrameData = scroll.frameData;
                scroll.rawTile.setPosition(scrollFrameData2.x, scrollFrameData2.y);
                scroll.rawTile.setSize(scrollFrameData2.wid, scrollFrameData2.hei);
                var realX2: Float = scrollFrameData2.realX;
                var realY3: Float = scrollFrameData2.realY;
                var realWid3: Float = scrollFrameData2.realWid;
                var realHei3:Float = scrollFrameData2.realHei;
                var292 = new h2d.col.IPoint();
                var rpPivot5 = scroll.pivot;
                if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                    var292.x = -Std.int(scroll.pivot.coordX + realX2);
                    var292.y = -Std.int(scroll.pivot.coordY + realY3);
                } else {
                    var rpPivot6 = scroll.pivot;
                    if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                        var292.x = -Std.int(realWid3 * scroll.pivot.centerFactorX + realX2);
                        var292.y = -Std.int(realHei3 * scroll.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth: Float = scroll.rawTile.width;
                var rawTileHeight2: Float = scroll.rawTile.height;
                var292 = new h2d.col.IPoint();
                var rpPivot7 = scroll.pivot;
                if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                    var292.x = -Std.int(scroll.pivot.coordX);
                    var292.y = -Std.int(scroll.pivot.coordY);
                } else {
                    var rpPivot8 = scroll.pivot;
                    if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                        var292.x = -Std.int(rawTileWidth * scroll.pivot.centerFactorX);
                        var292.y = -Std.int(rawTileHeight2 * scroll.pivot.centerFactorY);
                    }
                }
            }
            scroll.rawTile.dx = var292.x;
            scroll.rawTile.dy = var292.y;
            icon.posChanged = true;
            icon.x = var28;
            icon.posChanged = true;
            icon.y = scroll.rawTile.height >> 1;
            icon.setCenterRatio(0.5, 0.5);
            icons.push(scroll);
        }
        fBp.onBeforeReflow = () -> {
            var fBlueprintMaxWidth: Null<Int> = this.fBlueprint.maxWidth;
            fBp.set_maxWidth((cast(fBlueprintMaxWidth, Int) - Std.int((this.get_pixelScale() * 10.0))));
            var verticalSpacing: Int = fBp.set_verticalSpacing((Std.int(this.get_pixelScale() * 3.0)));
            fBp.set_horizontalSpacing(verticalSpacing);
            var var32=0; while(var32 < icons.length) {
                var i: HSprite = icons[var32];
                var32++;
                var pixelScale2: Float = this.get_pixelScale();
                i.posChanged = true;
                i.scaleX = pixelScale2;
                i.posChanged = true;
                i.scaleY = pixelScale2;
            }
            return;
        };
        this.fBlueprint.onBeforeReflow = function(): Void {
            this.fBlueprint.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
            var fBlueprint2: FlowBox = this.fBlueprint;
            var var38: Int = Std.int(this.get_pixelScale() * 5.0);
            fBlueprint2.set_paddingLeft(var38);
            fBlueprint2.set_paddingRight(var38);
            this.fBlueprint.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
            var fBlueprint3: FlowBox = this.fBlueprint;
            var fBlueprint4: FlowBox = this.fBlueprint;
            var childrenLength: Int = this.mainFlow.children.length;
            var var18: Null<Int>;
            if (childrenLength >= 2) {
                var18 = Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) * 0.25);
            } else {
                var var65: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                var18 = Std.int(var65 * 0.2);
            }
            fBlueprint3.set_minWidth(fBlueprint4.set_maxWidth(var18));
            this.fBlueprint.set_minHeight(this.fBlueprint.set_maxHeight(this.heiContent));
            bpText.onResize();
            fBp.reflow();
            this.fBlueprint.getProperties(bpText).paddingLeft = (Std.int(this.get_pixelScale() * 2.0));
            var fBlueprintMinWidth: Float = cast(this.fBlueprint.minWidth, Int);
            line.posChanged = true;
            line.scaleX = fBlueprintMinWidth;
            var pixelScale: Float = this.get_pixelScale();
            line.posChanged = true;
            line.scaleY = pixelScale;
            if (noneText != null) {
                noneText.onResize();
                var fBlueprintMaxWidth: Null<Int> = this.fBlueprint.maxWidth;
                var textWidth: Int = noneText.get_textWidth();
                var var116: Float = cast(fBlueprintMaxWidth, Int) - Std.int(textWidth * (noneText).scaleX) >> 1;
                var fBlueprintMaxHeight: Null<Int> = this.fBlueprint.maxHeight;
                var textHeight: Int = noneText.get_textHeight();
                var var122: Float = textHeight * (noneText).scaleY;
                var var125: Float = cast(fBlueprintMaxHeight, Int) - Std.int(var122) >> 1;
                noneText.posChanged = true;
                noneText.x = var116;
                noneText.posChanged = true;
                noneText.y = var125;
            }
        };
        if (pr.Game.ME.user.br_hasAny()) {
            this.fBossCell = FlowBox.createBoxMain(null, 5, 0, 0);
            this.fBossCell.box.alpha = 0.1;
            this.fBossCell.set_isVertical(true);
            this.fBossCell.padTop = cast 5;
            this.mainFlow.addChild(this.fBossCell);
            this.fBossCell.onBeforeReflow = function() {
                var get7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                var get8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                this.fBossCell.removeChildren();
                this.fBossCell.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
                var arg0FBossCell: FlowBox = this.fBossCell;
                var var6: Int = Std.int(this.get_pixelScale() * 5.0);
                arg0FBossCell.set_paddingLeft(var6);
                arg0FBossCell.set_paddingRight(var6);
                this.fBossCell.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
                var arg0FBossCell2: FlowBox = this.fBossCell;
                var arg0FBossCell3: FlowBox = this.fBossCell;
                var6 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                if (var6 > 0) {
                    var6 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var6 = hxd.Window.getInstance().get_width();
                }
                var dim:Float = var6 * 0.3;     arg0FBossCell2.set_minWidth(arg0FBossCell3.set_maxWidth(Std.int(dim)));
                this.fBossCell.set_minHeight(this.fBossCell.set_maxHeight(this.heiContent));
                var user: User = pr.Game.ME.user;
                var var87: String;
                if (user.br_numActivated() <= 1) {
                    var87 = GetText.inlineL113(Lang.t, "::num:: Cellule Souche de Boss activée", { _num: user.br_numActivated() });
                } else {
                    var87 = GetText.inlineL113(Lang.t, "::num:: Cellules Souches de Boss activées", { _num: user.br_numActivated() });
                }
                var text: Text = Assets.makeText(var87, null, true, this.fBossCell);
                this.fBossCell.getProperties(text).horizontalAlign = h2d.FlowAlign.Middle;
                var zzSmooth4: Null<Bool> = null;
                var arg0FBossCell4: h2d.Object<Dynamic> = this.fBossCell;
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
                line.posChanged = true;
                line.scaleX = fBossCellMinWidth;
                var pixelScale: Float = this.get_pixelScale();
                line.posChanged = true;
                line.scaleY = pixelScale;
                var t: h2d.Tile = Assets.getDifficulty(user.br_getDifficulty());
                if (t != null) {
                    var arg0FBossCell5: FlowBox = this.fBossCell;
                    var difficultyName: String = Lang.getDifficultyName(user.br_getDifficulty());
                    var flow: h2d.Flow = new h2d.Flow(null);
                    flow.set_verticalAlign(h2d.FlowAlign.Middle);
                    flow.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    var bitmap: h2d.Bitmap = new h2d.Bitmap(t, flow);
                    var arg0PixelScale: Float = this.get_pixelScale();
                    bitmap.posChanged = true;
                    bitmap.scaleX = arg0PixelScale;
                    bitmap.posChanged = true;
                    bitmap.scaleY = arg0PixelScale;
                    var makeText2: Text = Assets.makeText(difficultyName, 16777215, false, flow);
                    var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap.tile.width * bitmap.scaleX - flow.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText2.maxWidthWanted = wid;
                    makeText2.onResize();
                    arg0FBossCell5.addChild(flow);
                }
                var br_healFountainLockLevel2: Int = user.br_healFountainLockLevel();
                switch (br_healFountainLockLevel2) {
                    case 0:
                    case 1:
                        var arg0FBossCell7: FlowBox = this.fBossCell;
                        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain1");
                        var sub3: h2d.Tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                        var var243: String = GetText.inlineL113(Lang.t, "Réduit le nombre de fontaines de soin", null);
                        var flow3: h2d.Flow = new h2d.Flow(null);
                        flow3.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow3.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap3: h2d.Bitmap = new h2d.Bitmap(sub3, flow3);
                        var arg0PixelScale3: Float = this.get_pixelScale();
                        bitmap3.posChanged = true;
                        bitmap3.scaleX = arg0PixelScale3;
                        bitmap3.posChanged = true;
                        bitmap3.scaleY = arg0PixelScale3;
                        var makeText4: Text = Assets.makeText(var243, 16777215, false, flow3);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap3.tile.width * bitmap3.scaleX - flow3.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText4.maxWidthWanted = wid;
                        makeText4.onResize();
                        arg0FBossCell7.addChild(flow3);
                    case 2:
                        var arg0FBossCell8: FlowBox = this.fBossCell;
                        var item: h2d.Tile = Assets.getItem("FlaskRefill");
                        var realHei3: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (mais laisse des recharges unitaires de fiole de soin à la place)", null);
                        var flow4: h2d.Flow = new h2d.Flow(null);
                        flow4.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow4.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap4: h2d.Bitmap = new h2d.Bitmap(item, flow4);
                        var arg0PixelScale4: Float = this.get_pixelScale();
                        bitmap4.posChanged = true;
                        bitmap4.scaleX = arg0PixelScale4;
                        bitmap4.posChanged = true;
                        bitmap4.scaleY = arg0PixelScale4;
                        var makeText5: Text = Assets.makeText(realHei3, 16777215, false, flow4);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap4.tile.width * bitmap4.scaleX - flow4.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText5.maxWidthWanted = wid;
                        makeText5.onResize();
                        arg0FBossCell8.addChild(flow4);
                    case 3:
                        var arg0FBossCell9: FlowBox = this.fBossCell;
                        var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                        var sub4: h2d.Tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                        var var362: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (ne laisse que quelques recharges unitaires de fiole de soin)", null);
                        var flow5: h2d.Flow = new h2d.Flow(null);
                        flow5.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow5.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap5: h2d.Bitmap = new h2d.Bitmap(sub4, flow5);
                        var arg0PixelScale5: Float = this.get_pixelScale();
                        bitmap5.posChanged = true;
                        bitmap5.scaleX = arg0PixelScale5;
                        bitmap5.posChanged = true;
                        bitmap5.scaleY = arg0PixelScale5;
                        var makeText6: Text = Assets.makeText(var362, 16777215, false, flow5);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap5.tile.width * bitmap5.scaleX - flow5.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText6.maxWidthWanted = wid;
                        makeText6.onResize();
                        arg0FBossCell9.addChild(flow5);
                    default:
                        var arg0FBossCell6: FlowBox = this.fBossCell;
                        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                        var sub2: h2d.Tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                        var var173: String = GetText.inlineL113(Lang.t, "Retire tous moyens de remplir votre fiole de soin.", null);
                        var flow2: h2d.Flow = new h2d.Flow(null);
                        flow2.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow2.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap2: h2d.Bitmap = new h2d.Bitmap(sub2, flow2);
                        var arg0PixelScale2: Float = this.get_pixelScale();
                        bitmap2.posChanged = true;
                        bitmap2.scaleX = arg0PixelScale2;
                        bitmap2.posChanged = true;
                        bitmap2.scaleY = arg0PixelScale2;
                        var makeText3: Text = Assets.makeText(var173, 16777215, false, flow2);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap2.tile.width * bitmap2.scaleX - flow2.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText3.maxWidthWanted = wid;
                        makeText3.onResize();
                        arg0FBossCell6.addChild(flow2);
                }
                var br_getCellMultiplier2: Int = user.br_getCellMultiplier();
                switch (br_getCellMultiplier2) {
                    case 1:
                    case 2:
                        var arg0FBossCell11: FlowBox = this.fBossCell;
                        var get6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell2");
                        var sub6: h2d.Tile = Assets.truelleIcons.sub(get6.tile.x * get6.tile.size, get6.tile.y * get6.tile.size, get6.tile.size, get6.tile.size);
                        var var505: String = GetText.inlineL113(Lang.t, "2x plus de cellules sur les ennemis", null);
                        var flow7: h2d.Flow = new h2d.Flow(null);
                        flow7.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow7.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap7: h2d.Bitmap = new h2d.Bitmap(sub6, flow7);
                        var arg0PixelScale7: Float = this.get_pixelScale();
                        bitmap7.posChanged = true;
                        bitmap7.scaleX = arg0PixelScale7;
                        bitmap7.posChanged = true;
                        bitmap7.scaleY = arg0PixelScale7;
                        var makeText8: Text = Assets.makeText(var505, 16777215, false, flow7);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap7.tile.width * bitmap7.scaleX - flow7.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText8.maxWidthWanted = wid;
                        makeText8.onResize();
                        arg0FBossCell11.addChild(flow7);
                    default:
                        var arg0FBossCell10: FlowBox = this.fBossCell;
                        var get5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell3");
                        var sub5: h2d.Tile = Assets.truelleIcons.sub(get5.tile.x * get5.tile.size, get5.tile.y * get5.tile.size, get5.tile.size, get5.tile.size);
                        var var434: String = GetText.inlineL113(Lang.t, "3x plus de cellules sur les ennemis", null);
                        var flow6: h2d.Flow = new h2d.Flow(null);
                        flow6.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow6.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap6: h2d.Bitmap = new h2d.Bitmap(sub5, flow6);
                        var arg0PixelScale6: Float = this.get_pixelScale();
                        bitmap6.posChanged = true;
                        bitmap6.scaleX = arg0PixelScale6;
                        bitmap6.posChanged = true;
                        bitmap6.scaleY = arg0PixelScale6;
                        var makeText7: Text = Assets.makeText(var434, 16777215, false, flow6);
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
                        var var594: String = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}\n{::rang3::%@PE} maximum pour le rang {\"::name3::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false), _rang3: prctS, _name3: Lang.getRawItemUpgradeSuffix(3, false) });
                        var flow8: h2d.Flow = new h2d.Flow(null);
                        flow8.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow8.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap8: h2d.Bitmap = new h2d.Bitmap(sub7, flow8);
                        var arg0PixelScale8: Float = this.get_pixelScale();
                        bitmap8.posChanged = true;
                        bitmap8.scaleX = arg0PixelScale8;
                        bitmap8.posChanged = true;
                        bitmap8.scaleY = arg0PixelScale8;
                        var makeText9: Text = Assets.makeText(var594, 16777215, false, flow8);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap8.tile.width * bitmap8.scaleX - flow8.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText9.maxWidthWanted = wid;
                        makeText9.onResize();
                        arg0FBossCell12.addChild(flow8);
                    } else {
                        var arg0FBossCell13: FlowBox = this.fBossCell;
                        get8 = Data.truelle.byId.get("Forge");
                        var sub8: h2d.Tile = Assets.truelleIcons.sub(get8.tile.x * get8.tile.size, get8.tile.y * get8.tile.size, get8.tile.size, get8.tile.size);
                        var var667: String = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false) });
                        var flow9: h2d.Flow = new h2d.Flow(null);
                        flow9.set_verticalAlign(h2d.FlowAlign.Middle);
                        flow9.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                        var bitmap9: h2d.Bitmap = new h2d.Bitmap(sub8, flow9);
                        var arg0PixelScale9: Float = this.get_pixelScale();
                        bitmap9.posChanged = true;
                        bitmap9.scaleX = arg0PixelScale9;
                        bitmap9.posChanged = true;
                        bitmap9.scaleY = arg0PixelScale9;
                        var makeText10: Text = Assets.makeText(var667, 16777215, false, flow9);
                        var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap9.tile.width * bitmap9.scaleX - flow9.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText10.maxWidthWanted = wid;
                        makeText10.onResize();
                        arg0FBossCell13.addChild(flow9);
                    }
                }
                if (user.br_hasInfection()) {
                    var arg0FBossCell14: FlowBox = this.fBossCell;
                    var get9: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Infection");
                    var sub9: h2d.Tile = Assets.truelleIcons.sub(get9.tile.x * get9.tile.size, get9.tile.y * get9.tile.size, get9.tile.size, get9.tile.size);
                    var var739: String = GetText.inlineL113(Lang.t, "Les ennemis sont porteurs du Mal-être et une grande partie de la nourriture est infectée !", null);
                    var flow10: h2d.Flow = new h2d.Flow(null);
                    flow10.set_verticalAlign(h2d.FlowAlign.Middle);
                    flow10.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    var bitmap10: h2d.Bitmap = new h2d.Bitmap(sub9, flow10);
                    var arg0PixelScale10: Float = this.get_pixelScale();
                    bitmap10.posChanged = true;
                    bitmap10.scaleX = arg0PixelScale10;
                    bitmap10.posChanged = true;
                    bitmap10.scaleY = arg0PixelScale10;
                    var makeText11: Text = Assets.makeText(var739, 16777215, false, flow10);
                    var wid:Float = cast(this.fBossCell.maxWidth, Int) - bitmap10.tile.width * bitmap10.scaleX - flow10.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0); makeText11.maxWidthWanted = wid;
                    makeText11.onResize();
                    arg0FBossCell14.addChild(flow10);
                }
                if (user.br_hasAnyActivated() && user.br_numGot() == user.br_numActivated() && user.br_numGot() < 5) {
                    var arg0FBossCell15: FlowBox = this.fBossCell;
                    var get10: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BossCell");
                    var sub10: h2d.Tile = Assets.truelleIcons.sub(get10.tile.x * get10.tile.size, get10.tile.y * get10.tile.size, get10.tile.size, get10.tile.size);
                    var var815: String = GetText.inlineL113(Lang.t, "Permet d'obtenir la prochaine Cellule Souche de Boss !", null);
                    var flow11: h2d.Flow = new h2d.Flow(null);
                    flow11.set_verticalAlign(h2d.FlowAlign.Middle);
                    flow11.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    var bitmap11: h2d.Bitmap = new h2d.Bitmap(sub10, flow11);
                    var arg0PixelScale11: Float = this.get_pixelScale();
                    bitmap11.posChanged = true;
                    bitmap11.scaleX = arg0PixelScale11;
                    bitmap11.posChanged = true;
                    bitmap11.scaleY = arg0PixelScale11;
                    var makeText12: Text = Assets.makeText(var815, 16777215, false, flow11);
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
        this.fTimers.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.mainFlow.addChild(this.fTimers);
        this.fTimers.onBeforeReflow = function() {
            var var65: Int;
            var flow: h2d.Flow;
            var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
            var name2: String;
            var var122: Int;
            var v03: Null<Int>;
            this.fTimers.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
            this.fTimers.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var arg0FTimers: FlowBox = this.fTimers;
            var arg0FTimers2: FlowBox = this.fTimers;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var65 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var65 = hxd.Window.getInstance().get_width();
            }
            var dim:Float = var65 * 0.35;     arg0FTimers.set_minWidth(arg0FTimers2.set_maxWidth(Std.int(dim)));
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
                    var byId2: haxe.ds.StringMap<Dynamic> = dataLevel.byId;
                    if ((cast byId2.get(dt.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group != 0) {
                        continue;
                    }
                    var timeS: Int = Std.int(dt.t);
                    flow = new h2d.Flow(this.fTimers);
                    flow.set_verticalAlign(h2d.FlowAlign.Top);
                    var tName: Text = Assets.makeText(Lang.t.get((cast Data.level.byId.get(dt.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).name, null), null, true, flow);
                    var122 = Std.int(cast(this.fTimers.minWidth, Int) * 0.6);
                    var properties: h2d.Flow.FlowProperties = flow.getProperties(tName);
                    var xx:Float = cast((properties.minWidth = var122), Int);
                    tName.maxWidthWanted = xx;
                    tName.onResize();
                    var tTotal: Text = Assets.makeText(Lang.ftime(timeS, null, null), null, true, flow);
                    tTotal.set_textAlign(h2d.Align.Right);
                    var var138: Int = Std.int(cast(this.fTimers.minWidth, Int) * 0.2);
                    var properties2: h2d.Flow.FlowProperties = flow.getProperties(tTotal);
                    var xx:Float = cast((properties2.minWidth = var138), Int);
                    tTotal.maxWidthWanted = xx;
                    tTotal.onResize();
                    var tTime: Text = Assets.makeText(Lang.ftime(timeS - prevDt, null, null), 5861804, true, flow);
                    tTime.set_textAlign(h2d.Align.Right);
                    var var160: Int = Std.int(cast(this.fTimers.minWidth, Int) * 0.2);
                    var properties3: h2d.Flow.FlowProperties = flow.getProperties(tTime);
                    var xx:Float = cast((properties3.minWidth = var160), Int);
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
                var var6: Int = Std.int(this.get_pixelScale() * 5.0);
                arg0FInfection.set_paddingLeft(var6);
                arg0FInfection.set_paddingRight(var6);
                this.fInfection.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
                var arg0FInfection2: FlowBox = this.fInfection;
                var arg0FInfection3: FlowBox = this.fInfection;
                var6 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                if (var6 > 0) {
                    var6 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var6 = hxd.Window.getInstance().get_width();
                }
                var dim:Float = var6 * 0.3;     arg0FInfection2.set_minWidth(arg0FInfection3.set_maxWidth(Std.int(dim)));
                this.fInfection.set_minHeight(this.fInfection.set_maxHeight(this.heiContent));
                var user: User = pr.Game.ME.user;
                var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Niveau d'infection au Malaise : ::level::", { _level: pr.Game.ME.data.infectionTier }), null, true, this.fInfection);
                this.fInfection.getProperties(text).horizontalAlign = h2d.FlowAlign.Middle;
                var zzSmooth5: Null<Bool> = null;
                var arg0FInfection4: h2d.Object<Dynamic> = this.fInfection;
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
                line.posChanged = true;
                line.scaleX = fInfectionMinWidth;
                var pixelScale: Float = this.get_pixelScale();
                line.posChanged = true;
                line.scaleY = pixelScale;
                var infectionRules = pr.Infection.getRulesActiveAt(pr.Game.ME.data.infectionTier);
                for (rule in infectionRules) {
                    var arg0FInfection5: FlowBox = this.fInfection;
                    var infectionRule: h2d.Tile = Assets.getInfectionRule(rule.ruleId);
                    get2 = Lang.t.get(rule.title, null);
                    flow = new h2d.Flow(null);
                    flow.set_verticalAlign(h2d.FlowAlign.Middle);
                    flow.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                    bitmap = new h2d.Bitmap(infectionRule, flow);
                    arg0PixelScale = this.get_pixelScale();
                    bitmap.posChanged = true;
                    bitmap.scaleX = arg0PixelScale;
                    bitmap.posChanged = true;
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
        var var47: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var var54: Int = Std.int(var47 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        var titleX: Float = var54;
        title3.posChanged = true;
        title3.x = titleX;
        {
            var title4: Text = this.title;
            var bg2: BG = this.bg;
            var var15: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v02: Null<Float> = (cast Data.gui.byId.get(var15) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + var15;
            }
            var process2: Process = bg2.process;
            var var63: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var title5: Text = this.title;
            var var69: Float = title5.get_textHeight() * title5.scaleY;
            var var77: Float = cast(v02, Float) * 0.01 * var63 - Std.int(var69);
            var titleY: Float = var77 * 0.5;
            title4.posChanged = true;
            title4.y = titleY;
        }
        var boxScroller2: UIBox = this.boxScroller;
        boxScroller2.onResize(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) * 0.9, 10.0 * this.get_pixelScale());
        var boxScroller5: UIBox = this.boxScroller;
        var var98: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var boxScroller3: UIBox = this.boxScroller;
        var var110: Float = var98 - (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) >> 1;
        {
            var var115: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bg3: BG = this.bg;
            var var119: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
            var v03: Null<Float> = (cast Data.gui.byId.get(var119) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + var119;
            }
            var process3: Process = bg3.process;
            var var133: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var boxScroller4: UIBox = this.boxScroller;
            var hei2: Int = boxScroller4.hei;
            var var139: Float = boxScroller4.padV * boxScroller4.get_pixelScale();
            var var154: Float = var115 - cast(v03, Float) * 0.01 * var133 - (hei2 + Std.int(var139) * 2) - Std.int(this.get_pixelScale() * 10.0);
            boxScroller5.posChanged = true;
            boxScroller5.x = var110;
            boxScroller5.posChanged = true;
            boxScroller5.y = var154;
        }
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller6: UIBox = this.boxScroller;
        var var178: Float = boxScrollerY + (boxScroller6.hei + Std.int(boxScroller6.padV * boxScroller6.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.y = var178;
        this.boxScroller.set_visible(this.sliderScroller.set_visible(this.mainFlow.get_outerWidth() > ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()))));
        var padV: Int = Std.int(this.get_pixelScale() * 5.0);
        {
            var mainFlow2: h2d.Flow = this.mainFlow;
            var bg4: BG = this.bg;
            var var199: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
            var v04: Null<Float> = (cast Data.gui.byId.get(var199) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + var199;
            }
            var process4: Process = bg4.process;
            var var213: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            mainFlow2.posChanged = true;
            mainFlow2.y = cast(v04, Float) * 0.01 * var213 + padV;
        }
        {
            var mainFlow3: h2d.Flow = this.mainFlow;
            var padName: String = cast "pa_paddingLeftRight";
            var v05: Null<Float> = (cast Data.gui.byId.get(padName) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + padName;
            }
            var var237: Int = Std.int(this.get_pixelScale() * cast(v05, Float));
            mainFlow3.set_paddingLeft(var237);
            mainFlow3.set_paddingRight(var237);
        }
        this.mainFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        var outerWidth2: Int = this.mainFlow.get_outerWidth();
        var var252: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var263: Float;
        if (var252 < outerWidth2) {
            var263 = this.boxScroller.y - Std.int(this.get_pixelScale() * 10.0);
        } else {
            var var268: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bg5: BG = this.bg;
            var var272: String = (bg5.topBotSame ? "op_paddingTop" : "op_paddingBot");
            var v06: Null<Float> = (cast Data.gui.byId.get(var272) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + var272;
            }
            var process5: Process = bg5.process;
            var var282: Float = var268;
            var var285: Float = cast(v06, Float) * 0.01;
            var var290: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var263 = var282 - var285 * var290 - padV;
        }
        this.heiContent = Std.int(var263 - this.mainFlow.y);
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
        var var315: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var317: Float;
        if (var315 < outerWidth3) {
            var317 = 0.0;
        } else {
            var var322: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var317 = var322 - this.mainFlow.get_outerWidth() >> 1;
        }
        mainFlow4.posChanged = true;
        mainFlow4.x = var317;
        var sliderScroller5: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller8: UIBox = this.boxScroller;
        var var343: Int = boxScroller8.wid + Std.int(boxScroller8.padH * boxScroller8.get_pixelScale()) * 2;
        var mainFlowX: Float = this.mainFlow.x;
        var outerWidth4: Int = this.mainFlow.get_outerWidth();
        var var352: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var356: Float = -(mainFlowX / (outerWidth4 - var352));
        sliderScroller5.posChanged = true;
        sliderScroller5.x = boxScrollerX + var343 * (var356 < 0.0 ? 0.0 : (var356 > 1.0 ? 1.0 : var356));
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.controller.dispose();
        this.bg.removeChildren();
    }

    public override function update(): Void {
        inline function setFlowX(o: h2d.Flow, v: Float): Void {
            o.posChanged = true;
            o.x = v;
        }
        inline function setX(o: HSprite, v: Float): Void {
            o.posChanged = true;
            o.x = v;
        }
                super.update();
        if (this.mainFlow.get_outerWidth() > (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var133: Bool;
            var rtInputAction422: Int = 13;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent2: tool.Controller = controller2.parent;
                var var113: Bool;
                if (!parent2.padIsDown(parent2.get_bindings().padA[rtInputAction422]) && !parent2.padIsDown(parent2.get_bindings().padB[rtInputAction422]) && !parent2.padIsDown(parent2.get_bindings().padC[rtInputAction422])) {
                    var var79: Int = parent2.get_bindings().primary[rtInputAction422];
                    var var21: Bool;
                    if (!((parent2.mode & tool.Controller.ENABLE_KEY == 0 || var79 < 0 ? false : hxd.Key.isDown(var79)))) {
                        var var91: Int = parent2.get_bindings().secondary[rtInputAction422];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var91 < 0) {
                            var21 = false;
                        } else {
                            var21 = hxd.Key.isDown(var91);
                        }
                    } else {
                        var21 = true;
                    }
                    if (!var21) {
                        var var103: Int = parent2.get_bindings().third[rtInputAction422];
                        var113 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var103 < 0 ? false : hxd.Key.isDown(var103));
                    } else {
                        var113 = true;
                    }
                } else {
                    var113 = true;
                }
                var133 = var113 || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction422)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(rtInputAction422)[1]);
            } else {
                var133 = false;
            }
            if (var133) {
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
                    mainFlow3.posChanged = true;
                    mainFlow3.x = minX + stageWid;
                }
                var sliderScroller2: HSprite;
                sliderScroller2 = this.sliderScroller;
                setX(sliderScroller2, this.boxScroller.x + ({ var box: UIBox = this.boxScroller; box.wid + Std.int(box.padH * box.get_pixelScale()) * 2; }) * ({ var ratio: Float = -(this.mainFlow.x / (this.mainFlow.get_outerWidth() - ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())))); ratio < 0.0 ? 0.0 : (ratio > 1.0 ? 1.0 : ratio); }));
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var294: Bool;
            var rtInputAction4818: Int = 11;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent3: tool.Controller = controller3.parent;
                var var274: Bool;
                if (!parent3.padIsDown(parent3.get_bindings().padA[rtInputAction4818]) && !parent3.padIsDown(parent3.get_bindings().padB[rtInputAction4818]) && !parent3.padIsDown(parent3.get_bindings().padC[rtInputAction4818])) {
                    var var236: Int = parent3.get_bindings().primary[rtInputAction4818];
                    var var260: Bool;
                    if (!((parent3.mode & tool.Controller.ENABLE_KEY == 0 || var236 < 0 ? false : hxd.Key.isDown(var236)))) {
                        var var250: Int = parent3.get_bindings().secondary[rtInputAction4818];
                        if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var250 < 0) {
                            var260 = false;
                        } else {
                            var260 = hxd.Key.isDown(var250);
                        }
                    } else {
                        var260 = true;
                    }
                    if (!var260) {
                        var var264: Int = parent3.get_bindings().third[rtInputAction4818];
                        var274 = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var264 < 0 ? false : hxd.Key.isDown(var264));
                    } else {
                        var274 = true;
                    }
                } else {
                    var274 = true;
                }
                var294 = var274 || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction4818)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(rtInputAction4818)[1]);
            } else {
                var294 = false;
            }
            if (var294) {
                var mainFlow4: h2d.Flow;
                mainFlow4 = this.mainFlow;
                setFlowX(mainFlow4, mainFlow4.x + Std.int(this.get_pixelScale() * 5.0));
                if (this.mainFlow.x > 0.0) {
                    var mainFlow5: h2d.Flow;
                    mainFlow5 = this.mainFlow;
                    mainFlow5.posChanged = true;
                    mainFlow5.x = 0.0;
                }
                var sliderScroller3: HSprite;
                sliderScroller3 = this.sliderScroller;
                setX(sliderScroller3, this.boxScroller.x + ({ var box: UIBox = this.boxScroller; box.wid + Std.int(box.padH * box.get_pixelScale()) * 2; }) * ({ var ratio: Float = -(this.mainFlow.x / (this.mainFlow.get_outerWidth() - ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())))); ratio < 0.0 ? 0.0 : (ratio > 1.0 ? 1.0 : ratio); }));
            }
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var var426: Bool;
        var rtInputAction8613: Int = 16;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[rtInputAction8613]) && !parent4.padIsPressed(parent4.get_bindings().padB[rtInputAction8613]) && !parent4.padIsPressed(parent4.get_bindings().padC[rtInputAction8613])) {
                var var387: Int = parent4.get_bindings().primary[rtInputAction8613];
                var var411: Bool;
                if (!((parent4.mode & tool.Controller.ENABLE_KEY == 0 || var387 < 0 ? false : hxd.Key.isPressed(var387)))) {
                    var var401: Int = parent4.get_bindings().secondary[rtInputAction8613];
                    if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var401 < 0) {
                        var411 = false;
                    } else {
                        var411 = hxd.Key.isPressed(var401);
                    }
                } else {
                    var411 = true;
                }
                if (!var411) {
                    var var415: Int = parent4.get_bindings().third[rtInputAction8613];
                    var426 = (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var415 < 0 ? false : hxd.Key.isPressed(var415));
                } else {
                    var426 = true;
                }
            } else {
                var426 = true;
            }
        } else {
            var426 = false;
        }
        if (var426) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            this.destroyed = true;
            if (this.pauseUI != null && this.pauseUI.root != null) {
                this.pauseUI.root.set_visible(true);
            }
        }
    }

    public static function __anon_36959(arg0: __ClosureCtx_24013): Void {
        (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.set_verticalSpacing(Std.int((switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).get_pixelScale() * 10.0));
        var fBlueprint2: FlowBox = (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint;
        var var38: Int = Std.int((switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).get_pixelScale() * 5.0);
        fBlueprint2.set_paddingLeft(var38);
        fBlueprint2.set_paddingRight(var38);
        (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.set_paddingTop(Std.int((switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).get_pixelScale() * 5.0));
        var fBlueprint3: FlowBox = (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint;
        var fBlueprint4: FlowBox = (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint;
        var childrenLength: Int = (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).mainFlow.children.length;
        var var18: Null<Int>;
        if (childrenLength >= 2) {
            var var57: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var18 = Std.int(var57 * 0.25);
        } else {
            var var65: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var18 = Std.int(var65 * 0.2);
        }
        fBlueprint3.set_minWidth(fBlueprint4.set_maxWidth(var18));
        (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.set_minHeight((switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.set_maxHeight((switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).heiContent));
        (switch (arg0) { case __ClosureCtx_24013.Ctx(_, __param, _, _, _): __param; }).onResize();
        (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, __param, _): __param; }).reflow();
        var var86: Int = Std.int((switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).get_pixelScale() * 2.0);
        (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.getProperties((switch (arg0) { case __ClosureCtx_24013.Ctx(_, __param, _, _, _): __param; })).paddingLeft = var86;
        var fBlueprintMinWidth: Int = cast((switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.minWidth, Int);
        (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, __param, _, _): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, __param, _, _): __param; }).scaleX = fBlueprintMinWidth;
        var pixelScale: Float = (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).get_pixelScale();
        (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, __param, _, _): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, __param, _, _): __param; }).scaleY = pixelScale;
        if ((switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }) != null) {
            (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }).onResize();
            var fBlueprintMaxWidth: Null<Int> = (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.maxWidth;
            var textWidth: Int = (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }).get_textWidth();
            var var110: Text = (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; });
            var var116: Float = cast(fBlueprintMaxWidth, Int) - Std.int(textWidth * var110.scaleX) >> 1;
            var fBlueprintMaxHeight: Null<Int> = (switch (arg0) { case __ClosureCtx_24013.Ctx(__param, _, _, _, _): __param; }).fBlueprint.maxHeight;
            var textHeight: Int = (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }).get_textHeight();
            var var121: Text = (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; });
            var var122: Float = textHeight * var121.scaleY;
            var var125: Int = cast(fBlueprintMaxHeight, Int) - Std.int(var122);
            (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }).posChanged = true;
            (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }).x = var116;
            (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }).posChanged = true;
            (switch (arg0) { case __ClosureCtx_24013.Ctx(_, _, _, _, __param): __param; }).y = var125 >> 1;
        }
    }
}
