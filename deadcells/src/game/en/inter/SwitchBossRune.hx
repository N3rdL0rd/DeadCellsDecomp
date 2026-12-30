// This file has been completely decompiled.
package en.inter;

import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlIcon;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process as Pkg_ui_Process;
import ui.Text;

import level.LevelMap;
import level.Room;
import ui.BossCell;
import ui.HUD;
import ui.LightTip;
import libs.heaps.GamePad;
import libs.misc.TType;
import ui.SummaryBossRuneEffect;
class ToolTipBossRune extends Pkg_ui_Process {
    public var sbr: en.inter.SwitchBossRune;
    public var fb: FlowBox;
    public var oldFb: FlowBox;
    public var iconLeft: ControlIcon;
    public var iconRight: ControlIcon;

    public function new(sbr: en.inter.SwitchBossRune) {
        super(sbr._level);
        this.sbr = sbr;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_CTX_UI);
        var var10: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var10[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        var10[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var10));
        this.onResize();
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.root.alpha; }, function(_setV: Dynamic): Void { this.root.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 150.0);
        var tw3: Tweenie = this.tw;
        var fbY: Float = this.fb.y;
        var var71: Float = this.get_pixelScale() * 20.0;
        
        
        
        

        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    }, fbY + Std.int(var71), this.fb.y, 150.0);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var iconLeft2: ControlIcon = this.iconLeft;
        if (iconLeft2 != null && iconLeft2.parent != null) {
            iconLeft2.parent.removeChild(iconLeft2);
        }
        var iconRight2: ControlIcon = this.iconRight;
        if (iconRight2 != null && iconRight2.parent != null) {
            iconRight2.parent.removeChild(iconRight2);
        }
        if (this.oldFb != null) {
            this.oldFb.removeChildren();
        }
        this.fb.removeChildren();
    }

    public override function onResize(): Void {
        super.onResize();
        this.root.removeChildren();
        var user: User = pr.Game.ME.user;
        this.iconLeft = ControlIcon.action(11, 0.5, 0.5, null);
        this.root.addChild(this.iconLeft);
        this.iconRight = ControlIcon.action(13, 0.5, 0.5, null);
        this.root.addChild(this.iconRight);
        this.root.addChildAt(this.fControlLabel, 1);
        this.updateDetails(null);
    }

    public function updateDetails(add: Null<Bool>): Void {
        var _tween: Tween;
        if (this.fb != null) {
            if (this.oldFb != null) {
                var oldFb2: FlowBox;
                oldFb2 = this.oldFb;
                if (oldFb2 != null && oldFb2.parent != null) {
                    oldFb2.parent.removeChild(oldFb2);
                }
            }
            this.oldFb = this.fb;
            if (add != null) {
                var sbrTw: Tweenie;
                sbrTw = this.sbr.tw;
                

                
                

                

                _tween = sbrTw.create_(function(): Dynamic { return this.oldFb.x; }, function(_setV: Dynamic) {
        var arg0OldFb: FlowBox = this.oldFb;
        arg0OldFb.posChanged = true;
        arg0OldFb.x = cast(_setV, Float);
    }, null, this.oldFb.x + (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * (cast(add, Bool) ? 1 : -1), null, 200.0);
                _tween.onEnd = this.oldFb.remove;
            } else {
                var oldFb3: FlowBox;
                oldFb3 = this.oldFb;
                if (oldFb3 != null && oldFb3.parent != null) {
                    oldFb3.parent.removeChild(oldFb3);
                }
            }
        }
        this.fb = FlowBox.createBoxValidationWithBiomeParam(this.root, cast 10, cast 10);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var user: User = this.sbr._level.game.user;
        if (user.br_numActivated() == 0) {
            this.fb.addChild(Assets.makeMedievalText(GetText.inlineL113(Lang.t, "AUCUNE CELLULE SOUCHE DE BOSS", null), null, null, null));
        } else {
            if (user.br_numActivated() <= 1) {
                this.fb.addChild(Assets.makeMedievalText(GetText.inlineL113(Lang.t, "::rune:: CELLULE SOUCHE DE BOSS ACTIVÉE", { _rune: user.br_numActivated() }), null, null, null));
            } else {
                this.fb.addChild(Assets.makeMedievalText(GetText.inlineL113(Lang.t, "::rune:: CELLULES SOUCHES DE BOSS ACTIVÉES", { _rune: user.br_numActivated() }), null, null, null));
            }
        }
        var var42: Null<Int> = 0;
        var var130: Null<Float> = cast 0;
        var var132: Null<Float> = cast 0;
        var rtSpriteSmooth74: Null<Bool> = null;
        var fb2: h2d.Object<Dynamic> = this.fb;
        if (var132 == null) {
            var132 = 0.0;
        }
        if (var130 == null) {
            var130 = 0.0;
        }
        if (var42 == null) {
            var42 = 0;
        }
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", var42);
        if (fb2 != null) {
            fb2.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = cast(var130, Float);
        linePivot.centerFactorY = cast(var132, Float);
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (rtSpriteSmooth74 != null) {
            line.smooth = rtSpriteSmooth74;
        }
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        line.alpha = cast(v02, Float);
        var pixelScale: Float = this.get_pixelScale();
        line.posChanged = true;
        line.scaleY = pixelScale;
        var flowDetail: h2d.Flow = new h2d.Flow(this.fb);
        flowDetail.set_isVertical(true);
        flowDetail.set_maxHeight(Std.int(this.get_pixelScale() * 125.0));
        flowDetail.set_multiline(true);
        flowDetail.set_horizontalSpacing(flowDetail.set_verticalSpacing(Std.int(this.get_pixelScale() * 10.0)));
        var t: h2d.Tile = Assets.getDifficulty(user.br_getDifficulty());
        if (t != null) {
            var difficultyName: String = Lang.getDifficultyName(user.br_getDifficulty());
            var flow: h2d.Flow = new h2d.Flow(null);
            flow.set_verticalAlign(h2d.FlowAlign.Middle);
            flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap: h2d.Bitmap = new h2d.Bitmap(t, flow);
            var makeText2: Text = Assets.makeText(difficultyName, 16777215, false, flow);
            var w2: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText2.maxWidthWanted = w2;
            makeText2.onResize();
            var pixelScale2: Float = this.get_pixelScale();
            bitmap.posChanged = true;
            bitmap.scaleX = pixelScale2;
            bitmap.posChanged = true;
            bitmap.scaleY = pixelScale2;
            flowDetail.addChild(flow);
        }
        var br_healFountainLockLevel2: Int = user.br_healFountainLockLevel();
        switch (br_healFountainLockLevel2) {
            case 0:
            case 1:
                var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain1");
                var sub3: h2d.Tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                var var271: String = GetText.inlineL113(Lang.t, "Réduit le nombre de fontaines de soin", null);
                var flow3: h2d.Flow = new h2d.Flow(null);
                flow3.set_verticalAlign(h2d.FlowAlign.Middle);
                flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap3: h2d.Bitmap = new h2d.Bitmap(sub3, flow3);
                var makeText4: Text = Assets.makeText(var271, 16777215, false, flow3);
                var w4: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText4.maxWidthWanted = w4;
                makeText4.onResize();
                var pixelScale4: Float = this.get_pixelScale();
                bitmap3.posChanged = true;
                bitmap3.scaleX = pixelScale4;
                bitmap3.posChanged = true;
                bitmap3.scaleY = pixelScale4;
                flowDetail.addChild(flow3);
            case 2:
                var item: h2d.Tile = Assets.getItem("FlaskRefill");
                var var304: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (mais laisse des recharges unitaires de fiole de soin à la place)", null);
                var flow4: h2d.Flow = new h2d.Flow(null);
                flow4.set_verticalAlign(h2d.FlowAlign.Middle);
                flow4.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap4: h2d.Bitmap = new h2d.Bitmap(item, flow4);
                var makeText5: Text = Assets.makeText(var304, 16777215, false, flow4);
                var w5: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText5.maxWidthWanted = w5;
                makeText5.onResize();
                var pixelScale5: Float = this.get_pixelScale();
                bitmap4.posChanged = true;
                bitmap4.scaleX = pixelScale5;
                bitmap4.posChanged = true;
                bitmap4.scaleY = pixelScale5;
                flowDetail.addChild(flow4);
            case 3:
                var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                var sub4: h2d.Tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                var var360: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (ne laisse que quelques recharges unitaires de fiole de soin)", null);
                var flow5: h2d.Flow = new h2d.Flow(null);
                flow5.set_verticalAlign(h2d.FlowAlign.Middle);
                flow5.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap5: h2d.Bitmap = new h2d.Bitmap(sub4, flow5);
                var makeText6: Text = Assets.makeText(var360, 16777215, false, flow5);
                var w6: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText6.maxWidthWanted = w6;
                makeText6.onResize();
                var pixelScale6: Float = this.get_pixelScale();
                bitmap5.posChanged = true;
                bitmap5.scaleX = pixelScale6;
                bitmap5.posChanged = true;
                bitmap5.scaleY = pixelScale6;
                flowDetail.addChild(flow5);
            default:
                var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                var sub2: h2d.Tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                var var215: String = GetText.inlineL113(Lang.t, "Retire tous moyens de remplir votre fiole de soin.", null);
                var flow2: h2d.Flow = new h2d.Flow(null);
                flow2.set_verticalAlign(h2d.FlowAlign.Middle);
                flow2.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap2: h2d.Bitmap = new h2d.Bitmap(sub2, flow2);
                var makeText3: Text = Assets.makeText(var215, 16777215, false, flow2);
                var w3: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText3.maxWidthWanted = w3;
                makeText3.onResize();
                var pixelScale3: Float = this.get_pixelScale();
                bitmap2.posChanged = true;
                bitmap2.scaleX = pixelScale3;
                bitmap2.posChanged = true;
                bitmap2.scaleY = pixelScale3;
                flowDetail.addChild(flow2);
        }
        var br_getCellMultiplier2: Int = user.br_getCellMultiplier();
        switch (br_getCellMultiplier2) {
            case 1:
            case 2:
                var get6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell2");
                var sub6: h2d.Tile = Assets.truelleIcons.sub(get6.tile.x * get6.tile.size, get6.tile.y * get6.tile.size, get6.tile.size, get6.tile.size);
                var var473: String = GetText.inlineL113(Lang.t, "2x plus de cellules sur les ennemis", null);
                var flow7: h2d.Flow = new h2d.Flow(null);
                flow7.set_verticalAlign(h2d.FlowAlign.Middle);
                flow7.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap7: h2d.Bitmap = new h2d.Bitmap(sub6, flow7);
                var makeText8: Text = Assets.makeText(var473, 16777215, false, flow7);
                var w8: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText8.maxWidthWanted = w8;
                makeText8.onResize();
                var pixelScale8: Float = this.get_pixelScale();
                bitmap7.posChanged = true;
                bitmap7.scaleX = pixelScale8;
                bitmap7.posChanged = true;
                bitmap7.scaleY = pixelScale8;
                flowDetail.addChild(flow7);
            default:
                var get5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell3");
                var sub5: h2d.Tile = Assets.truelleIcons.sub(get5.tile.x * get5.tile.size, get5.tile.y * get5.tile.size, get5.tile.size, get5.tile.size);
                var var417: String = GetText.inlineL113(Lang.t, "3x plus de cellules sur les ennemis", null);
                var flow6: h2d.Flow = new h2d.Flow(null);
                flow6.set_verticalAlign(h2d.FlowAlign.Middle);
                flow6.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap6: h2d.Bitmap = new h2d.Bitmap(sub5, flow6);
                var makeText7: Text = Assets.makeText(var417, 16777215, false, flow6);
                var w7: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText7.maxWidthWanted = w7;
                makeText7.onResize();
                var pixelScale7: Float = this.get_pixelScale();
                bitmap6.posChanged = true;
                bitmap6.scaleX = pixelScale7;
                bitmap6.posChanged = true;
                bitmap6.scaleY = pixelScale7;
                flowDetail.addChild(flow6);
        }
        if (user.br_hasAnyActivated()) {
            var prctP: Float = user.br_getForgeCappedRatio(1) * 100.0;
            var prctPP: Float = user.br_getForgeCappedRatio(2) * 100.0;
            var prctS: Float = user.br_getForgeCappedRatio(3) * 100.0;
            if (prctS > 0.0) {
                var get7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                get7 = Data.truelle.byId.get("Forge");
                var sub7: h2d.Tile;
                sub7 = Assets.truelleIcons.sub(get7.tile.x * get7.tile.size, get7.tile.y * get7.tile.size, get7.tile.size, get7.tile.size);
                var var545: String;
                var545 = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}\n{::rang3::%@PE} maximum pour le rang {\"::name3::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false), _rang3: prctS, _name3: Lang.getRawItemUpgradeSuffix(3, false) });
                var flow8: h2d.Flow;
                flow8 = new h2d.Flow(null);
                flow8.set_verticalAlign(h2d.FlowAlign.Middle);
                flow8.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap8: h2d.Bitmap;
                bitmap8 = new h2d.Bitmap(sub7, flow8);
                var makeText9: Text;
                makeText9 = Assets.makeText(var545, 16777215, false, flow8);
                var w9: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText9.maxWidthWanted = w9;
                makeText9.onResize();
                var pixelScale9: Float;
                pixelScale9 = this.get_pixelScale();
                bitmap8.posChanged = true;
                bitmap8.scaleX = pixelScale9;
                bitmap8.posChanged = true;
                bitmap8.scaleY = pixelScale9;
                flowDetail.addChild(flow8);
            } else {
                var get8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                get8 = Data.truelle.byId.get("Forge");
                var sub8: h2d.Tile;
                sub8 = Assets.truelleIcons.sub(get8.tile.x * get8.tile.size, get8.tile.y * get8.tile.size, get8.tile.size, get8.tile.size);
                var var605: String;
                var605 = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false) });
                var flow9: h2d.Flow;
                flow9 = new h2d.Flow(null);
                flow9.set_verticalAlign(h2d.FlowAlign.Middle);
                flow9.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap9: h2d.Bitmap;
                bitmap9 = new h2d.Bitmap(sub8, flow9);
                var makeText10: Text;
                makeText10 = Assets.makeText(var605, 16777215, false, flow9);
                var w10: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText10.maxWidthWanted = w10;
                makeText10.onResize();
                var pixelScale10: Float;
                pixelScale10 = this.get_pixelScale();
                bitmap9.posChanged = true;
                bitmap9.scaleX = pixelScale10;
                bitmap9.posChanged = true;
                bitmap9.scaleY = pixelScale10;
                flowDetail.addChild(flow9);
            }
        }
        if (user.br_hasDifficultyBonus()) {
            var get9: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("QuarterUp");
            var sub9: h2d.Tile = Assets.truelleIcons.sub(get9.tile.x * get9.tile.size, get9.tile.y * get9.tile.size, get9.tile.size, get9.tile.size);
            var var662: String = GetText.inlineL113(Lang.t, "Ramassez quatre quarts de parchemin pour gagner un point d'amélioration au choix !", null);
            var flow10: h2d.Flow = new h2d.Flow(null);
            flow10.set_verticalAlign(h2d.FlowAlign.Middle);
            flow10.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap10: h2d.Bitmap = new h2d.Bitmap(sub9, flow10);
            var makeText11: Text = Assets.makeText(var662, 16777215, false, flow10);
            var w11: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText11.maxWidthWanted = w11;
            makeText11.onResize();
            var pixelScale11: Float = this.get_pixelScale();
            bitmap10.posChanged = true;
            bitmap10.scaleX = pixelScale11;
            bitmap10.posChanged = true;
            bitmap10.scaleY = pixelScale11;
            flowDetail.addChild(flow10);
        }
        if (user.br_hasInfection()) {
            var get10: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Infection");
            var sub10: h2d.Tile = Assets.truelleIcons.sub(get10.tile.x * get10.tile.size, get10.tile.y * get10.tile.size, get10.tile.size, get10.tile.size);
            var var719: String = GetText.inlineL113(Lang.t, "Les ennemis sont porteurs du Mal-être et une grande partie de la nourriture est infectée !", null);
            var flow11: h2d.Flow = new h2d.Flow(null);
            flow11.set_verticalAlign(h2d.FlowAlign.Middle);
            flow11.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap11: h2d.Bitmap = new h2d.Bitmap(sub10, flow11);
            var makeText12: Text = Assets.makeText(var719, 16777215, false, flow11);
            var w12: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText12.maxWidthWanted = w12;
            makeText12.onResize();
            var pixelScale12: Float = this.get_pixelScale();
            bitmap11.posChanged = true;
            bitmap11.scaleX = pixelScale12;
            bitmap11.posChanged = true;
            bitmap11.scaleY = pixelScale12;
            flowDetail.addChild(flow11);
        }
        var maxLevelsWithCursedMobs: Int = user.br_getMaxLevelsWithCursedMobs();
        if (maxLevelsWithCursedMobs > 0) {
            var get11: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            var sub11: h2d.Tile = Assets.truelleIcons.sub(get11.tile.x * get11.tile.size, get11.tile.y * get11.tile.size, get11.tile.size, get11.tile.size);
            var var774: String = GetText.inlineL113(Lang.t, "U35_BOSS_CELL_SELECT_CURSED_MOBS - Cursed mobs can spawn in up to {::count::@PE} biomes!", { _count: maxLevelsWithCursedMobs });
            var flow12: h2d.Flow = new h2d.Flow(null);
            flow12.set_verticalAlign(h2d.FlowAlign.Middle);
            flow12.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap12: h2d.Bitmap = new h2d.Bitmap(sub11, flow12);
            var makeText13: Text = Assets.makeText(var774, 16777215, false, flow12);
            var w13: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText13.maxWidthWanted = w13;
            makeText13.onResize();
            var pixelScale13: Float = this.get_pixelScale();
            bitmap12.posChanged = true;
            bitmap12.scaleX = pixelScale13;
            bitmap12.posChanged = true;
            bitmap12.scaleY = pixelScale13;
            flowDetail.addChild(flow12);
        }
        if (user.br_hasAnyActivated() && user.br_numGot() == user.br_numActivated() && user.br_numGot() < 5) {
            var get12: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BossCell");
            var sub12: h2d.Tile = Assets.truelleIcons.sub(get12.tile.x * get12.tile.size, get12.tile.y * get12.tile.size, get12.tile.size, get12.tile.size);
            var var835: String = GetText.inlineL113(Lang.t, "Permet d'obtenir la prochaine Cellule Souche de Boss !", null);
            var flow13: h2d.Flow = new h2d.Flow(null);
            flow13.set_verticalAlign(h2d.FlowAlign.Middle);
            flow13.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap13: h2d.Bitmap = new h2d.Bitmap(sub12, flow13);
            var makeText14: Text = Assets.makeText(var835, 16777215, false, flow13);
            var w14: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText14.maxWidthWanted = w14;
            makeText14.onResize();
            var pixelScale14: Float = this.get_pixelScale();
            bitmap13.posChanged = true;
            bitmap13.scaleX = pixelScale14;
            bitmap13.posChanged = true;
            bitmap13.scaleY = pixelScale14;
            flowDetail.addChild(flow13);
        }
        flowDetail.reflow();
        if (line != null) {
            var innerWidth: Int = flowDetail.get_innerWidth();
            var var867: Int = Std.int(this.get_pixelScale() * 6.0);
            var lineScale: Float = innerWidth - var867;
            line.posChanged = true;
            line.scaleX = lineScale;
        }
        this.fb.reflow();
        var fb3: FlowBox = this.fb;
        var var877: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var880: Int = var877 - this.fb.get_outerWidth();
        var fbLeft: Float = var880 >> 1;
        fb3.posChanged = true;
        fb3.x = fbLeft;
        var fb4: FlowBox = this.fb;
        var var891: Float = this.sbr.get_globalSprY() - this.fb.get_outerHeight();
        var sbrHei: Float = this.sbr.hei;
        var var899: Float = var891 - Std.int(this.get_pixelScale() * sbrHei);
        fb4.posChanged = true;
        fb4.y = var899;
        if (add != null) {
            var fb5: FlowBox = this.fb;
            var x2: Float = fb5.x;
            var var907: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            fb5.posChanged = true;
            fb5.x = x2 - var907 * (cast(add, Bool) ? 1 : -1);
            var sbrTw2: Tweenie = this.sbr.tw;
            
            
            
            

            _tween = sbrTw2.create_(function(): Dynamic { return this.fb.x; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.x = cast(_setV, Float);
    }, null, this.fb.x + (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * (cast(add, Bool) ? 1 : -1), null, 200.0);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var iconLeft2: ControlIcon = this.iconLeft;
        var var27: Float = this.sbr.get_globalSprX() - Std.int(this.get_pixelScale() * 130.0) + Math.cos(Std.int(this.ftime) / 15.0) * Std.int(this.get_pixelScale() * 3.0);
        iconLeft2.posChanged = true;
        iconLeft2.x = var27;
        var iconLeft3: ControlIcon = this.iconLeft;
        var var37: Float = this.sbr.get_globalSprY() - Std.int(this.get_pixelScale() * 85.0);
        iconLeft3.posChanged = true;
        iconLeft3.y = var37;
        var iconRight2: ControlIcon = this.iconRight;
        var var62: Float = this.sbr.get_globalSprX() + Std.int(this.get_pixelScale() * 135.0) - Math.cos(Std.int(this.ftime) / 15.0) * Std.int(this.get_pixelScale() * 3.0);
        iconRight2.posChanged = true;
        iconRight2.x = var62;
        var iconRight3: ControlIcon = this.iconRight;
        iconRight3.posChanged = true;
        iconRight3.y = this.iconLeft.y;
    }
}

