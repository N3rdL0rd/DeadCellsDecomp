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
        var10[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var10[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var10));
        this.onResize();
        var tw2: Tweenie = this.tw;
        var var25: (Void -> Dynamic) = () -> this.root.alpha;
        var var26: (Void -> Float);
        if (var25 == null) {
            var26 = null;
        } else {
            var26 = () -> cast(var25(), Float);
        }
        var var27: ((Dynamic) -> Void) = (_setV) -> this.root.alpha = cast(_setV, Float);
        var var28: ((Float) -> Void);
        var28 = var27;
        var _tween: Tween = tw2.create_(var26, var28, cast 0, 1.0, null, 150.0);
        var tw3: Tweenie = this.tw;
        var fbY: Float = this.fb.y;
        var var71: Float = this.get_pixelScale() * 20.0;
        var var72: (Void -> Dynamic) = () -> this.fb.y;
        var var73: (Void -> Float);
        if (var72 == null) {
            var73 = null;
        } else {
            var73 = () -> cast(var72(), Float);
        }
        var var74: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var75: ((Float) -> Void);
        var75 = var74;
        _tween = Tweenie.inlineL357(tw3, var73, var75, fbY + Std.int(var71), this.fb.y, 150.0);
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
                var var10: (Void -> Dynamic);
                var10 = () -> this.oldFb.x;
                var var11: (Void -> Float);
                if (var10 == null) {
                    var11 = null;
                } else {
                    var11 = () -> cast(var10(), Float);
                }
                var var12: ((Dynamic) -> Void);
                var12 = function(_setV: Dynamic) {
        var arg0OldFb: FlowBox = this.oldFb;
        arg0OldFb.posChanged = true;
        arg0OldFb.x = cast(_setV, Float);
    };
                var var13: ((Float) -> Void);
                var13 = var12;
                var var15: Float;
                var15 = this.oldFb.x;
                var var16: Int;
                var16 = Process.CUSTOM_STAGE_WIDTH;
                if (var16 > 0) {
                    var16 = Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var16 = hxd.Window.getInstance().get_width();
                }
                var16 *= (cast(add, Bool) ? 1 : -1);
                var15 += var16;
                _tween = Tweenie.inlineL357(sbrTw, var11, var13, null, var15, 200.0);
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
        var fb2: FlowBox = this.fb;
        if (var132 == null) {
            var132 = 0.0;
        }
        if (var130 == null) {
            var130 = 0.0;
        }
        if (var42 == null) {
            var42 = 0;
        }
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", var42, null);
        if (fb2 != null) {
            fb2.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = cast(var130, Float);
        linePivot.centerFactorY = cast(var132, Float);
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (null != null) {
            line.smooth = null;
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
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
            makeText2.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText4.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText5.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText6.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText3.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText8.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText7.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText9.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
                makeText10.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
            makeText11.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
            makeText12.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
            makeText13.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
            makeText14.maxWidthWanted = Std.int(this.get_pixelScale() * 150.0);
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
            line.posChanged = true;
            line.scaleX = innerWidth - var867;
        }
        this.fb.reflow();
        var fb3: FlowBox = this.fb;
        var var877: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var877 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var877 = hxd.Window.getInstance().get_width();
        }
        var var880: Int = var877 - this.fb.get_outerWidth();
        fb3.posChanged = true;
        fb3.x = var880 >> 1;
        var fb4: FlowBox = this.fb;
        var var891: Float = this.sbr.get_globalSprY() - this.fb.get_outerHeight();
        var sbrHei: Float = this.sbr.hei;
        var var899: Float = var891 - Std.int(this.get_pixelScale() * sbrHei);
        fb4.posChanged = true;
        fb4.y = var899;
        if (add != null) {
            var fb5: FlowBox = this.fb;
            var x2: Float = fb5.x;
            var var907: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var907 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var907 = hxd.Window.getInstance().get_width();
            }
            fb5.posChanged = true;
            fb5.x = x2 - var907 * (cast(add, Bool) ? 1 : -1);
            var sbrTw2: Tweenie = this.sbr.tw;
            var var917: (Void -> Dynamic) = () -> this.fb.x;
            var var918: (Void -> Float);
            if (var917 == null) {
                var918 = null;
            } else {
                var918 = () -> cast(var917(), Float);
            }
            var var919: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.x = cast(_setV, Float);
    };
            var var920: ((Float) -> Void);
            var920 = var919;
            var fbX: Float = this.fb.x;
            var var927: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var927 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var927 = hxd.Window.getInstance().get_width();
            }
            _tween = Tweenie.inlineL357(sbrTw2, var918, var920, null, fbX + var927 * (cast(add, Bool) ? 1 : -1), 200.0);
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
        var i: Int = 0;
        var length2: Int = (cast (Data.difficulty.all)).length;
        while (i < length2) {
            i++;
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
        if (var87 == null) {
            var87 = 0.0;
        }
        if (var85 == null) {
            var85 = 0.0;
        }
        if (var83 == null) {
            var83 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "alchemyAlcoveMask", var83, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var85, Float);
        pivot2.centerFactorY = cast(var87, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.mask = hSprite;
        super.setNormal(this.mask, this._level.norm, 0.76, "MainBackWalls");
        this._level.scroller.addChildAt(this.mask, Const.DP_ROOM_BACK_FX);
        var var41: User;
        if (this._level == null) {
            var41 = null;
        } else {
            var41 = this._level.game.user;
        }
        var max: Int = var41.br_numActivated();
        i = 0;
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
            this.dataCells.push(cast { varY: cast 1, speedY: cast 10, baseScale: this.cells[i].root.scaleX });
            i++;
        }
        this._level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/inter/bosscells_pipeloop.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5);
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
        var var14: (Void -> Dynamic) = () -> viewport2.zoom;
        var var15: (Void -> Float);
        if (var14 == null) {
            var15 = null;
        } else {
            var15 = () -> cast(var14(), Float);
        }
        var var16: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var var17: ((Float) -> Void);
        var17 = var16;
        tw2.create_(var15, var17, null, 1.25, null, 200.0).update(viewport2.updateSizes);
        this._level.viewport.showFocus((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 100.0);
        HUD.ME.hide(null);
        this._level.game.hero.spr.get_anim().play("remain", null, null).loop(null);
        this.controller = Boot.ME.controller.createAccess("switchBossRune", true);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(891289600, 0.2 * this.cd.baseFps, false);
        this.delayer.addS(null, () -> this.ttbr = new en.inter.SwitchBossRune.ToolTipBossRune(this), 0.2);
    }

    public function close(): Void {
        this.isActivated = false;
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        var var8: (Void -> Float);
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var var10: ((Float) -> Void);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this._level.viewport.closeFocus();
        this._level.viewport.track(pr.Game.ME.hero, null);
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        HUD.ME.show(null);
        HUD.ME.setBossCells();
        if (this.controller != null) {
            this.controller.dispose();
        }
        var previousBossRuneActivated2: Int = this.previousBossRuneActivated;
        var var30: User;
        if (this._level == null) {
            var30 = null;
        } else {
            var30 = this._level.game.user;
        }
        var br_numActivated2: Int = var30.br_numActivated();
        if (previousBossRuneActivated2 != br_numActivated2) {
            var userStory: tool.StoryManager = this._level.game.user.story;
            var var32: Null<Int>;
            if (userStory.counters.exists("1BCPopUp")) {
                var32 = userStory.counters.get("1BCPopUp");
            } else {
                var32 = 0;
            }
            if (var32 == 1) {
                var var69: User;
                if (this._level == null) {
                    var69 = null;
                } else {
                    var69 = this._level.game.user;
                }
                if (var69.br_numActivated() >= 1) {
                    this._level.game.user.story.counters.set("1BCPopUp", 0);
                }
            }
            var lt: cine.LevelTransition;
            if (this._level.game.user.activeMods != null && this._level.game.user.activeMods.length > 0) {
                var mapId: String;
                mapId = this._level.map.id;
                var heroCx: Int;
                heroCx = this._level.game.hero.cx;
                var var41: Room;
                if (this._level == null) {
                    var41 = null;
                } else {
                    var var98: LevelMap;
                    if (this._level == null) {
                        var98 = null;
                    } else {
                        var98 = this._level.map;
                    }
                    var41 = var98.getRoomAt(this.cx, this.cy);
                }
                var var102: Int;
                var102 = heroCx - var41.x;
                var heroCy: Int;
                heroCy = this._level.game.hero.cy;
                var var108: Room;
                if (this._level == null) {
                    var108 = null;
                } else {
                    var var110: LevelMap;
                    if (this._level == null) {
                        var110 = null;
                    } else {
                        var110 = this._level.map;
                    }
                    var108 = var110.getRoomAt(this.cx, this.cy);
                }
                lt = cine.LevelTransition.reloadAfterBossRuneModif(mapId, var102, heroCy - var108.y);
            } else {
                var heroCx2: Int;
                heroCx2 = this._level.game.hero.cx;
                var var121: Room;
                if (this._level == null) {
                    var121 = null;
                } else {
                    var var123: LevelMap;
                    if (this._level == null) {
                        var123 = null;
                    } else {
                        var123 = this._level.map;
                    }
                    var121 = var123.getRoomAt(this.cx, this.cy);
                }
                var var128: Int;
                var128 = heroCx2 - var121.x;
                var heroCy2: Int;
                heroCy2 = this._level.game.hero.cy;
                var var134: Room;
                if (this._level == null) {
                    var134 = null;
                } else {
                    var var136: LevelMap;
                    if (this._level == null) {
                        var136 = null;
                    } else {
                        var136 = this._level.map;
                    }
                    var134 = var136.getRoomAt(this.cx, this.cy);
                }
                lt = cine.LevelTransition.reloadAfterBossRuneModif("PrisonStart", var128, heroCy2 - var134.y);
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
        var var5: User;
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.game.user;
        }
        var max: Int = var5.br_numActivated();
        var i: Int = 0;
        for (c in this.cells) {
            var _tween: Tween;
            var t: Tween;
            if (i < max) {
                var duration: Int;
                duration = 1;
                c.root.set_visible(true);
                var cTw: Tweenie;
                cTw = c.tw;
                var var21: (Void -> Dynamic);
                var21 = () -> c.root.x;
                var var22: (Void -> Float);
                if (var21 == null) {
                    var22 = null;
                } else {
                    var22 = () -> cast(var21(), Float);
                }
                var var23: ((Dynamic) -> Void);
                var23 = function(_setV: Dynamic) {
        var cRoot: h2d.Layers = c.root;
        cRoot.posChanged = true;
        cRoot.x = cast(_setV, Float);
    };
                var var24: ((Float) -> Void);
                var24 = var23;
                _tween = cTw.create_(var22, var24, null, -(i * (c.wid + this.offSetX)) - (c.wid >> 1) + (max * (c.wid : Int) + (max > 0 ? max - 1 : 0) * this.offSetX) * 0.5, TType.TBurnIn, (duration * 1000 : Float));
                t = _tween;
                if (add && i == max - 1) {
                    _tween.onUpdate = () -> this._level.fx.spoutCellBoss(this.cellsContainer.x + c.root.x, this.cellsContainer.y + c.root.y, c.wid >> 1, -1);
                    var data: { var baseScale: Float; var speedY: Float; var varY: Float; };
                    data = this.dataCells[i];
                    var cTw2: Tweenie;
                    cTw2 = c.tw;
                    var var68: (Void -> Dynamic);
                    var68 = () -> data.speedY;
                    var var69: (Void -> Float);
                    if (var68 == null) {
                        var69 = null;
                    } else {
                        var69 = () -> cast(var68(), Float);
                    }
                    var var70: ((Dynamic) -> Void);
                    var70 = (_setV) -> data.speedY = cast(_setV, Float);
                    var var71: ((Float) -> Void);
                    var71 = var70;
                    _tween = cTw2.create_(var69, var71, cast 6, 10.0, TType.TBurnIn, (duration * 1000 : Float));
                    var cTw3: Tweenie;
                    cTw3 = c.tw;
                    var var83: (Void -> Dynamic);
                    var83 = () -> data.varY;
                    var var84: (Void -> Float);
                    if (var83 == null) {
                        var84 = null;
                    } else {
                        var84 = () -> cast(var83(), Float);
                    }
                    var var85: ((Dynamic) -> Void);
                    var85 = (_setV) -> data.varY = cast(_setV, Float);
                    var var86: ((Float) -> Void);
                    var86 = var85;
                    _tween = Tweenie.inlineL357(cTw3, var84, var86, cast 5, 1.0, (duration * 1000 : Float));
                }
                this.tweensBack[i] = _tween;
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
                var var118: (Void -> Dynamic);
                var118 = () -> c.root.x;
                var var119: (Void -> Float);
                if (var118 == null) {
                    var119 = null;
                } else {
                    var119 = () -> cast(var118(), Float);
                }
                var var120: ((Dynamic) -> Void);
                var120 = function(_setV: Dynamic) {
        var cRoot: h2d.Layers = c.root;
        cRoot.posChanged = true;
        cRoot.x = cast(_setV, Float);
    };
                var var121: ((Float) -> Void);
                var121 = var120;
                _tween = cTw4.create_(var119, var121, null, this.backX, TType.TBurnOut, 200.0);
                t = _tween;
                if (!add && i == max) {
                    _tween.onUpdate = () -> this._level.fx.spoutCellBoss(this.cellsContainer.x + c.root.x, this.cellsContainer.y + c.root.y, c.wid >> 1, 1);
                }
                _tween.onEnd = () -> c.root.set_visible(false);
                this.tweensBack[i] = _tween;
            }
            i++;
        }
        this.updateLight();
    }

    public function updateLight(): Void {
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.lightOn.globalAlpha;
        var var5: (Void -> Float);
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.lightOn.globalAlpha = cast(_setV, Float);
        var var7: ((Float) -> Void);
        var7 = var6;
        var var11: User;
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.game.user;
        }
        var var9: Float = (var11.br_numActivated() > 0 ? 1.0 : 0.0);
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, var9, 300.0);
        var tw3: Tweenie = this.tw;
        var var22: (Void -> Dynamic) = () -> this.lightOff.globalAlpha;
        var var23: (Void -> Float);
        if (var22 == null) {
            var23 = null;
        } else {
            var23 = () -> cast(var22(), Float);
        }
        var var24: ((Dynamic) -> Void) = (_setV) -> this.lightOff.globalAlpha = cast(_setV, Float);
        var var25: ((Float) -> Void);
        var25 = var24;
        var var28: User;
        if (this._level == null) {
            var28 = null;
        } else {
            var28 = this._level.game.user;
        }
        var var33: Float = (var28.br_numActivated() > 0 ? 0.0 : 1.0);
        _tween = Tweenie.inlineL357(tw3, var23, var25, null, var33, 300.0);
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
            var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
            var var91: Float;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller2.parent;
                var var25: Int;
                var25 = parent3.get_bindings().primary[11];
                var var99: Bool;
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var25 >= 0) {
                    var99 = hxd.Key.isDown(var25);
                } else {
                    var99 = false;
                }
                var var30: Bool;
                if (!var99) {
                    var var103: Int;
                    var103 = parent3.get_bindings().secondary[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var103 >= 0) {
                        var30 = hxd.Key.isDown(var103);
                    } else {
                        var30 = false;
                    }
                } else {
                    var30 = true;
                }
                var var32: Bool;
                if (!var30) {
                    var var115: Int;
                    var115 = parent3.get_bindings().third[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var115 >= 0) {
                        var32 = hxd.Key.isDown(var115);
                    } else {
                        var32 = false;
                    }
                } else {
                    var32 = true;
                }
                if (!(!var32 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                    var91 = -1.0 * var83;
                } else {
                    var parent2: tool.Controller;
                    parent2 = controller2.parent;
                    var var154: Int;
                    var154 = parent2.get_bindings().primary[13];
                    var var164: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var154 >= 0) {
                        var164 = hxd.Key.isDown(var154);
                    } else {
                        var164 = false;
                    }
                    var var35: Bool;
                    if (!var164) {
                        var var168: Int;
                        var168 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var168 >= 0) {
                            var35 = hxd.Key.isDown(var168);
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = true;
                    }
                    var var37: Bool;
                    if (!var35) {
                        var var180: Int;
                        var180 = parent2.get_bindings().third[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var180 >= 0) {
                            var37 = hxd.Key.isDown(var180);
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = true;
                    }
                    if (!(!var37 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                        var91 = 1.0 * var83;
                    } else {
                        if (controller2.parent.gc == null) {
                            var91 = 0.0;
                        } else {
                            var var218: Float;
                            var218 = 0.0;
                            for (var222 in movementSticks) {
                                var parent4: tool.Controller;
                                parent4 = controller2.parent;
                                var parentGc: GamePad;
                                parentGc = controller2.parent.gc;
                                var var228: Float;
                                if (leftDeadZone2 == null) {
                                    var228 = -1.0;
                                } else {
                                    var var229: Float;
                                    var229 = cast(leftDeadZone2, Float);
                                    var228 = (var229 < 0.0 ? 0.0 : (var229 > 1.0 ? 1.0 : var229));
                                }
                                var var247: Float;
                                if (parentGc.device != null) {
                                    var var232: Int;
                                    var232 = GamePad.MAPPING[var222];
                                    var var241: Float;
                                    if (var232 > -1 && var232 < parentGc.device.values.length) {
                                        var device2: hxd.Pad;
                                        device2 = parentGc.device;
                                        var241 = parentGc.device.values[var232];
                                    } else {
                                        var241 = 0.0;
                                    }
                                    var var246: Float;
                                    if (var228 < 0.0) {
                                        var246 = parentGc.deadZone;
                                    } else {
                                        var246 = var228;
                                    }
                                    var247 = (-var246 < var241 && var241 < var246 ? 0.0 : var241);
                                } else {
                                    var247 = 0.0;
                                }
                                var218 += var247;
                            }
                            var91 = var218 * var83;
                        }
                    }
                }
            } else {
                var91 = 0.0;
            }
            var var352: Bool;
            if (!(var91 >= 0.9)) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller3.parent;
                    var var332: Bool;
                    if (!parent5.padIsDown(parent5.get_bindings().padA[13]) && !parent5.padIsDown(parent5.get_bindings().padB[13]) && !parent5.padIsDown(parent5.get_bindings().padC[13])) {
                        var var293: Int;
                        var293 = parent5.get_bindings().primary[13];
                        var var303: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var293 >= 0) {
                            var303 = hxd.Key.isDown(var293);
                        } else {
                            var303 = false;
                        }
                        var var317: Bool;
                        if (!var303) {
                            var var307: Int;
                            var307 = parent5.get_bindings().secondary[13];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var307 >= 0) {
                                var317 = hxd.Key.isDown(var307);
                            } else {
                                var317 = false;
                            }
                        } else {
                            var317 = true;
                        }
                        if (!var317) {
                            var var321: Int;
                            var321 = parent5.get_bindings().third[13];
                            var var331: Bool;
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var321 >= 0) {
                                var331 = hxd.Key.isDown(var321);
                            } else {
                                var331 = false;
                            }
                            var332 = var331;
                        } else {
                            var332 = true;
                        }
                    } else {
                        var332 = true;
                    }
                    var352 = var332 || parent5.padIsDown(parent5.defaultInputsForDir(13)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(13)[1]);
                } else {
                    var352 = false;
                }
            } else {
                var352 = true;
            }
            var var435: Bool;
            if (!var352) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent6: tool.Controller;
                    parent6 = controller5.parent;
                    if (!parent6.padIsDown(parent6.get_bindings().padA[23]) && !parent6.padIsDown(parent6.get_bindings().padB[23]) && !parent6.padIsDown(parent6.get_bindings().padC[23])) {
                        var var396: Int;
                        var396 = parent6.get_bindings().primary[23];
                        var var406: Bool;
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var396 >= 0) {
                            var406 = hxd.Key.isDown(var396);
                        } else {
                            var406 = false;
                        }
                        var var420: Bool;
                        if (!var406) {
                            var var410: Int;
                            var410 = parent6.get_bindings().secondary[23];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var410 >= 0) {
                                var420 = hxd.Key.isDown(var410);
                            } else {
                                var420 = false;
                            }
                        } else {
                            var420 = true;
                        }
                        if (!var420) {
                            var var424: Int;
                            var424 = parent6.get_bindings().third[23];
                            var var434: Bool;
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var424 >= 0) {
                                var434 = hxd.Key.isDown(var424);
                            } else {
                                var434 = false;
                            }
                            var435 = var434;
                        } else {
                            var435 = true;
                        }
                    } else {
                        var435 = true;
                    }
                } else {
                    var435 = false;
                }
            } else {
                var435 = true;
            }
            var var459: tool.Controller.ControllerAccess;
            var var464: Int;
            var var466: Array<Int>;
            var var469: Null<Float>;
            var var483: tool.Controller;
            var var486: Int;
            var var496: Bool;
            var var500: Int;
            var var510: Bool;
            var var514: Int;
            var var524: Bool;
            var var482: Float;
            var var552: tool.Controller;
            var var556: Int;
            var var566: Bool;
            var var570: Int;
            var var63: Bool;
            var var582: Int;
            var var65: Bool;
            var var622: Float;
            var var630: tool.Controller;
            var var631: GamePad;
            var var633: Float;
            var var634: Float;
            var var640: Array<Int>;
            var var641: Int;
            var var651: Float;
            var var656: Float;
            var var658: Float;
            var var50: tool.Controller.ControllerAccess;
            var var676: tool.Controller;
            var var704: Int;
            var var714: Bool;
            var var718: Int;
            var var728: Bool;
            var var732: Int;
            var var742: Bool;
            var var743: Bool;
            var var763: Bool;
            var var766: tool.Controller.ControllerAccess;
            var var779: tool.Controller;
            var var807: Int;
            var var817: Bool;
            var var821: Int;
            var var831: Bool;
            var var835: Int;
            var var845: Bool;
            var var846: Bool;
            var var853: User;
            var var856: Int;
            var var868: User;
            if (var435 && !this.needToDropStick) {
                var var51: User;
                if (this._level == null) {
                    var51 = null;
                } else {
                    var51 = this._level.game.user;
                }
                var br_numActivated2: Int;
                br_numActivated2 = var51.br_numActivated();
                var var444: User;
                if (this._level == null) {
                    var444 = null;
                } else {
                    var444 = this._level.game.user;
                }
                var br_numGot2: Int;
                br_numGot2 = var444.br_numGot();
                if (br_numActivated2 < br_numGot2) {
                    var audioRecv2 = Audio.ME;
                    var loader2: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv2.playUIEvent((cast loader2.loadCache("sfx/inter/bosscells_select.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                    var var451: User;
                    if (this._level == null) {
                        var451 = null;
                    } else {
                        var451 = this._level.game.user;
                    }
                    var451.br_enableOne();
                    if (this.ttbr != null) {
                        this.ttbr.updateDetails(true);
                    }
                    this.updateCells(true);
                    this.needToDropStick = true;
                } else {
                    var459 = this.controller;
                    var464 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var466 = var459.getMovementSticks(null);
                    var469 = var459.leftDeadZone;
                    if (!var459.manualLock && !var459.parent.isLocked && (var459.parent.exclusiveId == null || var459.parent.exclusiveId == var459.id) && !(Sys.time() < var459.parent.suspendTimer)) {
                        var483 = var459.parent;
                        var486 = var483.get_bindings().primary[11];
                        if (var483.mode & tool.Controller.ENABLE_KEY != 0 && var486 >= 0) {
                            var496 = hxd.Key.isDown(var486);
                        } else {
                            var496 = false;
                        }
                        if (!var496) {
                            var500 = var483.get_bindings().secondary[11];
                            if (var483.mode & tool.Controller.ENABLE_KEY != 0 && var500 >= 0) {
                                var510 = hxd.Key.isDown(var500);
                            } else {
                                var510 = false;
                            }
                        } else {
                            var510 = true;
                        }
                        if (!var510) {
                            var514 = var483.get_bindings().third[11];
                            if (var483.mode & tool.Controller.ENABLE_KEY != 0 && var514 >= 0) {
                                var524 = hxd.Key.isDown(var514);
                            } else {
                                var524 = false;
                            }
                        } else {
                            var524 = true;
                        }
                        if (!(!var524 && !var483.padIsDown(var483.get_bindings().padA[11]) && !var483.padIsDown(var483.get_bindings().padB[11])) || var483.padIsDown(var483.get_bindings().padC[11])) {
                            var482 = -1.0 * var464;
                        } else {
                            var552 = var459.parent;
                            var556 = var552.get_bindings().primary[13];
                            if (var552.mode & tool.Controller.ENABLE_KEY != 0 && var556 >= 0) {
                                var566 = hxd.Key.isDown(var556);
                            } else {
                                var566 = false;
                            }
                            if (!var566) {
                                var570 = var552.get_bindings().secondary[13];
                                if (var552.mode & tool.Controller.ENABLE_KEY != 0 && var570 >= 0) {
                                    var63 = hxd.Key.isDown(var570);
                                } else {
                                    var63 = false;
                                }
                            } else {
                                var63 = true;
                            }
                            if (!var63) {
                                var582 = var552.get_bindings().third[13];
                                if (var552.mode & tool.Controller.ENABLE_KEY != 0 && var582 >= 0) {
                                    var65 = hxd.Key.isDown(var582);
                                } else {
                                    var65 = false;
                                }
                            } else {
                                var65 = true;
                            }
                            if (!(!var65 && !var552.padIsDown(var552.get_bindings().padA[13]) && !var552.padIsDown(var552.get_bindings().padB[13])) || var552.padIsDown(var552.get_bindings().padC[13])) {
                                var482 = 1.0 * var464;
                            } else {
                                if (var459.parent.gc == null) {
                                    var482 = 0.0;
                                } else {
                                    var622 = 0.0;
                                    for (var626 in var466) {
                                        var630 = var459.parent;
                                        var631 = var630.gc;
                                        if (var469 == null) {
                                            var633 = -1.0;
                                        } else {
                                            var634 = cast(var469, Float);
                                            var633 = (var634 < 0.0 ? 0.0 : (var634 > 1.0 ? 1.0 : var634));
                                        }
                                        if (var631.device != null) {
                                            var640 = GamePad.MAPPING;
                                            var641 = var640[var626];
                                            if (var641 > -1 && var641 < var631.device.values.length) {
                                                var651 = var631.device.values[var641];
                                            } else {
                                                var651 = 0.0;
                                            }
                                            if (var633 < 0.0) {
                                                var656 = var631.deadZone;
                                            } else {
                                                var656 = var633;
                                            }
                                            var658 = (-var656 < var651 && var651 < var656 ? 0.0 : var651);
                                        } else {
                                            var658 = 0.0;
                                        }
                                        var622 += var658;
                                    }
                                    var482 = var622 * var464;
                                }
                            }
                        }
                    } else {
                        var482 = 0.0;
                    }
                    if (!(-0.9 >= var482)) {
                        var50 = this.controller;
                        if (!var50.manualLock && !var50.parent.isLocked && (var50.parent.exclusiveId == null || var50.parent.exclusiveId == var50.id) && !(Sys.time() < var50.parent.suspendTimer)) {
                            var676 = var50.parent;
                            if (!var676.padIsDown(var676.get_bindings().padA[11]) && !var676.padIsDown(var676.get_bindings().padB[11]) && !var676.padIsDown(var676.get_bindings().padC[11])) {
                                var704 = var676.get_bindings().primary[11];
                                if (var676.mode & tool.Controller.ENABLE_KEY != 0 && var704 >= 0) {
                                    var714 = hxd.Key.isDown(var704);
                                } else {
                                    var714 = false;
                                }
                                if (!var714) {
                                    var718 = var676.get_bindings().secondary[11];
                                    if (var676.mode & tool.Controller.ENABLE_KEY != 0 && var718 >= 0) {
                                        var728 = hxd.Key.isDown(var718);
                                    } else {
                                        var728 = false;
                                    }
                                } else {
                                    var728 = true;
                                }
                                if (!var728) {
                                    var732 = var676.get_bindings().third[11];
                                    if (var676.mode & tool.Controller.ENABLE_KEY != 0 && var732 >= 0) {
                                        var742 = hxd.Key.isDown(var732);
                                    } else {
                                        var742 = false;
                                    }
                                    var743 = var742;
                                } else {
                                    var743 = true;
                                }
                            } else {
                                var743 = true;
                            }
                            var763 = var743 || var676.padIsDown(var676.defaultInputsForDir(11)[0]) || var676.padIsDown(var676.defaultInputsForDir(11)[1]);
                        } else {
                            var763 = false;
                        }
                    } else {
                        var763 = true;
                    }
                    if (!var763) {
                        var766 = this.controller;
                        if (!var766.manualLock && !var766.parent.isLocked && (var766.parent.exclusiveId == null || var766.parent.exclusiveId == var766.id) && !(Sys.time() < var766.parent.suspendTimer)) {
                            var779 = var766.parent;
                            if (!var779.padIsDown(var779.get_bindings().padA[22]) && !var779.padIsDown(var779.get_bindings().padB[22]) && !var779.padIsDown(var779.get_bindings().padC[22])) {
                                var807 = var779.get_bindings().primary[22];
                                if (var779.mode & tool.Controller.ENABLE_KEY != 0 && var807 >= 0) {
                                    var817 = hxd.Key.isDown(var807);
                                } else {
                                    var817 = false;
                                }
                                if (!var817) {
                                    var821 = var779.get_bindings().secondary[22];
                                    if (var779.mode & tool.Controller.ENABLE_KEY != 0 && var821 >= 0) {
                                        var831 = hxd.Key.isDown(var821);
                                    } else {
                                        var831 = false;
                                    }
                                } else {
                                    var831 = true;
                                }
                                if (!var831) {
                                    var835 = var779.get_bindings().third[22];
                                    if (var779.mode & tool.Controller.ENABLE_KEY != 0 && var835 >= 0) {
                                        var845 = hxd.Key.isDown(var835);
                                    } else {
                                        var845 = false;
                                    }
                                    var846 = var845;
                                } else {
                                    var846 = true;
                                }
                            } else {
                                var846 = true;
                            }
                        } else {
                            var846 = false;
                        }
                    } else {
                        var846 = true;
                    }
                    if (var846 && !this.needToDropStick) {
                        if (this._level == null) {
                            var853 = null;
                        } else {
                            var853 = this._level.game.user;
                        }
                        var856 = var853.br_numActivated();
                        if (var856 > 0) {
                            var audioRecv1 = Audio.ME;
                            var loader1: hxd.res.Loader = hxd.Res.get_loader();
                            audioRecv1.playUIEvent((cast loader1.loadCache("sfx/inter/bosscells_select.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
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
            } else {
                var459 = this.controller;
                var464 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var466 = var459.getMovementSticks(null);
                var469 = var459.leftDeadZone;
                if (!var459.manualLock && !var459.parent.isLocked && (var459.parent.exclusiveId == null || var459.parent.exclusiveId == var459.id) && !(Sys.time() < var459.parent.suspendTimer)) {
                    var483 = var459.parent;
                    var486 = var483.get_bindings().primary[11];
                    if (var483.mode & tool.Controller.ENABLE_KEY != 0 && var486 >= 0) {
                        var496 = hxd.Key.isDown(var486);
                    } else {
                        var496 = false;
                    }
                    if (!var496) {
                        var500 = var483.get_bindings().secondary[11];
                        if (var483.mode & tool.Controller.ENABLE_KEY != 0 && var500 >= 0) {
                            var510 = hxd.Key.isDown(var500);
                        } else {
                            var510 = false;
                        }
                    } else {
                        var510 = true;
                    }
                    if (!var510) {
                        var514 = var483.get_bindings().third[11];
                        if (var483.mode & tool.Controller.ENABLE_KEY != 0 && var514 >= 0) {
                            var524 = hxd.Key.isDown(var514);
                        } else {
                            var524 = false;
                        }
                    } else {
                        var524 = true;
                    }
                    if (!(!var524 && !var483.padIsDown(var483.get_bindings().padA[11]) && !var483.padIsDown(var483.get_bindings().padB[11])) || var483.padIsDown(var483.get_bindings().padC[11])) {
                        var482 = -1.0 * var464;
                    } else {
                        var552 = var459.parent;
                        var556 = var552.get_bindings().primary[13];
                        if (var552.mode & tool.Controller.ENABLE_KEY != 0 && var556 >= 0) {
                            var566 = hxd.Key.isDown(var556);
                        } else {
                            var566 = false;
                        }
                        if (!var566) {
                            var570 = var552.get_bindings().secondary[13];
                            if (var552.mode & tool.Controller.ENABLE_KEY != 0 && var570 >= 0) {
                                var63 = hxd.Key.isDown(var570);
                            } else {
                                var63 = false;
                            }
                        } else {
                            var63 = true;
                        }
                        if (!var63) {
                            var582 = var552.get_bindings().third[13];
                            if (var552.mode & tool.Controller.ENABLE_KEY != 0 && var582 >= 0) {
                                var65 = hxd.Key.isDown(var582);
                            } else {
                                var65 = false;
                            }
                        } else {
                            var65 = true;
                        }
                        if (!(!var65 && !var552.padIsDown(var552.get_bindings().padA[13]) && !var552.padIsDown(var552.get_bindings().padB[13])) || var552.padIsDown(var552.get_bindings().padC[13])) {
                            var482 = 1.0 * var464;
                        } else {
                            if (var459.parent.gc == null) {
                                var482 = 0.0;
                            } else {
                                var622 = 0.0;
                                for (var626 in var466) {
                                    var630 = var459.parent;
                                    var631 = var630.gc;
                                    if (var469 == null) {
                                        var633 = -1.0;
                                    } else {
                                        var634 = cast(var469, Float);
                                        var633 = (var634 < 0.0 ? 0.0 : (var634 > 1.0 ? 1.0 : var634));
                                    }
                                    if (var631.device != null) {
                                        var640 = GamePad.MAPPING;
                                        var641 = var640[var626];
                                        if (var641 > -1 && var641 < var631.device.values.length) {
                                            var device3: hxd.Pad;
                                            device3 = var631.device;
                                            var651 = var631.device.values[var641];
                                        } else {
                                            var651 = 0.0;
                                        }
                                        if (var633 < 0.0) {
                                            var656 = var631.deadZone;
                                        } else {
                                            var656 = var633;
                                        }
                                        var658 = (-var656 < var651 && var651 < var656 ? 0.0 : var651);
                                    } else {
                                        var658 = 0.0;
                                    }
                                    var622 += var658;
                                }
                                var482 = var622 * var464;
                            }
                        }
                    }
                } else {
                    var482 = 0.0;
                }
                if (!(-0.9 >= var482)) {
                    var50 = this.controller;
                    if (!var50.manualLock && !var50.parent.isLocked && (var50.parent.exclusiveId == null || var50.parent.exclusiveId == var50.id) && !(Sys.time() < var50.parent.suspendTimer)) {
                        var676 = var50.parent;
                        if (!var676.padIsDown(var676.get_bindings().padA[11]) && !var676.padIsDown(var676.get_bindings().padB[11]) && !var676.padIsDown(var676.get_bindings().padC[11])) {
                            var704 = var676.get_bindings().primary[11];
                            if (var676.mode & tool.Controller.ENABLE_KEY != 0 && var704 >= 0) {
                                var714 = hxd.Key.isDown(var704);
                            } else {
                                var714 = false;
                            }
                            if (!var714) {
                                var718 = var676.get_bindings().secondary[11];
                                if (var676.mode & tool.Controller.ENABLE_KEY != 0 && var718 >= 0) {
                                    var728 = hxd.Key.isDown(var718);
                                } else {
                                    var728 = false;
                                }
                            } else {
                                var728 = true;
                            }
                            if (!var728) {
                                var732 = var676.get_bindings().third[11];
                                if (var676.mode & tool.Controller.ENABLE_KEY != 0 && var732 >= 0) {
                                    var742 = hxd.Key.isDown(var732);
                                } else {
                                    var742 = false;
                                }
                                var743 = var742;
                            } else {
                                var743 = true;
                            }
                        } else {
                            var743 = true;
                        }
                        var763 = var743 || var676.padIsDown(var676.defaultInputsForDir(11)[0]) || var676.padIsDown(var676.defaultInputsForDir(11)[1]);
                    } else {
                        var763 = false;
                    }
                } else {
                    var763 = true;
                }
                if (!var763) {
                    var766 = this.controller;
                    if (!var766.manualLock && !var766.parent.isLocked && (var766.parent.exclusiveId == null || var766.parent.exclusiveId == var766.id) && !(Sys.time() < var766.parent.suspendTimer)) {
                        var779 = var766.parent;
                        if (!var779.padIsDown(var779.get_bindings().padA[22]) && !var779.padIsDown(var779.get_bindings().padB[22]) && !var779.padIsDown(var779.get_bindings().padC[22])) {
                            var807 = var779.get_bindings().primary[22];
                            if (var779.mode & tool.Controller.ENABLE_KEY != 0 && var807 >= 0) {
                                var817 = hxd.Key.isDown(var807);
                            } else {
                                var817 = false;
                            }
                            if (!var817) {
                                var821 = var779.get_bindings().secondary[22];
                                if (var779.mode & tool.Controller.ENABLE_KEY != 0 && var821 >= 0) {
                                    var831 = hxd.Key.isDown(var821);
                                } else {
                                    var831 = false;
                                }
                            } else {
                                var831 = true;
                            }
                            if (!var831) {
                                var835 = var779.get_bindings().third[22];
                                if (var779.mode & tool.Controller.ENABLE_KEY != 0 && var835 >= 0) {
                                    var845 = hxd.Key.isDown(var835);
                                } else {
                                    var845 = false;
                                }
                                var846 = var845;
                            } else {
                                var846 = true;
                            }
                        } else {
                            var846 = true;
                        }
                    } else {
                        var846 = false;
                    }
                } else {
                    var846 = true;
                }
                if (var846 && !this.needToDropStick) {
                    if (this._level == null) {
                        var853 = null;
                    } else {
                        var853 = this._level.game.user;
                    }
                    var856 = var853.br_numActivated();
                    if (var856 > 0) {
                        var audioRecv = Audio.ME;
                        var loader: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv.playUIEvent((cast loader.loadCache("sfx/inter/bosscells_select.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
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
            var leftDeadZone3: Null<Float> = controller6.leftDeadZone;
            var var900: Float;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                var parent7: tool.Controller;
                parent7 = controller6.parent;
                var var905: Int;
                var905 = parent7.get_bindings().primary[11];
                var var915: Bool;
                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var905 >= 0) {
                    var915 = hxd.Key.isDown(var905);
                } else {
                    var915 = false;
                }
                var var929: Bool;
                if (!var915) {
                    var var919: Int;
                    var919 = parent7.get_bindings().secondary[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var919 >= 0) {
                        var929 = hxd.Key.isDown(var919);
                    } else {
                        var929 = false;
                    }
                } else {
                    var929 = true;
                }
                var var943: Bool;
                if (!var929) {
                    var var933: Int;
                    var933 = parent7.get_bindings().third[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var933 >= 0) {
                        var943 = hxd.Key.isDown(var933);
                    } else {
                        var943 = false;
                    }
                } else {
                    var943 = true;
                }
                if (!(!var943 && !parent7.padIsDown(parent7.get_bindings().padA[11]) && !parent7.padIsDown(parent7.get_bindings().padB[11])) || parent7.padIsDown(parent7.get_bindings().padC[11])) {
                    var900 = -1.0 * var882;
                } else {
                    var parent8: tool.Controller;
                    parent8 = controller6.parent;
                    var var975: Int;
                    var975 = parent8.get_bindings().primary[13];
                    var var985: Bool;
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var975 >= 0) {
                        var985 = hxd.Key.isDown(var975);
                    } else {
                        var985 = false;
                    }
                    var var999: Bool;
                    if (!var985) {
                        var var989: Int;
                        var989 = parent8.get_bindings().secondary[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var989 >= 0) {
                            var999 = hxd.Key.isDown(var989);
                        } else {
                            var999 = false;
                        }
                    } else {
                        var999 = true;
                    }
                    var var1013: Bool;
                    if (!var999) {
                        var var1003: Int;
                        var1003 = parent8.get_bindings().third[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1003 >= 0) {
                            var1013 = hxd.Key.isDown(var1003);
                        } else {
                            var1013 = false;
                        }
                    } else {
                        var1013 = true;
                    }
                    if (!(!var1013 && !parent8.padIsDown(parent8.get_bindings().padA[13]) && !parent8.padIsDown(parent8.get_bindings().padB[13])) || parent8.padIsDown(parent8.get_bindings().padC[13])) {
                        var900 = 1.0 * var882;
                    } else {
                        if (controller6.parent.gc == null) {
                            var900 = 0.0;
                        } else {
                            var var1044: Float;
                            var1044 = 0.0;
                            for (var1048 in movementSticks2) {
                                var parent9: tool.Controller;
                                parent9 = controller6.parent;
                                var parentGc2: GamePad;
                                parentGc2 = controller6.parent.gc;
                                var var1055: Float;
                                if (leftDeadZone3 == null) {
                                    var1055 = -1.0;
                                } else {
                                    var var1056: Float;
                                    var1056 = cast(leftDeadZone3, Float);
                                    var1055 = (var1056 < 0.0 ? 0.0 : (var1056 > 1.0 ? 1.0 : var1056));
                                }
                                var var1083: Float;
                                if (parentGc2.device != null) {
                                    var var1064: Int;
                                    var1064 = GamePad.MAPPING[var1048];
                                    var var1075: Float;
                                    if (var1064 > -1 && var1064 < parentGc2.device.values.length) {
                                        var device4: hxd.Pad;
                                        device4 = parentGc2.device;
                                        var1075 = parentGc2.device.values[var1064];
                                    } else {
                                        var1075 = 0.0;
                                    }
                                    var var1080: Float;
                                    if (var1055 < 0.0) {
                                        var1080 = parentGc2.deadZone;
                                    } else {
                                        var1080 = var1055;
                                    }
                                    var1083 = (-var1080 < var1075 && var1075 < var1080 ? 0.0 : var1075);
                                } else {
                                    var1083 = 0.0;
                                }
                                var1044 += var1083;
                            }
                            var900 = var1044 * var882;
                        }
                    }
                }
            } else {
                var900 = 0.0;
            }
            var var1296: Bool;
            if (var900 <= 0.9) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var var1094: Int;
                var1094 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int>;
                movementSticks3 = controller7.getMovementSticks(null);
                var leftDeadZone4: Null<Float>;
                leftDeadZone4 = controller7.leftDeadZone;
                var var1112: Float;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent10: tool.Controller;
                    parent10 = controller7.parent;
                    var var1116: Int;
                    var1116 = parent10.get_bindings().primary[11];
                    var var1126: Bool;
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1116 >= 0) {
                        var1126 = hxd.Key.isDown(var1116);
                    } else {
                        var1126 = false;
                    }
                    var var1140: Bool;
                    if (!var1126) {
                        var var1130: Int;
                        var1130 = parent10.get_bindings().secondary[11];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1130 >= 0) {
                            var1140 = hxd.Key.isDown(var1130);
                        } else {
                            var1140 = false;
                        }
                    } else {
                        var1140 = true;
                    }
                    var var1154: Bool;
                    if (!var1140) {
                        var var1144: Int;
                        var1144 = parent10.get_bindings().third[11];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1144 >= 0) {
                            var1154 = hxd.Key.isDown(var1144);
                        } else {
                            var1154 = false;
                        }
                    } else {
                        var1154 = true;
                    }
                    if (!(!var1154 && !parent10.padIsDown(parent10.get_bindings().padA[11]) && !parent10.padIsDown(parent10.get_bindings().padB[11])) || parent10.padIsDown(parent10.get_bindings().padC[11])) {
                        var1112 = -1.0 * var1094;
                    } else {
                        var parent11: tool.Controller;
                        parent11 = controller7.parent;
                        var var1186: Int;
                        var1186 = parent11.get_bindings().primary[13];
                        var var1196: Bool;
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1186 >= 0) {
                            var1196 = hxd.Key.isDown(var1186);
                        } else {
                            var1196 = false;
                        }
                        var var1209: Bool;
                        if (!var1196) {
                            var var1200: Int;
                            var1200 = parent11.get_bindings().secondary[13];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1200 >= 0) {
                                var1209 = hxd.Key.isDown(var1200);
                            } else {
                                var1209 = false;
                            }
                        } else {
                            var1209 = true;
                        }
                        var var1223: Bool;
                        if (!var1209) {
                            var var1213: Int;
                            var1213 = parent11.get_bindings().third[13];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1213 >= 0) {
                                var1223 = hxd.Key.isDown(var1213);
                            } else {
                                var1223 = false;
                            }
                        } else {
                            var1223 = true;
                        }
                        if (!(!var1223 && !parent11.padIsDown(parent11.get_bindings().padA[13]) && !parent11.padIsDown(parent11.get_bindings().padB[13])) || parent11.padIsDown(parent11.get_bindings().padC[13])) {
                            var1112 = 1.0 * var1094;
                        } else {
                            if (controller7.parent.gc == null) {
                                var1112 = 0.0;
                            } else {
                                var var1254: Float;
                                var1254 = 0.0;
                                for (var1258 in movementSticks3) {
                                    var parent12: tool.Controller;
                                    parent12 = controller7.parent;
                                    var parentGc3: GamePad;
                                    parentGc3 = controller7.parent.gc;
                                    var var1265: Float;
                                    if (leftDeadZone4 == null) {
                                        var1265 = -1.0;
                                    } else {
                                        var var1266: Float;
                                        var1266 = cast(leftDeadZone4, Float);
                                        var1265 = (var1266 < 0.0 ? 0.0 : (var1266 > 1.0 ? 1.0 : var1266));
                                    }
                                    var var1290: Float;
                                    if (parentGc3.device != null) {
                                        var var1273: Int;
                                        var1273 = GamePad.MAPPING[var1258];
                                        var var1283: Float;
                                        if (var1273 > -1 && var1273 < parentGc3.device.values.length) {
                                            var device5: hxd.Pad;
                                            device5 = parentGc3.device;
                                            var1283 = parentGc3.device.values[var1273];
                                        } else {
                                            var1283 = 0.0;
                                        }
                                        var var1288: Float;
                                        if (var1265 < 0.0) {
                                            var1288 = parentGc3.deadZone;
                                        } else {
                                            var1288 = var1265;
                                        }
                                        var1290 = (-var1288 < var1283 && var1283 < var1288 ? 0.0 : var1283);
                                    } else {
                                        var1290 = 0.0;
                                    }
                                    var1254 += var1290;
                                }
                                var1112 = var1254 * var1094;
                            }
                        }
                    }
                } else {
                    var1112 = 0.0;
                }
                var1296 = var1112 >= -0.9;
            } else {
                var1296 = false;
            }
            var var1400: Bool;
            if (var1296) {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var var1397: Bool;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    var parent13: tool.Controller;
                    parent13 = controller8.parent;
                    var var1377: Bool;
                    if (!parent13.padIsDown(parent13.get_bindings().padA[11]) && !parent13.padIsDown(parent13.get_bindings().padB[11]) && !parent13.padIsDown(parent13.get_bindings().padC[11])) {
                        var var1338: Int;
                        var1338 = parent13.get_bindings().primary[11];
                        var var1348: Bool;
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1338 >= 0) {
                            var1348 = hxd.Key.isDown(var1338);
                        } else {
                            var1348 = false;
                        }
                        var var1362: Bool;
                        if (!var1348) {
                            var var1352: Int;
                            var1352 = parent13.get_bindings().secondary[11];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1352 >= 0) {
                                var1362 = hxd.Key.isDown(var1352);
                            } else {
                                var1362 = false;
                            }
                        } else {
                            var1362 = true;
                        }
                        if (!var1362) {
                            var var1366: Int;
                            var1366 = parent13.get_bindings().third[11];
                            var var1376: Bool;
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1366 >= 0) {
                                var1376 = hxd.Key.isDown(var1366);
                            } else {
                                var1376 = false;
                            }
                            var1377 = var1376;
                        } else {
                            var1377 = true;
                        }
                    } else {
                        var1377 = true;
                    }
                    var1397 = var1377 || parent13.padIsDown(parent13.defaultInputsForDir(11)[0]) || parent13.padIsDown(parent13.defaultInputsForDir(11)[1]);
                } else {
                    var1397 = false;
                }
                var1400 = !var1397;
            } else {
                var1400 = false;
            }
            var var1505: Bool;
            if (var1400) {
                var controller9: tool.Controller.ControllerAccess;
                controller9 = this.controller;
                var var1502: Bool;
                if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                    var parent14: tool.Controller;
                    parent14 = controller9.parent;
                    var var1482: Bool;
                    if (!parent14.padIsDown(parent14.get_bindings().padA[13]) && !parent14.padIsDown(parent14.get_bindings().padB[13]) && !parent14.padIsDown(parent14.get_bindings().padC[13])) {
                        var var1443: Int;
                        var1443 = parent14.get_bindings().primary[13];
                        var var1453: Bool;
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1443 >= 0) {
                            var1453 = hxd.Key.isDown(var1443);
                        } else {
                            var1453 = false;
                        }
                        var var1467: Bool;
                        if (!var1453) {
                            var var1457: Int;
                            var1457 = parent14.get_bindings().secondary[13];
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1457 >= 0) {
                                var1467 = hxd.Key.isDown(var1457);
                            } else {
                                var1467 = false;
                            }
                        } else {
                            var1467 = true;
                        }
                        if (!var1467) {
                            var var1471: Int;
                            var1471 = parent14.get_bindings().third[13];
                            var var1481: Bool;
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1471 >= 0) {
                                var1481 = hxd.Key.isDown(var1471);
                            } else {
                                var1481 = false;
                            }
                            var1482 = var1481;
                        } else {
                            var1482 = true;
                        }
                    } else {
                        var1482 = true;
                    }
                    var1502 = var1482 || parent14.padIsDown(parent14.defaultInputsForDir(13)[0]) || parent14.padIsDown(parent14.defaultInputsForDir(13)[1]);
                } else {
                    var1502 = false;
                }
                var1505 = !var1502;
            } else {
                var1505 = false;
            }
            var var1591: Bool;
            if (var1505) {
                var controller10: tool.Controller.ControllerAccess;
                controller10 = this.controller;
                var var1586: Bool;
                if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                    var parent15: tool.Controller;
                    parent15 = controller10.parent;
                    if (!parent15.padIsDown(parent15.get_bindings().padA[23]) && !parent15.padIsDown(parent15.get_bindings().padB[23]) && !parent15.padIsDown(parent15.get_bindings().padC[23])) {
                        var var1548: Int;
                        var1548 = parent15.get_bindings().primary[23];
                        var var1558: Bool;
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1548 >= 0) {
                            var1558 = hxd.Key.isDown(var1548);
                        } else {
                            var1558 = false;
                        }
                        var var1572: Bool;
                        if (!var1558) {
                            var var1562: Int;
                            var1562 = parent15.get_bindings().secondary[23];
                            if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1562 >= 0) {
                                var1572 = hxd.Key.isDown(var1562);
                            } else {
                                var1572 = false;
                            }
                        } else {
                            var1572 = true;
                        }
                        if (!var1572) {
                            var var1576: Int;
                            var1576 = parent15.get_bindings().third[23];
                            var var76: Bool;
                            if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1576 >= 0) {
                                var76 = hxd.Key.isDown(var1576);
                            } else {
                                var76 = false;
                            }
                            var1586 = var76;
                        } else {
                            var1586 = true;
                        }
                    } else {
                        var1586 = true;
                    }
                } else {
                    var1586 = false;
                }
                var1591 = !var1586;
            } else {
                var1591 = false;
            }
            var var1677: Bool;
            if (var1591) {
                var controller11: tool.Controller.ControllerAccess;
                controller11 = this.controller;
                var var1672: Bool;
                if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                    var parent16: tool.Controller;
                    parent16 = controller11.parent;
                    if (!parent16.padIsDown(parent16.get_bindings().padA[22]) && !parent16.padIsDown(parent16.get_bindings().padB[22]) && !parent16.padIsDown(parent16.get_bindings().padC[22])) {
                        var var1634: Int;
                        var1634 = parent16.get_bindings().primary[22];
                        var var1644: Bool;
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1634 >= 0) {
                            var1644 = hxd.Key.isDown(var1634);
                        } else {
                            var1644 = false;
                        }
                        var var1658: Bool;
                        if (!var1644) {
                            var var1648: Int;
                            var1648 = parent16.get_bindings().secondary[22];
                            if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1648 >= 0) {
                                var1658 = hxd.Key.isDown(var1648);
                            } else {
                                var1658 = false;
                            }
                        } else {
                            var1658 = true;
                        }
                        if (!var1658) {
                            var var1662: Int;
                            var1662 = parent16.get_bindings().third[22];
                            var var77: Bool;
                            if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1662 >= 0) {
                                var77 = hxd.Key.isDown(var1662);
                            } else {
                                var77 = false;
                            }
                            var1672 = var77;
                        } else {
                            var1672 = true;
                        }
                    } else {
                        var1672 = true;
                    }
                } else {
                    var1672 = false;
                }
                var1677 = !var1672;
            } else {
                var1677 = false;
            }
            if (var1677) {
                this.needToDropStick = false;
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var var1759: Bool;
            if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                var parent17: tool.Controller;
                parent17 = controller12.parent;
                if (!parent17.padIsDown(parent17.get_bindings().padA[14]) && !parent17.padIsDown(parent17.get_bindings().padB[14]) && !parent17.padIsDown(parent17.get_bindings().padC[14])) {
                    var var1721: Int;
                    var1721 = parent17.get_bindings().primary[14];
                    var var1731: Bool;
                    if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1721 >= 0) {
                        var1731 = hxd.Key.isDown(var1721);
                    } else {
                        var1731 = false;
                    }
                    var var1745: Bool;
                    if (!var1731) {
                        var var1735: Int;
                        var1735 = parent17.get_bindings().secondary[14];
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1735 >= 0) {
                            var1745 = hxd.Key.isDown(var1735);
                        } else {
                            var1745 = false;
                        }
                    } else {
                        var1745 = true;
                    }
                    if (!var1745) {
                        var var1749: Int;
                        var1749 = parent17.get_bindings().third[14];
                        var var78: Bool;
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1749 >= 0) {
                            var78 = hxd.Key.isDown(var1749);
                        } else {
                            var78 = false;
                        }
                        var1759 = var78;
                    } else {
                        var1759 = true;
                    }
                } else {
                    var1759 = true;
                }
            } else {
                var1759 = false;
            }
            if (var1759) {
                this.close();
            } else {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var var1841: Bool;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    var parent18: tool.Controller;
                    parent18 = controller4.parent;
                    if (!parent18.padIsDown(parent18.get_bindings().padA[16]) && !parent18.padIsDown(parent18.get_bindings().padB[16]) && !parent18.padIsDown(parent18.get_bindings().padC[16])) {
                        var var1803: Int;
                        var1803 = parent18.get_bindings().primary[16];
                        var var1813: Bool;
                        if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1803 >= 0) {
                            var1813 = hxd.Key.isDown(var1803);
                        } else {
                            var1813 = false;
                        }
                        var var1827: Bool;
                        if (!var1813) {
                            var var1817: Int;
                            var1817 = parent18.get_bindings().secondary[16];
                            if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1817 >= 0) {
                                var1827 = hxd.Key.isDown(var1817);
                            } else {
                                var1827 = false;
                            }
                        } else {
                            var1827 = true;
                        }
                        if (!var1827) {
                            var var1831: Int;
                            var1831 = parent18.get_bindings().third[16];
                            var var79: Bool;
                            if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1831 >= 0) {
                                var79 = hxd.Key.isDown(var1831);
                            } else {
                                var79 = false;
                            }
                            var1841 = var79;
                        } else {
                            var1841 = true;
                        }
                    } else {
                        var1841 = true;
                    }
                } else {
                    var1841 = false;
                }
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
            var var13: (Void -> Dynamic) = () -> summary2.alpha;
            var var14: (Void -> Float);
            if (var13 == null) {
                var14 = null;
            } else {
                var14 = () -> cast(var13(), Float);
            }
            var var15: ((Dynamic) -> Void) = (var1) -> summary2.alpha = cast(var1, Float);
            var var16: ((Float) -> Void);
            var16 = var15;
            parentProcessTw.create_(var14, var16, null, 0.0, null, 200.0).onEnd = summary2.destroy;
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
        var var79: Float;
        if (this.spr != null) {
            var79 = this.spr.x;
        } else {
            var79 = (this.cx + this.xr) * 24.0;
        }
        mask2.x = var79;
        mask2.posChanged = true;
        var var88: Float;
        if (this.spr != null) {
            var88 = this.spr.y;
        } else {
            var88 = (this.cy + this.yr) * 24.0;
        }
        mask2.y = var88 - 65.0;
        var cellsContainer2: h2d.Object<Dynamic> = this.cellsContainer;
        cellsContainer2.posChanged = true;
        var var99: Float;
        if (this.spr != null) {
            var99 = this.spr.x;
        } else {
            var99 = (this.cx + this.xr) * 24.0;
        }
        cellsContainer2.x = var99;
        cellsContainer2.posChanged = true;
        var var108: Float;
        if (this.spr != null) {
            var108 = this.spr.y;
        } else {
            var108 = (this.cy + this.yr) * 24.0;
        }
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
            var var49: User;
            if (this._level == null) {
                var49 = null;
            } else {
                var49 = this._level.game.user;
            }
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
