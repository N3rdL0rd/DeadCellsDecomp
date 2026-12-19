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
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var33 == null) {
            var33 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var33, Float);
        pivot2.centerFactorY = cast(var34, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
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
        var var75: Int;
        var var161: Int;
        this.fGameplayMod.removeChildren();
        this.fGameplayMod.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0));
        var arg0FGameplayMod: h2d.Flow = this.fGameplayMod;
        var var65: Int = Std.int(this.get_pixelScale() * 5.0);
        arg0FGameplayMod.set_paddingLeft(var65);
        arg0FGameplayMod.set_paddingRight(var65);
        this.fGameplayMod.set_paddingTop(Std.int(this.get_pixelScale() * 5.0));
        var arg0FGameplayMod2: h2d.Flow = this.fGameplayMod;
        var arg0FGameplayMod3: h2d.Flow = this.fGameplayMod;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var75 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var75 = hxd.Window.getInstance().get_width();
        }
        arg0FGameplayMod2.set_minWidth(arg0FGameplayMod3.set_maxWidth(Std.int(var75 * 0.3)));
        this.fGameplayMod.set_minHeight(this.fGameplayMod.set_maxHeight(this.heiContent));
        var user: User = pr.Game.ME.user;
        var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Modificateurs Gameplay", null), null, true, this.fGameplayMod);
        var var91: Int = Std.int(this.get_pixelScale() * 2.0);
        this.fGameplayMod.getProperties(text).paddingLeft = var91;
        var arg0FGameplayMod4: h2d.Flow = this.fGameplayMod;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (arg0FGameplayMod4 != null) {
            arg0FGameplayMod4.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            line.smooth = zzSmooth1;
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line.alpha = cast(v02, Float);
        var fGameplayModMinWidth: Int = cast(this.fGameplayMod.minWidth, Int);
        line.posChanged = true;
        line.scaleX = fGameplayModMinWidth;
        var pixelScale: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale;
        if (pr.Game.ME.gameplayMods.length == 0) {
            var noneText: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Aucun", null), null, true, this.fGameplayMod);
            this.fGameplayMod.getProperties(noneText).set_isAbsolute(true);
            var fGameplayModMaxWidth: Null<Int> = this.fGameplayMod.maxWidth;
            var var130: Float = noneText.get_textWidth() * noneText.scaleX;
            var var136: Float = cast(fGameplayModMaxWidth, Int) - Std.int(var130) >> 1;
            var fGameplayModMaxHeight: Null<Int> = this.fGameplayMod.maxHeight;
            var var139: Float = noneText.get_textHeight() * noneText.scaleY;
            var var142: Int = cast(fGameplayModMaxHeight, Int) - Std.int(var139);
            noneText.posChanged = true;
            noneText.x = var136;
            noneText.posChanged = true;
            noneText.y = var142 >> 1;
        }
        for (gp in pr.Game.ME.gameplayMods) {
            text = new Text(this.fGameplayMod, false, null);
            var161 = Std.int(this.get_pixelScale() * 2.0);
            this.fGameplayMod.getProperties(text).paddingLeft = var161;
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
        var fBlueprint2: FlowBox = this.fBlueprint;
        var hSprite2: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fBlueprint2 != null) {
            fBlueprint2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        var line: HSprite = hSprite2;
        var v03: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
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
        var realHei2: Float;
        var realHei3: Float;
        for (bp in pr.Game.ME.hero.blueprints) {
            var scroll: HSprite;
            scroll = new HSprite(Assets.gameElements, "scroll", 0, null);
            if (fBp != null) {
                fBp.addChild(scroll);
            }
            var scrollPivot: SpritePivot;
            scrollPivot = scroll.pivot;
            scrollPivot.centerFactorX = 0.0;
            scrollPivot.centerFactorY = 0.0;
            scrollPivot.usingFactor = true;
            scrollPivot.isUndefined = false;
            var zzSmooth3: Null<Bool> = null;
            if (zzSmooth3 != null) {
                scroll.smooth = zzSmooth3;
            }
            icon = Icon.createItemIcon(bp, scroll);
            var var28: Float;
            var var82: h2d.col.IPoint;
            if (!scroll.destroyed && scroll.lib != null && scroll.groupName != null && scroll.frameData != null) {
                var scrollFrameData: FrameData;
                scrollFrameData = scroll.frameData;
                scroll.rawTile.setPosition(scrollFrameData.x, scrollFrameData.y);
                scroll.rawTile.setSize(scrollFrameData.wid, scrollFrameData.hei);
                var28 = scrollFrameData.realX;
                var realY2: Float;
                realY2 = scrollFrameData.realY;
                var realWid2: Float;
                realWid2 = scrollFrameData.realWid;
                realHei2 = scrollFrameData.realHei;
                var82 = new h2d.col.IPoint();
                if (!scroll.pivot.isUndefined && !scroll.pivot.usingFactor) {
                    var82.x = -Std.int(scroll.pivot.coordX + var28);
                    var82.y = -Std.int(scroll.pivot.coordY + realY2);
                } else {
                    if (!scroll.pivot.isUndefined && scroll.pivot.usingFactor) {
                        var82.x = -Std.int(realWid2 * scroll.pivot.centerFactorX + var28);
                        var82.y = -Std.int(realHei2 * scroll.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var28 = scroll.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = scroll.rawTile.height;
                var82 = new h2d.col.IPoint();
                if (!scroll.pivot.isUndefined && !scroll.pivot.usingFactor) {
                    var82.x = -Std.int(scroll.pivot.coordX);
                    var82.y = -Std.int(scroll.pivot.coordY);
                } else {
                    if (!scroll.pivot.isUndefined && scroll.pivot.usingFactor) {
                        var82.x = -Std.int(var28 * scroll.pivot.centerFactorX);
                        var82.y = -Std.int(rawTileHeight * scroll.pivot.centerFactorY);
                    }
                }
            }
            var scrollRawTile: h2d.Tile;
            scrollRawTile = scroll.rawTile;
            scroll.rawTile.dx = var82.x;
            var scrollRawTile2: h2d.Tile;
            scrollRawTile2 = scroll.rawTile;
            scroll.rawTile.dy = var82.y;
            var scrollRawTile3: h2d.Tile;
            scrollRawTile3 = scroll.rawTile;
            var28 = scroll.rawTile.width >> 1;
            var var292: h2d.col.IPoint;
            if (!scroll.destroyed && scroll.lib != null && scroll.groupName != null && scroll.frameData != null) {
                var scrollFrameData2: FrameData;
                scrollFrameData2 = scroll.frameData;
                scroll.rawTile.setPosition(scrollFrameData2.x, scrollFrameData2.y);
                scroll.rawTile.setSize(scrollFrameData2.wid, scrollFrameData2.hei);
                var realX2: Float;
                realX2 = scrollFrameData2.realX;
                var realY3: Float;
                realY3 = scrollFrameData2.realY;
                var realWid3: Float;
                realWid3 = scrollFrameData2.realWid;
                realHei3 = scrollFrameData2.realHei;
                var292 = new h2d.col.IPoint();
                if (!scroll.pivot.isUndefined && !scroll.pivot.usingFactor) {
                    var292.x = -Std.int(scroll.pivot.coordX + realX2);
                    var292.y = -Std.int(scroll.pivot.coordY + realY3);
                } else {
                    if (!scroll.pivot.isUndefined && scroll.pivot.usingFactor) {
                        var292.x = -Std.int(realWid3 * scroll.pivot.centerFactorX + realX2);
                        var292.y = -Std.int(realHei3 * scroll.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = scroll.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = scroll.rawTile.height;
                var292 = new h2d.col.IPoint();
                if (!scroll.pivot.isUndefined && !scroll.pivot.usingFactor) {
                    var292.x = -Std.int(scroll.pivot.coordX);
                    var292.y = -Std.int(scroll.pivot.coordY);
                } else {
                    if (!scroll.pivot.isUndefined && scroll.pivot.usingFactor) {
                        var292.x = -Std.int(rawTileWidth * scroll.pivot.centerFactorX);
                        var292.y = -Std.int(rawTileHeight2 * scroll.pivot.centerFactorY);
                    }
                }
            }
            var scrollRawTile4: h2d.Tile;
            scrollRawTile4 = scroll.rawTile;
            scroll.rawTile.dx = var292.x;
            var scrollRawTile5: h2d.Tile;
            scrollRawTile5 = scroll.rawTile;
            scroll.rawTile.dy = var292.y;
            icon.posChanged = true;
            icon.x = var28;
            icon.posChanged = true;
            var scrollRawTile6: h2d.Tile;
            scrollRawTile6 = scroll.rawTile;
            icon.y = scroll.rawTile.height >> 1;
            icon.setCenterRatio(0.5, 0.5);
            icons.push(scroll);
        }
        fBp.onBeforeReflow = () -> {
        var fBlueprintMaxWidth: Null<Int> = this.fBlueprint.maxWidth;
        var var22: Float = this.get_pixelScale() * 10.0;
        var var23: Int = cast(fBlueprintMaxWidth, Int) - Std.int(var22);
        fBp.set_maxWidth(var23);
        var var29: Int = Std.int(this.get_pixelScale() * 3.0);
        var verticalSpacing: Int = fBp.set_verticalSpacing(var29);
        fBp.set_horizontalSpacing(verticalSpacing);
        var var32: Int = 0;
        while (true) {
            var length2: Int = icons.length;
            if (var32 >= length2) {
                break;
            }
            var i: HSprite = icons[var32];
            var32++;
            var var35: GameInfos = this;
            var pixelScale: (Void -> Float) = var35.get_pixelScale;
            var pixelScale2: Float = var35.get_pixelScale();
            i.posChanged = true;
            i.scaleX = pixelScale2;
            i.posChanged = true;
            i.scaleY = pixelScale2;
        }
        return;
    };
        this.fBlueprint.onBeforeReflow = () -> __anon_36959(__ClosureCtx_24013.Ctx(this, bpText, line, fBp, noneText));
        if (pr.Game.ME.user.br_hasAny()) {
            this.fBossCell = FlowBox.createBoxMain(null, 5, 0, 0);
            this.fBossCell.box.alpha = 0.1;
            this.fBossCell.set_isVertical(true);
            this.fBossCell.padTop = cast 5;
            this.mainFlow.addChild(this.fBossCell);
            this.fBossCell.onBeforeReflow = function() {
        var var87: String;
        var arg0FBossCell12: FlowBox;
        var get7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var sub7: h2d.Tile;
        var var594: String;
        var flow8: h2d.Flow;
        var bitmap8: h2d.Bitmap;
        var arg0PixelScale8: Float;
        var makeText9: Text;
        var arg0FBossCell13: FlowBox;
        var get8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var sub8: h2d.Tile;
        var var667: String;
        var flow9: h2d.Flow;
        var bitmap9: h2d.Bitmap;
        var arg0PixelScale9: Float;
        var makeText10: Text;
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
        arg0FBossCell2.set_minWidth(arg0FBossCell3.set_maxWidth(Std.int(var6 * 0.3)));
        this.fBossCell.set_minHeight(this.fBossCell.set_maxHeight(this.heiContent));
        var user: User = pr.Game.ME.user;
        if (user.br_numActivated() <= 1) {
            var87 = GetText.inlineL113(Lang.t, "::num:: Cellule Souche de Boss activée", { _num: user.br_numActivated() });
        } else {
            var87 = GetText.inlineL113(Lang.t, "::num:: Cellules Souches de Boss activées", { _num: user.br_numActivated() });
        }
        var text: Text = Assets.makeText(var87, null, true, this.fBossCell);
        this.fBossCell.getProperties(text).horizontalAlign = h2d.FlowAlign.Middle;
        var arg0FBossCell4: FlowBox = this.fBossCell;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (arg0FBossCell4 != null) {
            arg0FBossCell4.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            line.smooth = zzSmooth4;
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line.alpha = cast(v02, Float);
        var fBossCellMinWidth: Int = cast(this.fBossCell.minWidth, Int);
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
            makeText2.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap.tile.width * bitmap.scaleX - flow.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
                makeText4.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap3.tile.width * bitmap3.scaleX - flow3.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
                makeText5.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap4.tile.width * bitmap4.scaleX - flow4.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
                makeText6.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap5.tile.width * bitmap5.scaleX - flow5.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
                makeText3.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap2.tile.width * bitmap2.scaleX - flow2.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
                makeText8.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap7.tile.width * bitmap7.scaleX - flow7.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
                makeText7.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap6.tile.width * bitmap6.scaleX - flow6.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
                makeText7.onResize();
                arg0FBossCell10.addChild(flow6);
        }
        if (user.br_hasAnyActivated()) {
            var prctP: Float = user.br_getForgeCappedRatio(1) * 100.0;
            var prctPP: Float = user.br_getForgeCappedRatio(2) * 100.0;
            var prctS: Float = user.br_getForgeCappedRatio(3) * 100.0;
            if (prctS > 0.0) {
                arg0FBossCell12 = this.fBossCell;
                get7 = Data.truelle.byId.get("Forge");
                sub7 = Assets.truelleIcons.sub(get7.tile.x * get7.tile.size, get7.tile.y * get7.tile.size, get7.tile.size, get7.tile.size);
                var594 = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}\n{::rang3::%@PE} maximum pour le rang {\"::name3::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false), _rang3: prctS, _name3: Lang.getRawItemUpgradeSuffix(3, false) });
                flow8 = new h2d.Flow(null);
                flow8.set_verticalAlign(h2d.FlowAlign.Middle);
                flow8.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                bitmap8 = new h2d.Bitmap(sub7, flow8);
                arg0PixelScale8 = this.get_pixelScale();
                bitmap8.posChanged = true;
                bitmap8.scaleX = arg0PixelScale8;
                bitmap8.posChanged = true;
                bitmap8.scaleY = arg0PixelScale8;
                makeText9 = Assets.makeText(var594, 16777215, false, flow8);
                makeText9.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap8.tile.width * bitmap8.scaleX - flow8.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
                makeText9.onResize();
                arg0FBossCell12.addChild(flow8);
            } else {
                arg0FBossCell13 = this.fBossCell;
                get8 = Data.truelle.byId.get("Forge");
                sub8 = Assets.truelleIcons.sub(get8.tile.x * get8.tile.size, get8.tile.y * get8.tile.size, get8.tile.size, get8.tile.size);
                var667 = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false) });
                flow9 = new h2d.Flow(null);
                flow9.set_verticalAlign(h2d.FlowAlign.Middle);
                flow9.set_horizontalSpacing(Std.int(5.0 * this.get_pixelScale()));
                bitmap9 = new h2d.Bitmap(sub8, flow9);
                arg0PixelScale9 = this.get_pixelScale();
                bitmap9.posChanged = true;
                bitmap9.scaleX = arg0PixelScale9;
                bitmap9.posChanged = true;
                bitmap9.scaleY = arg0PixelScale9;
                makeText10 = Assets.makeText(var667, 16777215, false, flow9);
                makeText10.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap9.tile.width * bitmap9.scaleX - flow9.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
            makeText11.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap10.tile.width * bitmap10.scaleX - flow10.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
            makeText12.maxWidthWanted = cast(this.fBossCell.maxWidth, Int) - bitmap11.tile.width * bitmap11.scaleX - flow11.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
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
        var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var timeS: Int;
        var flow: h2d.Flow;
        var langT: GetText;
        var dataLevel2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var name2: String;
        var tName: Text;
        var var122: Int;
        var properties: h2d.Flow.FlowProperties;
        var var123: Null<Int>;
        var tTotal: Text;
        var var138: Int;
        var properties2: h2d.Flow.FlowProperties;
        var var140: Null<Int>;
        var tTime: Text;
        var var160: Int;
        var properties3: h2d.Flow.FlowProperties;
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
        arg0FTimers.set_minWidth(arg0FTimers2.set_maxWidth(Std.int(var65 * 0.35)));
        this.fTimers.set_minHeight(this.fTimers.set_maxHeight(this.heiContent));
        this.fTimers.removeChildren();
        var fTimersMinWidth: Null<Int> = this.fTimers.minWidth;
        var fTimersPadH: Float = this.fTimers.padH;
        var realHei2: Float = this.get_pixelScale() * fTimersPadH;
        var widMax: Int = cast(fTimersMinWidth, Int) - Std.int(realHei2) * 2;
        if (pr.Game.ME.data.gameTimePerLevel != null) {
            var prevDt: Int = 0;
            var dataGameTimePerLevel: Array<Dynamic> = pr.Game.ME.data.gameTimePerLevel;
            var var27: hl.NativeArray<{ var id: String; var t: Float; }> = new hl.NativeArray<{ var id: String; var t: Float; }>(1);
            var27[0] = cast { id: pr.Game.ME.subLevels[0].map.id, t: pr.Game.ME.data.gameTimeS };
            var ar: Array<Dynamic> = dataGameTimePerLevel.concat(cast hl.types.ArrayObj.alloc(var27));
            for (dt in ar) {
                dataLevel = Data.level;
                byId2 = dataLevel.byId;
                if ((cast dataLevel.byId.get(dt.id) : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).group != 0) {
                    continue;
                }
                timeS = Std.int(dt.t);
                flow = new h2d.Flow(this.fTimers);
                flow.set_verticalAlign(h2d.FlowAlign.Top);
                langT = Lang.t;
                dataLevel2 = Data.level;
                byId3 = dataLevel2.byId;
                get2 = dataLevel2.byId.get(dt.id);
                name2 = get2.name;
                tName = Assets.makeText(langT.get(get2.name, null), null, true, flow);
                var122 = Std.int(cast(this.fTimers.minWidth, Int) * 0.6);
                properties = flow.getProperties(tName);
                var123 = var122;
                properties.minWidth = var123;
                tName.maxWidthWanted = cast(var123, Int);
                tName.onResize();
                tTotal = Assets.makeText(Lang.ftime(timeS, null, null), null, true, flow);
                tTotal.set_textAlign(h2d.Align.Right);
                var138 = Std.int(cast(this.fTimers.minWidth, Int) * 0.2);
                properties2 = flow.getProperties(tTotal);
                var140 = var138;
                properties2.minWidth = var140;
                tTotal.maxWidthWanted = cast(var140, Int);
                tTotal.onResize();
                tTime = Assets.makeText(Lang.ftime(timeS - prevDt, null, null), 5861804, true, flow);
                tTime.set_textAlign(h2d.Align.Right);
                var160 = Std.int(cast(this.fTimers.minWidth, Int) * 0.2);
                properties3 = flow.getProperties(tTime);
                v03 = var160;
                properties3.minWidth = v03;
                tTime.maxWidthWanted = cast(v03, Int);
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
        var arg0FInfection5: FlowBox;
        var infectionRule: h2d.Tile;
        var get2: String;
        var flow: h2d.Flow;
        var bitmap: h2d.Bitmap;
        var arg0PixelScale: Float;
        var makeText2: Text;
        var fBossCellMaxWidth: Float;
        var tile2: h2d.Tile;
        var tileWidth: Float;
        var scaleX2: Float;
        var var137: Float;
        var horizontalSpacing2: Int;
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
        arg0FInfection2.set_minWidth(arg0FInfection3.set_maxWidth(Std.int(var6 * 0.3)));
        this.fInfection.set_minHeight(this.fInfection.set_maxHeight(this.heiContent));
        var user: User = pr.Game.ME.user;
        var text: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Niveau d'infection au Malaise : ::level::", { _level: pr.Game.ME.data.infectionTier }), null, true, this.fInfection);
        this.fInfection.getProperties(text).horizontalAlign = h2d.FlowAlign.Middle;
        var arg0FInfection4: FlowBox = this.fInfection;
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (arg0FInfection4 != null) {
            arg0FInfection4.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = 0.0;
        linePivot.centerFactorY = 0.0;
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            line.smooth = zzSmooth5;
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        line.alpha = cast(v02, Float);
        var fInfectionMinWidth: Int = cast(this.fInfection.minWidth, Int);
        line.posChanged = true;
        line.scaleX = fInfectionMinWidth;
        var pixelScale: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale;
        var infectionRules: Array<Dynamic> = pr.Infection.getRulesActiveAt(pr.Game.ME.data.infectionTier);
        for (rule in infectionRules) {
            arg0FInfection5 = this.fInfection;
            infectionRule = Assets.getInfectionRule(rule.ruleId);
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
            fBossCellMaxWidth = cast(this.fBossCell.maxWidth, Int);
            tile2 = bitmap.tile;
            tileWidth = bitmap.tile.width;
            scaleX2 = bitmap.scaleX;
            var137 = fBossCellMaxWidth - tileWidth * bitmap.scaleX;
            horizontalSpacing2 = flow.horizontalSpacing;
            makeText2.maxWidthWanted = var137 - flow.horizontalSpacing - Std.int(this.get_pixelScale() * 5.0);
            makeText2.onResize();
            arg0FInfection5.addChild(flow);
        }
    };
        }
        var var442: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var442[0] = cast { acts: [11, 13], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var var9: Int;
        var outerWidth: Int = this.mainFlow.get_outerWidth();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var9 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var9 = hxd.Window.getInstance().get_width();
        }
        return outerWidth > var9;
    } };
        var442[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var442));
        this.onResize();
    }

    public override function onResize(): Void {
        super.onResize();
        this.bg.onResize();
        this.title.onResize();
        var title3: Text = this.title;
        var var47: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var47 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var47 = hxd.Window.getInstance().get_width();
        }
        var title2: Text = this.title;
        var var54: Int = Std.int(var47 - Std.int(title2.get_textWidth() * title2.scaleX)) >> 1;
        title3.posChanged = true;
        title3.x = var54;
        var title4: Text = this.title;
        var bg2: BG = this.bg;
        var var15: String = (bg2.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v02: Null<Float> = (cast Data.gui.byId.get(var15) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + var15;
        }
        var process2: Process = bg2.process;
        var var63: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var63 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var63 = hxd.Window.getInstance().get_height();
        }
        var title5: Text = this.title;
        var var69: Float = title5.get_textHeight() * title5.scaleY;
        var var77: Float = cast(v02, Float) * 0.01 * var63 - Std.int(var69);
        title4.posChanged = true;
        title4.y = var77 * 0.5;
        var boxScroller2: UIBox = this.boxScroller;
        var var85: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var85 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var85 = hxd.Window.getInstance().get_width();
        }
        boxScroller2.onResize(var85 * 0.9, 10.0 * this.get_pixelScale());
        var boxScroller5: UIBox = this.boxScroller;
        var var98: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var98 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var98 = hxd.Window.getInstance().get_width();
        }
        var boxScroller3: UIBox = this.boxScroller;
        var var110: Float = var98 - (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2) >> 1;
        var var115: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var115 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var115 = hxd.Window.getInstance().get_height();
        }
        var bg3: BG = this.bg;
        var var119: String = (bg3.topBotSame ? "op_paddingTop" : "op_paddingBot");
        var v03: Null<Float> = (cast Data.gui.byId.get(var119) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v03 == null) {
            throw "Castle - GUI : there is no float value for " + var119;
        }
        var process3: Process = bg3.process;
        var var133: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var133 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var133 = hxd.Window.getInstance().get_height();
        }
        var boxScroller4: UIBox = this.boxScroller;
        var hei2: Int = boxScroller4.hei;
        var var139: Float = boxScroller4.padV * boxScroller4.get_pixelScale();
        var var154: Float = var115 - cast(v03, Float) * 0.01 * var133 - (hei2 + Std.int(var139) * 2) - Std.int(this.get_pixelScale() * 10.0);
        boxScroller5.posChanged = true;
        boxScroller5.x = var110;
        boxScroller5.posChanged = true;
        boxScroller5.y = var154;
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
        var boxScroller7: UIBox = this.boxScroller;
        var sliderScroller4: HSprite = this.sliderScroller;
        var outerWidth: Int = this.mainFlow.get_outerWidth();
        var var187: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var187 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var187 = hxd.Window.getInstance().get_width();
        }
        boxScroller7.set_visible(sliderScroller4.set_visible(outerWidth > var187));
        var padV: Int = Std.int(this.get_pixelScale() * 5.0);
        var mainFlow2: h2d.Flow = this.mainFlow;
        var bg4: BG = this.bg;
        var var199: String = (bg4.exceptionDeMerde ? "op_paddingBot" : "op_paddingTop");
        var v04: Null<Float> = (cast Data.gui.byId.get(var199) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v04 == null) {
            throw "Castle - GUI : there is no float value for " + var199;
        }
        var process4: Process = bg4.process;
        var var213: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var213 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var213 = hxd.Window.getInstance().get_height();
        }
        mainFlow2.posChanged = true;
        mainFlow2.y = cast(v04, Float) * 0.01 * var213 + padV;
        var mainFlow3: h2d.Flow = this.mainFlow;
        var v05: Null<Float> = (cast Data.gui.byId.get("pa_paddingLeftRight") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v05 == null) {
            throw "Castle - GUI : there is no float value for " + "pa_paddingLeftRight";
        }
        var var237: Int = Std.int(this.get_pixelScale() * cast(v05, Float));
        mainFlow3.set_paddingLeft(var237);
        mainFlow3.set_paddingRight(var237);
        this.mainFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 3.0));
        var outerWidth2: Int = this.mainFlow.get_outerWidth();
        var var252: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var252 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var252 = hxd.Window.getInstance().get_width();
        }
        var var263: Float;
        if (var252 < outerWidth2) {
            var263 = this.boxScroller.y - Std.int(this.get_pixelScale() * 10.0);
        } else {
            var var268: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var268 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var268 = hxd.Window.getInstance().get_height();
            }
            var bg5: BG = this.bg;
            var var272: String = (bg5.topBotSame ? "op_paddingTop" : "op_paddingBot");
            var v06: Null<Float> = (cast Data.gui.byId.get(var272) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v06 == null) {
                throw "Castle - GUI : there is no float value for " + var272;
            }
            var process5: Process = bg5.process;
            var var282: Float = var268;
            var var285: Float = cast(v06, Float) * 0.01;
            var var290: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var290 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var290 = hxd.Window.getInstance().get_height();
            }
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
        var var315: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var315 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var315 = hxd.Window.getInstance().get_width();
        }
        var var317: Float;
        if (var315 < outerWidth3) {
            var317 = 0.0;
        } else {
            var var322: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var322 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var322 = hxd.Window.getInstance().get_width();
            }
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
        var var352: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var352 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var352 = hxd.Window.getInstance().get_width();
        }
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
        super.update();
        var outerWidth: Int = this.mainFlow.get_outerWidth();
        var var47: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var47 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var47 = hxd.Window.getInstance().get_width();
        }
        if (var47 < outerWidth) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var133: Bool;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent2: tool.Controller;
                parent2 = controller2.parent;
                var var113: Bool;
                if (!parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13]) && !parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var var79: Int;
                    var79 = parent2.get_bindings().primary[13];
                    var var87: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var79 >= 0) {
                        var87 = hxd.Key.isDown(var79);
                    } else {
                        var87 = false;
                    }
                    var var21: Bool;
                    if (!var87) {
                        var var91: Int;
                        var91 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var91 >= 0) {
                            var21 = hxd.Key.isDown(var91);
                        } else {
                            var21 = false;
                        }
                    } else {
                        var21 = true;
                    }
                    if (!var21) {
                        var var103: Int;
                        var103 = parent2.get_bindings().third[13];
                        var var23: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var103 >= 0) {
                            var23 = hxd.Key.isDown(var103);
                        } else {
                            var23 = false;
                        }
                        var113 = var23;
                    } else {
                        var113 = true;
                    }
                } else {
                    var113 = true;
                }
                var133 = var113 || parent2.padIsDown(parent2.defaultInputsForDir(13)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(13)[1]);
            } else {
                var133 = false;
            }
            if (var133) {
                var mainFlow2: h2d.Flow;
                mainFlow2 = this.mainFlow;
                var var140: Float;
                var140 = mainFlow2.x - Std.int(this.get_pixelScale() * 5.0);
                mainFlow2.posChanged = true;
                mainFlow2.x = var140;
                var mainFlowX: Float;
                mainFlowX = this.mainFlow.x;
                var outerWidth2: Int;
                outerWidth2 = this.mainFlow.get_outerWidth();
                var var151: Int;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var151 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var151 = hxd.Window.getInstance().get_width();
                }
                var var154: Float;
                var154 = -outerWidth2 + var151;
                if (mainFlowX < var154) {
                    var mainFlow3: h2d.Flow;
                    mainFlow3 = this.mainFlow;
                    var outerWidth3: Int;
                    outerWidth3 = this.mainFlow.get_outerWidth();
                    var var162: Int;
                    if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                        var162 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                    } else {
                        var162 = hxd.Window.getInstance().get_width();
                    }
                    mainFlow3.posChanged = true;
                    mainFlow3.x = -outerWidth3 + var162;
                }
                var sliderScroller2: HSprite;
                sliderScroller2 = this.sliderScroller;
                var boxScrollerX: Float;
                boxScrollerX = this.boxScroller.x;
                var boxScroller2: UIBox;
                boxScroller2 = this.boxScroller;
                var var178: Int;
                var178 = boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2;
                var mainFlowX2: Float;
                mainFlowX2 = this.mainFlow.x;
                var outerWidth4: Int;
                outerWidth4 = this.mainFlow.get_outerWidth();
                var var186: Int;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var186 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var186 = hxd.Window.getInstance().get_width();
                }
                var var191: Float;
                var191 = -(mainFlowX2 / (outerWidth4 - var186));
                sliderScroller2.posChanged = true;
                sliderScroller2.x = boxScrollerX + var178 * (var191 < 0.0 ? 0.0 : (var191 > 1.0 ? 1.0 : var191));
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var294: Bool;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller3.parent;
                var var274: Bool;
                if (!parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11]) && !parent3.padIsDown(parent3.get_bindings().padC[11])) {
                    var var236: Int;
                    var236 = parent3.get_bindings().primary[11];
                    var var246: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var236 >= 0) {
                        var246 = hxd.Key.isDown(var236);
                    } else {
                        var246 = false;
                    }
                    var var260: Bool;
                    if (!var246) {
                        var var250: Int;
                        var250 = parent3.get_bindings().secondary[11];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var250 >= 0) {
                            var260 = hxd.Key.isDown(var250);
                        } else {
                            var260 = false;
                        }
                    } else {
                        var260 = true;
                    }
                    if (!var260) {
                        var var264: Int;
                        var264 = parent3.get_bindings().third[11];
                        var var34: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var264 >= 0) {
                            var34 = hxd.Key.isDown(var264);
                        } else {
                            var34 = false;
                        }
                        var274 = var34;
                    } else {
                        var274 = true;
                    }
                } else {
                    var274 = true;
                }
                var294 = var274 || parent3.padIsDown(parent3.defaultInputsForDir(11)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(11)[1]);
            } else {
                var294 = false;
            }
            if (var294) {
                var mainFlow4: h2d.Flow;
                mainFlow4 = this.mainFlow;
                var var304: Float;
                var304 = mainFlow4.x + Std.int(this.get_pixelScale() * 5.0);
                mainFlow4.posChanged = true;
                mainFlow4.x = var304;
                var mainFlowX3: Float;
                mainFlowX3 = this.mainFlow.x;
                if (mainFlowX3 > 0.0) {
                    var mainFlow5: h2d.Flow;
                    mainFlow5 = this.mainFlow;
                    mainFlow5.posChanged = true;
                    mainFlow5.x = 0.0;
                }
                var sliderScroller3: HSprite;
                sliderScroller3 = this.sliderScroller;
                var boxScrollerX2: Float;
                boxScrollerX2 = this.boxScroller.x;
                var boxScroller3: UIBox;
                boxScroller3 = this.boxScroller;
                var var325: Int;
                var325 = boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2;
                var mainFlowX4: Float;
                mainFlowX4 = this.mainFlow.x;
                var outerWidth5: Int;
                outerWidth5 = this.mainFlow.get_outerWidth();
                var var333: Int;
                if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                    var333 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var333 = hxd.Window.getInstance().get_width();
                }
                var var338: Float;
                var338 = -(mainFlowX4 / (outerWidth5 - var333));
                sliderScroller3.posChanged = true;
                sliderScroller3.x = boxScrollerX2 + var325 * (var338 < 0.0 ? 0.0 : (var338 > 1.0 ? 1.0 : var338));
            }
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var var426: Bool;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[16]) && !parent4.padIsPressed(parent4.get_bindings().padB[16]) && !parent4.padIsPressed(parent4.get_bindings().padC[16])) {
                var var387: Int;
                var387 = parent4.get_bindings().primary[16];
                var var397: Bool;
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var387 >= 0) {
                    var397 = hxd.Key.isPressed(var387);
                } else {
                    var397 = false;
                }
                var var411: Bool;
                if (!var397) {
                    var var401: Int;
                    var401 = parent4.get_bindings().secondary[16];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var401 >= 0) {
                        var411 = hxd.Key.isPressed(var401);
                    } else {
                        var411 = false;
                    }
                } else {
                    var411 = true;
                }
                if (!var411) {
                    var var415: Int;
                    var415 = parent4.get_bindings().third[16];
                    var var425: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var415 >= 0) {
                        var425 = hxd.Key.isPressed(var415);
                    } else {
                        var425 = false;
                    }
                    var426 = var425;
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
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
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
            var var57: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var57 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var57 = hxd.Window.getInstance().get_width();
            }
            var18 = Std.int(var57 * 0.25);
        } else {
            var var65: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var65 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var65 = hxd.Window.getInstance().get_width();
            }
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