class SwitchBossRune extends en.Interactive {
    public static var __eclids: Array<Int> = [11020, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.SwitchBossRune);

    public var controller: tool.Controller.ControllerAccess;
    public var isActivated: Bool;
    public var needToDropStick: Bool;
    public var needToDropValidate: Bool;
    public var hasBossRune: Bool;
    public var previousBossRuneActivated: Int;
    public var isLocked: Bool;
    public var summary: SummaryBossRuneEffect;
    public var ttbr: en.inter.SwitchBossRune.ToolTipBossRune;
    public var cellsContainer: h2d.Object<Dynamic>;
    public var cells: Array<BossCell>;
    public var dataCells: Array<{ var baseScale: Float; var speedY: Float; var varY: Float; }>;
    public var tweensBack: Array<Tween>;
    public var offSetX: Int;
    public var backX: Int;
    public var mask: HSprite;
    public var lightOn: tool.EntityLight;
    public var lightOff: tool.EntityLight;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        this.backX = -100;
        this.offSetX = 5;
        this.isLocked = false;
        this.hasBossRune = false;
        this.needToDropValidate = false;
        this.needToDropStick = true;
        this.isActivated = false;
        super(lvl, cx, cy);
        this.xr = 0.5;
        this.radius = 120.0;
        this.hei = 120.0;
        super.disableAllPhysics();
        this.onScreenPadding = 220;
    }

    public override function init(): Void {
        super.init();
        this.hasBossRune = this._level.game.user.br_hasAny();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.tweensBack = ([] : Array<Tween>);
        this.dataCells = ([] : Array<{ var baseScale: Float; var speedY: Float; var varY: Float; }>);
        super.initSprite(this._level.slib, "alchemyAlcove", 0.5, cast 1, Const.DP_ROOM_WALLS, true, 0.76, this._level.norm);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        this.cellsContainer = new h2d.Object<Dynamic>(null);
        this._level.scroller.addChildAt(this.cellsContainer, Const.DP_ROOM_BACK);
        this.cells = ([] : Array<BossCell>);
        var length2: Int = (cast Data.difficulty.all : hl.types.ArrayObj<Dynamic>).length;
        for (n in 0...length2) {
            var cell: BossCell = new BossCell(this._level);
            var cellRoot: h2d.Layers = cell.root;
            var var76: Float = 0.64 + Math.random() * 0.05999999999999994;
            cellRoot.posChanged = true;
            cellRoot.scaleX = var76;
            cellRoot.posChanged = true;
            cellRoot.scaleY = var76;
            cell.inTube = true;
            this.cells.push(cell);
            this.cellsContainer.addChild(cell.root);
        }
        var var83: Null<Int> = 0;
        var var85: Null<Float> = 0.5;
        var var87: Null<Float> = 0.5;
        var rtSpriteSmooth37: Null<Bool> = null;
        var rtSpriteParent37: h2d.Object<Dynamic> = null;
        if (var87 == null) {
            var87 = 0.0;
        }
        if (var85 == null) {
            var85 = 0.0;
        }
        if (var83 == null) {
            var83 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "alchemyAlcoveMask", var83);
        if (rtSpriteParent37 != null) {
            rtSpriteParent37.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var85, Float);
        pivot2.centerFactorY = cast(var87, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtSpriteSmooth37 != null) {
            hSprite.smooth = rtSpriteSmooth37;
        }
        this.mask = hSprite;
        super.setNormal(this.mask, this._level.norm, 0.76, "MainBackWalls");
        this._level.scroller.addChildAt(this.mask, Const.DP_ROOM_BACK_FX);
        var var41: User = (this._level == null ? null : this._level.game.user);
        var max: Int = var41.br_numActivated();
        var i: Int = 0;
        for (c in this.cells) {
            if (i < max) {
                var cRoot: h2d.Layers;
                cRoot = c.root;
                cRoot.posChanged = true;
                cRoot.x = -(i * (c.wid + this.offSetX)) - (c.wid >> 1) + (max * (c.wid : Int) + (max > 0 ? max - 1 : 0) * this.offSetX) * 0.5;
            } else {
                var cRoot2: h2d.Layers;
                cRoot2 = c.root;
                cRoot2.posChanged = true;
                cRoot2.x = this.backX;
                c.root.set_visible(false);
            }
            this.dataCells.push({ varY: cast 1, speedY: cast 10, baseScale: this.cells[i].root.scaleX });
            i++;
        }
        this._level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bosscells_pipeloop.wav", hxd.res.Sound); }) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5);
        this.lightOn = super.createConfLight("BossRuneAltarOn");
        this.lightOff = super.createConfLight("BossRuneAltarOff");
        this.updateLight();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return this.hasBossRune;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        this.summary = new SummaryBossRuneEffect(this._level.game.hud, null, null);
        this._level.game.hud.root.addChild(this.summary);
        if (this.isLocked) {
            return;
        }
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.isLocked) {
            return;
        }
        this.previousBossRuneActivated = this._level.game.user.br_numActivated();
        this.isActivated = true;
        this.needToDropStick = true;
        this.needToDropValidate = false;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.25, null, 200.0).update(viewport2.updateSizes);
        this._level.viewport.showFocus((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 100.0);
        HUD.ME.hide(null);
        this._level.game.hero.spr.get_anim().play("remain", null, null).loop(null);
        this.controller = Boot.ME.controller.createAccess("switchBossRune", true);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(891289600, 0.2 * this.cd.baseFps, false);
        this.delayer.addS(null, function(): Void { this.ttbr = new en.inter.SwitchBossRune.ToolTipBossRune(this); }, 0.2);
    }

    public function close(): Void {
        this.isActivated = false;
        var viewport2: Viewport = this._level.viewport;
        viewport2.tw.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this._level.viewport.closeFocus();
        this._level.viewport.track(pr.Game.ME.hero, null);
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        HUD.ME.show(null);
        HUD.ME.setBossCells();
        if (this.controller != null) {
            this.controller.dispose();
        }
        if (this.previousBossRuneActivated != (this._level == null ? null : this._level.game.user).br_numActivated()) {
            var userStory: tool.StoryManager = this._level.game.user.story;
            var var32: Null<Int> = (userStory.counters.exists("1BCPopUp") ? userStory.counters.get("1BCPopUp") : 0);
            if (var32 == 1) {
                if ((this._level == null ? null : this._level.game.user).br_numActivated() >= 1) {
                    this._level.game.user.story.counters.set("1BCPopUp", 0);
                }
            }
            var lt: cine.LevelTransition;
            if (this._level.game.user.activeMods != null && this._level.game.user.activeMods.length > 0) {
                lt = cine.LevelTransition.reloadAfterBossRuneModif(this._level.map.id, this._level.game.hero.cx - (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x, this._level.game.hero.cy - (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y);
            } else {
                lt = cine.LevelTransition.reloadAfterBossRuneModif("PrisonStart", this._level.game.hero.cx - (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x, this._level.game.hero.cy - (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y);
            }
        }
        if (this.ttbr != null) {
            this.ttbr.destroyed = true;
        }
        this.ttbr = null;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        if (this.summary != null) {
            var summary2: SummaryBossRuneEffect = this.summary;
            summary2.removeChildren();
            if (summary2 != null && summary2.parent != null) {
                summary2.parent.removeChild(summary2);
            }
        }
    }

    public function updateCells(add: Bool): Void {
        var var5: User = (this._level == null ? null : this._level.game.user);
        var max: Int = var5.br_numActivated();
        var i: Int = 0;
        for (c in this.cells) {
            if (i < max) {
                var duration: Int;
                duration = 1;
                c.root.set_visible(true);
                var cTw: Tweenie;
                cTw = c.tw;
                var t = cTw.create_(function(): Dynamic { return c.root.x; }, function(_setV: Dynamic) {
        var cRoot: h2d.Layers = c.root;
        cRoot.posChanged = true;
        cRoot.x = cast(_setV, Float);
    }, null, -(i * (c.wid + this.offSetX)) - (c.wid >> 1) + (max * (c.wid : Int) + (max > 0 ? max - 1 : 0) * this.offSetX) * 0.5, TType.TBurnIn, (duration * 1000 : Float));
                if (add && i == max - 1) {
                    t.onUpdate = function(): Void { this._level.fx.spoutCellBoss(this.cellsContainer.x + c.root.x, this.cellsContainer.y + c.root.y, c.wid >> 1, -1); };
                    var data: { var baseScale: Float; var speedY: Float; var varY: Float; };
                    data = this.dataCells[i];
                    var cTw2: Tweenie;
                    cTw2 = c.tw;







                    var _tween = cTw2.create_(function(): Dynamic { return data.speedY; }, function(_setV: Dynamic): Void { data.speedY = cast(_setV, Float); }, cast 6, 10.0, TType.TBurnIn, (duration * 1000 : Float));
                    var cTw3: Tweenie;
                    cTw3 = c.tw;







                    var _tween = cTw3.create_(function(): Dynamic { return data.varY; }, function(_setV: Dynamic): Void { data.varY = cast(_setV, Float); }, cast 5, 1.0, null, (duration * 1000 : Float));
                }
                this.tweensBack[i] = t;
            } else {
                if (this.tweensBack[i] != null) {
                    if (!this.tweensBack[i].done) {
                        if (this.tweensBack[i].to == this.backX) {
                            continue;
                        }
                    }
                }
                var cTw4: Tweenie;
                cTw4 = c.tw;







                var t = cTw4.create_(function(): Dynamic { return c.root.x; }, function(_setV: Dynamic) {
        var cRoot: h2d.Layers = c.root;
        cRoot.posChanged = true;
        cRoot.x = cast(_setV, Float);
    }, null, this.backX, TType.TBurnOut, 200.0);
                if (!add && i == max) {
                    t.onUpdate = function(): Void { this._level.fx.spoutCellBoss(this.cellsContainer.x + c.root.x, this.cellsContainer.y + c.root.y, c.wid >> 1, 1); };
                }
                t.onEnd = function(): Void { c.root.set_visible(false); };
                this.tweensBack[i] = t;
            }
            i++;
        }
        this.updateLight();
    }

    public function updateLight(): Void {
        var tw2: Tweenie = this.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.lightOn.globalAlpha; }, function(_setV: Dynamic): Void { this.lightOn.globalAlpha = cast(_setV, Float); }, null, ((this._level == null ? null : this._level.game.user).br_numActivated() > 0 ? 1.0 : 0.0), 300.0);
        var tw3: Tweenie = this.tw;
        Tweenie.inlineL357(tw3, function(): Dynamic { return this.lightOff.globalAlpha; }, function(_setV: Dynamic): Void { this.lightOff.globalAlpha = cast(_setV, Float); }, null, ((this._level == null ? null : this._level.game.user).br_numActivated() > 0 ? 0.0 : 1.0), 300.0);
    }

    public function lock(): Void {
        if (this.isLocked) {
            return;
        }
        this.isLocked = true;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.summary != null) {
            this.summary.update();
        }
        if (this.isActivated && !this.cd.fastCheck.exists(891289600)) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var83: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = controller2.getMovementSticks(null);
            var rpButton = 11;
            var rpButton2 = 13;
            var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
            var var91: Float;
            if (controller2.isInputLocked()) {
                var91 = 0.0;
            } else if (controller2.parent.isHeld(rpButton)) {
                var91 = -1.0 * var83;
            } else if (controller2.parent.isHeld(rpButton2)) {
                var91 = 1.0 * var83;
            } else if (controller2.parent.gc == null) {
                var91 = 0.0;
            } else {
                var rpSum: Float = 0.0;
                for (rpStick in movementSticks) {
                    rpSum += controller2.parent.gc.stickValue(rpStick, leftDeadZone2);
                }
                var91 = rpSum * var83;
            }
            var var352: Bool;
            if (!(var91 >= 0.9)) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var352 = controller3.isDownDir(13);
            } else {
                var352 = true;
            }
            var var435: Bool;
            if (!var352) {
                var controller5: tool.Controller.ControllerAccess = this.controller;
                var435 = controller5.isDown(23);
            } else {
                var435 = true;
            }
            if (var435 && !this.needToDropStick && (this._level == null ? null : this._level.game.user).br_numActivated() < (this._level == null ? null : this._level.game.user).br_numGot()) {
                var audioRecv2 = Audio.ME;
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv2.playUIEvent((cast loader2.loadCache("sfx/inter/bosscells_select.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var var451: User = (this._level == null ? null : this._level.game.user);
                var451.br_enableOne();
                if (this.ttbr != null) {
                    this.ttbr.updateDetails(true);
                }
                this.updateCells(true);
                this.needToDropStick = true;
            } else {
                var var459 = this.controller;
                var var464 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var var466 = var459.getMovementSticks(null);
                var back = 11;
                var forward = 13;
                var var469:Null<Float> = var459.leftDeadZone;
                var var482: Float;
                if (var459.isInputLocked()) {
                    var482 = 0.0;
                } else if (var459.parent.isHeld(back)) {
                    var482 = -1.0 * var464;
                } else if (var459.parent.isHeld(forward)) {
                    var482 = 1.0 * var464;
                } else if (var459.parent.gc == null) {
                    var482 = 0.0;
                } else {
                    var rpSum2: Float = 0.0;
                    for (rpStick2 in var466) {
                        rpSum2 += var459.parent.gc.stickValue(rpStick2, var469);
                    }
                    var482 = rpSum2 * var464;
                }
                var var763:Bool;
                if (!(var482 <= -0.9)) {
                    var var50 = this.controller;
                    var763 = var50.isDownDir(11);
                } else {
                    var763 = true;
                }
                var var846:Bool;
                if (!var763) {
                    var var766 = this.controller;
                    var846 = var766.isDown(22);
                } else {
                    var846 = true;
                }
                if (var846 && !this.needToDropStick) {
                    var var853: User;
                    if (this._level == null) {
                        var853 = null;
                    } else {
                        var853 = this._level.game.user;
                    }
                    var var856 = var853.br_numActivated();
                    if (var856 > 0) {
                        var audioRecv = Audio.ME;
                        var loader: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv.playUIEvent((cast loader.loadCache("sfx/inter/bosscells_select.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                        var var868: User;
                        if (this._level == null) {
                            var868 = null;
                        } else {
                            var868 = this._level.game.user;
                        }
                        var868.br_disableOne();
                        if (this.ttbr != null) {
                            this.ttbr.updateDetails(false);
                        }
                        this.updateCells(false);
                        this.needToDropStick = true;
                    }
                }
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var882: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = controller6.getMovementSticks(null);
            var rpButton3 = 11;
            var rpButton4 = 13;
            var leftDeadZone3: Null<Float> = controller6.leftDeadZone;
            var var900: Float;
            if (controller6.isInputLocked()) {
                var900 = 0.0;
            } else if (controller6.parent.isHeld(rpButton3)) {
                var900 = -1.0 * var882;
            } else if (controller6.parent.isHeld(rpButton4)) {
                var900 = 1.0 * var882;
            } else if (controller6.parent.gc == null) {
                var900 = 0.0;
            } else {
                var rpSum3: Float = 0.0;
                for (rpStick3 in movementSticks2) {
                    rpSum3 += controller6.parent.gc.stickValue(rpStick3, leftDeadZone3);
                }
                var900 = rpSum3 * var882;
            }
            var var1296: Bool;
            if (var900 <= 0.9) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var var1094: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int> = controller7.getMovementSticks(null);
                var rpButton5 = 11;
                var rpButton6 = 13;
                var leftDeadZone4: Null<Float> = controller7.leftDeadZone;
                var var1112: Float;
                if (controller7.isInputLocked()) {
                    var1112 = 0.0;
                } else if (controller7.parent.isHeld(rpButton5)) {
                    var1112 = -1.0 * var1094;
                } else if (controller7.parent.isHeld(rpButton6)) {
                    var1112 = 1.0 * var1094;
                } else if (controller7.parent.gc == null) {
                    var1112 = 0.0;
                } else {
                    var rpSum4: Float = 0.0;
                    for (rpStick4 in movementSticks3) {
                        rpSum4 += controller7.parent.gc.stickValue(rpStick4, leftDeadZone4);
                    }
                    var1112 = rpSum4 * var1094;
                }
                var1296 = var1112 >= -0.9;
            } else {
                var1296 = false;
            }
            var var1400: Bool;
            if (var1296) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var var1397: Bool = controller8.isDownDir(11);
                var1400 = !var1397;
            } else {
                var1400 = false;
            }
            var var1505: Bool;
            if (var1400) {
                var controller9: tool.Controller.ControllerAccess = this.controller;
                var var1502: Bool = controller9.isDownDir(13);
                var1505 = !var1502;
            } else {
                var1505 = false;
            }
            var var1591: Bool;
            if (var1505) {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                var var1586: Bool = controller10.isDown(23);
                var1591 = !var1586;
            } else {
                var1591 = false;
            }
            var var1677: Bool;
            if (var1591) {
                var controller11: tool.Controller.ControllerAccess = this.controller;
                var var1672: Bool = controller11.isDown(22);
                var1677 = !var1672;
            } else {
                var1677 = false;
            }
            if (var1677) {
                this.needToDropStick = false;
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var var1759: Bool = controller12.isDown(14);
            if (var1759) {
                this.close();
            } else {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var var1841: Bool = controller4.isDown(16);
                if (var1841) {
                    if (this._level.game.user.br_numActivated() != this.previousBossRuneActivated) {
                        this._level.game.user.br_setActivated(this.previousBossRuneActivated);
                        this.updateCells(false);
                    }
                    this.close();
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var59: Bool;
        if (this.summary != null && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var59 = !(gameHero.focused != null && this == gameHero.focused);
        } else {
            var59 = false;
        }
        if (var59) {
            var summary2: SummaryBossRuneEffect = this.summary;
            var parentProcessTw: Tweenie = summary2.parentProcess.tw;
            
            
            
            

            parentProcessTw.create_(function(): Dynamic { return summary2.alpha; }, function(var1: Dynamic): Void { summary2.alpha = cast(var1, Float); }, null, 0.0, null, 200.0).onEnd = summary2.destroy;
            this.summary = null;
        }
        if (this.summary != null) {
            var summary3: SummaryBossRuneEffect = this.summary;
            var globalSprX: Float = super.get_globalSprX();
            summary3.posChanged = true;
            summary3.x = globalSprX - (this.summary.wid >> 1);
            var summary4: SummaryBossRuneEffect = this.summary;
            var var72: Float = super.get_globalSprY() - this.summary.hei;
            summary4.posChanged = true;
            summary4.y = var72 - 120.0 * Main.ME.pixelScale;
        }
        var mask2: HSprite = this.mask;
        mask2.posChanged = true;
        var var79: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        mask2.x = var79;
        mask2.posChanged = true;
        var var88: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        mask2.y = var88 - 65.0;
        var cellsContainer2: h2d.Object<Dynamic> = this.cellsContainer;
        cellsContainer2.posChanged = true;
        var var99: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        cellsContainer2.x = var99;
        cellsContainer2.posChanged = true;
        var var108: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        cellsContainer2.y = var108 - 66.0;
        var i: Int = 0;
        for (c in this.cells) {
            var cRoot: h2d.Layers;
            cRoot = c.root;
            var varY2: Float;
            varY2 = this.dataCells[i].varY;
            var var135: Float;
            var135 = Math.cos((c.ftime % 376.8 + i * 20) / this.dataCells[i].speedY);
            cRoot.posChanged = true;
            cRoot.y = varY2 * var135;
            var cRoot2: h2d.Layers;
            cRoot2 = c.root;
            var baseScale2: Float;
            baseScale2 = this.dataCells[i].baseScale;
            var var159: Float;
            var159 = Math.sin((c.ftime % 376.8 + i * 20) / this.dataCells[i].speedY);
            var var162: Float;
            var162 = baseScale2 + var159 * 0.05;
            cRoot2.posChanged = true;
            cRoot2.scaleX = var162;
            cRoot2.posChanged = true;
            cRoot2.scaleY = var162;
            i++;
        }
        if (!this.cd._hasSetF(541065216, 0.03 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var var196: Float = this.cx + this.xr;
            var var204: Float = this.cy + this.yr;
            var var49: User = (this._level == null ? null : this._level.game.user);
            var var214: Float = var49.br_numActivated() / 3.0;
            fx2.runeTube(var196 * 24.0 - 72.0, var204 * 24.0 - 76.80000000000001, 146.39999999999998, 24.0, (var214 < 0.0 ? 0.0 : (var214 > 1.0 ? 1.0 : var214)));
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        var isVisible: Bool = !this.isOutOfGame && this.visible;
        this.cellsContainer.set_visible(isVisible);
        this.mask.set_visible(isVisible);
        for (cell in this.cells) {
            cell.setVisibility(isVisible);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.SwitchBossRune.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.SwitchBossRune.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isLocked ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isLocked");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.SwitchBossRune.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isActivated = false;
        this.needToDropStick = true;
        this.needToDropValidate = false;
        this.hasBossRune = false;
        this.isLocked = false;
        this.offSetX = 5;
        this.backX = -100;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isLocked = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
