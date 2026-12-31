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
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        nativeArray[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
        nativeArray[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
        this.onResize();
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.root.alpha; }, function(_setV: Dynamic): Void { this.root.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 150.0);
        var tw3: Tweenie = this.tw;
        var fbY: Float = this.fb.y;
        var value: Float = this.get_pixelScale() * 20.0;

        _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
    }, fbY + Std.int(value), this.fb.y, 150.0);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var iconLeft: ControlIcon = this.iconLeft;
        if (iconLeft != null && iconLeft.parent != null) {
            iconLeft.parent.removeChild(iconLeft);
        }
        var iconRight: ControlIcon = this.iconRight;
        if (iconRight != null && iconRight.parent != null) {
            iconRight.parent.removeChild(iconRight);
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
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = cast 0;
        var rtSpriteSmooth: Null<Bool> = null;
        var fb2: h2d.Object = this.fb;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var line: HSprite = new HSprite(Assets.ui, "walterWhite", n);
        if (fb2 != null) {
            fb2.addChild(line);
        }
        var linePivot: SpritePivot = line.pivot;
        linePivot.centerFactorX = cast(centerFactorX, Float);
        linePivot.centerFactorY = cast(centerFactorY, Float);
        linePivot.usingFactor = true;
        linePivot.isUndefined = false;
        if (rtSpriteSmooth != null) {
            line.smooth = rtSpriteSmooth;
        }
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        line.alpha = cast(v02, Float);
        var pixelScale: Float = this.get_pixelScale();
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
            flow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            flow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap: h2d.Bitmap = new h2d.Bitmap(t, flow);
            var makeText2: Text = Assets.makeText(difficultyName, 16777215, false, flow);
            var w2: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText2.maxWidthWanted = w2;
            makeText2.onResize();
            var pixelScale2: Float = this.get_pixelScale();
            bitmap.scaleX = pixelScale2;
            bitmap.scaleY = pixelScale2;
            flowDetail.addChild(flow);
        }
        var br_healFountainLockLevel: Int = user.br_healFountainLockLevel();
        switch (br_healFountainLockLevel) {
            case 0:
            case 1:
                var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain1");
                var sub3: h2d.Tile = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                var inlineL113: String = GetText.inlineL113(Lang.t, "Réduit le nombre de fontaines de soin", null);
                var flow3: h2d.Flow = new h2d.Flow(null);
                flow3.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow3.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap3: h2d.Bitmap = new h2d.Bitmap(sub3, flow3);
                var makeText4: Text = Assets.makeText(inlineL113, 16777215, false, flow3);
                var w4: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText4.maxWidthWanted = w4;
                makeText4.onResize();
                var pixelScale4: Float = this.get_pixelScale();
                bitmap3.scaleX = pixelScale4;
                bitmap3.scaleY = pixelScale4;
                flowDetail.addChild(flow3);
            case 2:
                var item: h2d.Tile = Assets.getItem("FlaskRefill");
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (mais laisse des recharges unitaires de fiole de soin à la place)", null);
                var flow4: h2d.Flow = new h2d.Flow(null);
                flow4.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow4.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap4: h2d.Bitmap = new h2d.Bitmap(item, flow4);
                var makeText5: Text = Assets.makeText(inlineL113_2, 16777215, false, flow4);
                var w5: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText5.maxWidthWanted = w5;
                makeText5.onResize();
                var pixelScale5: Float = this.get_pixelScale();
                bitmap4.scaleX = pixelScale5;
                bitmap4.scaleY = pixelScale5;
                flowDetail.addChild(flow4);
            case 3:
                var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                var sub4: h2d.Tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "Retire toutes les fontaines de soin (ne laisse que quelques recharges unitaires de fiole de soin)", null);
                var flow5: h2d.Flow = new h2d.Flow(null);
                flow5.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow5.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap5: h2d.Bitmap = new h2d.Bitmap(sub4, flow5);
                var makeText6: Text = Assets.makeText(inlineL113_3, 16777215, false, flow5);
                var w6: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText6.maxWidthWanted = w6;
                makeText6.onResize();
                var pixelScale6: Float = this.get_pixelScale();
                bitmap5.scaleX = pixelScale6;
                bitmap5.scaleY = pixelScale6;
                flowDetail.addChild(flow5);
            default:
                var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BrokenFountain2");
                var sub2: h2d.Tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                var inlineL113_4: String = GetText.inlineL113(Lang.t, "Retire tous moyens de remplir votre fiole de soin.", null);
                var flow2: h2d.Flow = new h2d.Flow(null);
                flow2.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow2.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap2: h2d.Bitmap = new h2d.Bitmap(sub2, flow2);
                var makeText3: Text = Assets.makeText(inlineL113_4, 16777215, false, flow2);
                var w3: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText3.maxWidthWanted = w3;
                makeText3.onResize();
                var pixelScale3: Float = this.get_pixelScale();
                bitmap2.scaleX = pixelScale3;
                bitmap2.scaleY = pixelScale3;
                flowDetail.addChild(flow2);
        }
        var br_getCellMultiplier: Int = user.br_getCellMultiplier();
        switch (br_getCellMultiplier) {
            case 1:
            case 2:
                var get6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell2");
                var sub6: h2d.Tile = Assets.truelleIcons.sub(get6.tile.x * get6.tile.size, get6.tile.y * get6.tile.size, get6.tile.size, get6.tile.size);
                var inlineL113_5: String = GetText.inlineL113(Lang.t, "2x plus de cellules sur les ennemis", null);
                var flow7: h2d.Flow = new h2d.Flow(null);
                flow7.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow7.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap7: h2d.Bitmap = new h2d.Bitmap(sub6, flow7);
                var makeText8: Text = Assets.makeText(inlineL113_5, 16777215, false, flow7);
                var w8: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText8.maxWidthWanted = w8;
                makeText8.onResize();
                var pixelScale8: Float = this.get_pixelScale();
                bitmap7.scaleX = pixelScale8;
                bitmap7.scaleY = pixelScale8;
                flowDetail.addChild(flow7);
            default:
                var get5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Cell3");
                var sub5: h2d.Tile = Assets.truelleIcons.sub(get5.tile.x * get5.tile.size, get5.tile.y * get5.tile.size, get5.tile.size, get5.tile.size);
                var inlineL113_6: String = GetText.inlineL113(Lang.t, "3x plus de cellules sur les ennemis", null);
                var flow6: h2d.Flow = new h2d.Flow(null);
                flow6.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow6.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap6: h2d.Bitmap = new h2d.Bitmap(sub5, flow6);
                var makeText7: Text = Assets.makeText(inlineL113_6, 16777215, false, flow6);
                var w7: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText7.maxWidthWanted = w7;
                makeText7.onResize();
                var pixelScale7: Float = this.get_pixelScale();
                bitmap6.scaleX = pixelScale7;
                bitmap6.scaleY = pixelScale7;
                flowDetail.addChild(flow6);
        }
        if (user.br_hasAnyActivated()) {
            var prctP: Float = user.br_getForgeCappedRatio(1) * 100.0;
            var prctPP: Float = user.br_getForgeCappedRatio(2) * 100.0;
            var prctS: Float = user.br_getForgeCappedRatio(3) * 100.0;
            if (prctS > 0.0) {
                var get7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                get7 = Data.truelle.byId.get("Forge");
                var sub7: h2d.Tile;
                sub7 = Assets.truelleIcons.sub(get7.tile.x * get7.tile.size, get7.tile.y * get7.tile.size, get7.tile.size, get7.tile.size);
                var inlineL113_7: String;
                inlineL113_7 = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}\n{::rang3::%@PE} maximum pour le rang {\"::name3::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false), _rang3: prctS, _name3: Lang.getRawItemUpgradeSuffix(3, false) });
                var flow8: h2d.Flow;
                flow8 = new h2d.Flow(null);
                flow8.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow8.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap8: h2d.Bitmap;
                bitmap8 = new h2d.Bitmap(sub7, flow8);
                var makeText9: Text;
                makeText9 = Assets.makeText(inlineL113_7, 16777215, false, flow8);
                var w9: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText9.maxWidthWanted = w9;
                makeText9.onResize();
                var pixelScale9: Float;
                pixelScale9 = this.get_pixelScale();
                bitmap8.scaleX = pixelScale9;
                bitmap8.scaleY = pixelScale9;
                flowDetail.addChild(flow8);
            } else {
                var get8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                get8 = Data.truelle.byId.get("Forge");
                var sub8: h2d.Tile;
                sub8 = Assets.truelleIcons.sub(get8.tile.x * get8.tile.size, get8.tile.y * get8.tile.size, get8.tile.size, get8.tile.size);
                var inlineL113_8: String;
                inlineL113_8 = GetText.inlineL113(Lang.t, "Améliore la Forge Légendaire :\n{::rang1::%@PE} maximum pour le rang {\"::name1::\"@PE}\n{::rang2::%@PE} maximum pour le rang {\"::name2::\"@PE}", { _rang1: prctP, _name1: Lang.getRawItemUpgradeSuffix(1, false), _rang2: prctPP, _name2: Lang.getRawItemUpgradeSuffix(2, false) });
                var flow9: h2d.Flow;
                flow9 = new h2d.Flow(null);
                flow9.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
                flow9.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
                var bitmap9: h2d.Bitmap;
                bitmap9 = new h2d.Bitmap(sub8, flow9);
                var makeText10: Text;
                makeText10 = Assets.makeText(inlineL113_8, 16777215, false, flow9);
                var w10: Float = Std.int(this.get_pixelScale() * 150.0);
                makeText10.maxWidthWanted = w10;
                makeText10.onResize();
                var pixelScale10: Float;
                pixelScale10 = this.get_pixelScale();
                bitmap9.scaleX = pixelScale10;
                bitmap9.scaleY = pixelScale10;
                flowDetail.addChild(flow9);
            }
        }
        if (user.br_hasDifficultyBonus()) {
            var get9: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("QuarterUp");
            var sub9: h2d.Tile = Assets.truelleIcons.sub(get9.tile.x * get9.tile.size, get9.tile.y * get9.tile.size, get9.tile.size, get9.tile.size);
            var inlineL113_9: String = GetText.inlineL113(Lang.t, "Ramassez quatre quarts de parchemin pour gagner un point d'amélioration au choix !", null);
            var flow10: h2d.Flow = new h2d.Flow(null);
            flow10.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            flow10.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap10: h2d.Bitmap = new h2d.Bitmap(sub9, flow10);
            var makeText11: Text = Assets.makeText(inlineL113_9, 16777215, false, flow10);
            var w11: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText11.maxWidthWanted = w11;
            makeText11.onResize();
            var pixelScale11: Float = this.get_pixelScale();
            bitmap10.scaleX = pixelScale11;
            bitmap10.scaleY = pixelScale11;
            flowDetail.addChild(flow10);
        }
        if (user.br_hasInfection()) {
            var get10: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Infection");
            var sub10: h2d.Tile = Assets.truelleIcons.sub(get10.tile.x * get10.tile.size, get10.tile.y * get10.tile.size, get10.tile.size, get10.tile.size);
            var inlineL113_10: String = GetText.inlineL113(Lang.t, "Les ennemis sont porteurs du Mal-être et une grande partie de la nourriture est infectée !", null);
            var flow11: h2d.Flow = new h2d.Flow(null);
            flow11.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            flow11.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap11: h2d.Bitmap = new h2d.Bitmap(sub10, flow11);
            var makeText12: Text = Assets.makeText(inlineL113_10, 16777215, false, flow11);
            var w12: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText12.maxWidthWanted = w12;
            makeText12.onResize();
            var pixelScale12: Float = this.get_pixelScale();
            bitmap11.scaleX = pixelScale12;
            bitmap11.scaleY = pixelScale12;
            flowDetail.addChild(flow11);
        }
        var maxLevelsWithCursedMobs: Int = user.br_getMaxLevelsWithCursedMobs();
        if (maxLevelsWithCursedMobs > 0) {
            var get11: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            var sub11: h2d.Tile = Assets.truelleIcons.sub(get11.tile.x * get11.tile.size, get11.tile.y * get11.tile.size, get11.tile.size, get11.tile.size);
            var inlineL113_11: String = GetText.inlineL113(Lang.t, "U35_BOSS_CELL_SELECT_CURSED_MOBS - Cursed mobs can spawn in up to {::count::@PE} biomes!", { _count: maxLevelsWithCursedMobs });
            var flow12: h2d.Flow = new h2d.Flow(null);
            flow12.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            flow12.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap12: h2d.Bitmap = new h2d.Bitmap(sub11, flow12);
            var makeText13: Text = Assets.makeText(inlineL113_11, 16777215, false, flow12);
            var w13: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText13.maxWidthWanted = w13;
            makeText13.onResize();
            var pixelScale13: Float = this.get_pixelScale();
            bitmap12.scaleX = pixelScale13;
            bitmap12.scaleY = pixelScale13;
            flowDetail.addChild(flow12);
        }
        if (user.br_hasAnyActivated() && user.br_numGot() == user.br_numActivated() && user.br_numGot() < 5) {
            var get12: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("BossCell");
            var sub12: h2d.Tile = Assets.truelleIcons.sub(get12.tile.x * get12.tile.size, get12.tile.y * get12.tile.size, get12.tile.size, get12.tile.size);
            var inlineL113_12: String = GetText.inlineL113(Lang.t, "Permet d'obtenir la prochaine Cellule Souche de Boss !", null);
            var flow13: h2d.Flow = new h2d.Flow(null);
            flow13.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            flow13.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var bitmap13: h2d.Bitmap = new h2d.Bitmap(sub12, flow13);
            var makeText14: Text = Assets.makeText(inlineL113_12, 16777215, false, flow13);
            var w14: Float = Std.int(this.get_pixelScale() * 150.0);
            makeText14.maxWidthWanted = w14;
            makeText14.onResize();
            var pixelScale14: Float = this.get_pixelScale();
            bitmap13.scaleX = pixelScale14;
            bitmap13.scaleY = pixelScale14;
            flowDetail.addChild(flow13);
        }
        flowDetail.reflow();
        if (line != null) {
            var innerWidth: Int = flowDetail.get_innerWidth();
            var n2: Int = Std.int(this.get_pixelScale() * 6.0);
            var lineScale: Float = innerWidth - n2;
            line.scaleX = lineScale;
        }
        this.fb.reflow();
        var fb3: FlowBox = this.fb;
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var n3: Int = customStageWidth - this.fb.get_outerWidth();
        var fbLeft: Float = n3 >> 1;
        fb3.x = fbLeft;
        var fb4: FlowBox = this.fb;
        var value: Float = this.sbr.get_globalSprY() - this.fb.get_outerHeight();
        var sbrHei: Float = this.sbr.hei;
        var y: Float = value - Std.int(this.get_pixelScale() * sbrHei);
        fb4.y = y;
        if (add != null) {
            var fb5: FlowBox = this.fb;
            var x2: Float = fb5.x;
            var customStageWidth2: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            fb5.x = x2 - customStageWidth2 * (cast(add, Bool) ? 1 : -1);
            var sbrTw2: Tweenie = this.sbr.tw;

            _tween = sbrTw2.create_(function(): Dynamic { return this.fb.x; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.x = cast(_setV, Float);
    }, null, this.fb.x + (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * (cast(add, Bool) ? 1 : -1), null, 200.0);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var iconLeft2: ControlIcon = this.iconLeft;
        var x: Float = this.sbr.get_globalSprX() - Std.int(this.get_pixelScale() * 130.0) + Math.cos(Std.int(this.ftime) / 15.0) * Std.int(this.get_pixelScale() * 3.0);
        iconLeft2.x = x;
        var iconLeft3: ControlIcon = this.iconLeft;
        var y: Float = this.sbr.get_globalSprY() - Std.int(this.get_pixelScale() * 85.0);
        iconLeft3.y = y;
        var iconRight2: ControlIcon = this.iconRight;
        var x2: Float = this.sbr.get_globalSprX() + Std.int(this.get_pixelScale() * 135.0) - Math.cos(Std.int(this.ftime) / 15.0) * Std.int(this.get_pixelScale() * 3.0);
        iconRight2.x = x2;
        var iconRight3: ControlIcon = this.iconRight;
        iconRight3.y = this.iconLeft.y;
    }
}

class SwitchBossRune extends en.Interactive {
    public static var __eclids: Array<Int> = [11020, 47977, 38538];

    public var controller: tool.Controller.ControllerAccess;
    public var isActivated: Bool = false;
    public var needToDropStick: Bool = true;
    public var needToDropValidate: Bool = false;
    public var hasBossRune: Bool = false;
    public var previousBossRuneActivated: Int;
    @:s public var isLocked: Bool = false;
    public var summary: SummaryBossRuneEffect;
    public var ttbr: en.inter.SwitchBossRune.ToolTipBossRune;
    public var cellsContainer: h2d.Object;
    public var cells: Array<BossCell>;
    public var dataCells: Array<{ var baseScale: Float; var speedY: Float; var varY: Float; }>;
    public var tweensBack: Array<Tween>;
    public var offSetX: Int = 5;
    public var backX: Int = -100;
    public var mask: HSprite;
    public var lightOn: tool.EntityLight;
    public var lightOff: tool.EntityLight;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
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
        this.cellsContainer = new h2d.Object(null);
        this._level.scroller.addChildAt(this.cellsContainer, Const.DP_ROOM_BACK);
        this.cells = ([] : Array<BossCell>);
        var length: Int = (cast Data.difficulty.all : hl.types.ArrayObj<Dynamic>).length;
        for (n in 0...length) {
            var cell: BossCell = new BossCell(this._level);
            var cellRoot: h2d.Layers = cell.root;
            var scaleX: Float = 0.64 + Math.random() * 0.05999999999999994;
            cellRoot.scaleX = scaleX;
            cellRoot.scaleY = scaleX;
            cell.inTube = true;
            this.cells.push(cell);
            this.cellsContainer.addChild(cell.root);
        }
        var n2: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var rtSpriteSmooth: Null<Bool> = null;
        var rtSpriteParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "alchemyAlcoveMask", n2);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (rtSpriteSmooth != null) {
            hSprite.smooth = rtSpriteSmooth;
        }
        this.mask = hSprite;
        super.setNormal(this.mask, this._level.norm, 0.76, "MainBackWalls");
        this._level.scroller.addChildAt(this.mask, Const.DP_ROOM_BACK_FX);
        var user: User = (this._level == null ? null : this._level.game.user);
        var max: Int = user.br_numActivated();
        var i: Int = 0;
        for (c in this.cells) {
            if (i < max) {
                var cRoot: h2d.Layers;
                cRoot = c.root;
                cRoot.x = -(i * (c.wid + this.offSetX)) - (c.wid >> 1) + (max * (c.wid : Int) + (max > 0 ? max - 1 : 0) * this.offSetX) * 0.5;
            } else {
                var cRoot2: h2d.Layers;
                cRoot2 = c.root;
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
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.25, null, 200.0).update(viewport.updateSizes);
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
        var viewport: Viewport = this._level.viewport;
        viewport.tw.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(viewport.updateSizes);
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
            var counter: Null<Int> = (userStory.counters.exists("1BCPopUp") ? userStory.counters.get("1BCPopUp") : 0);
            if (counter == 1) {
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
            var summary: SummaryBossRuneEffect = this.summary;
            summary.removeChildren();
            if (summary != null && summary.parent != null) {
                summary.parent.removeChild(summary);
            }
        }
    }

    public function updateCells(add: Bool): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        var max: Int = user.br_numActivated();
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
            var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = controller2.getMovementSticks(null);
            var rpButton = 11;
            var rpButton2 = 13;
            var leftDeadZone2: Null<Float> = controller2.leftDeadZone;
            var value: Float;
            if (controller2.isInputLocked()) {
                value = 0.0;
            } else if (controller2.parent.isHeld(rpButton)) {
                value = -1.0 * n;
            } else if (controller2.parent.isHeld(rpButton2)) {
                value = 1.0 * n;
            } else if (controller2.parent.gc == null) {
                value = 0.0;
            } else {
                var rpSum: Float = 0.0;
                for (rpStick in movementSticks) {
                    rpSum += controller2.parent.gc.stickValue(rpStick, leftDeadZone2);
                }
                value = rpSum * n;
            }
            var isDownDir: Bool;
            if (!(value >= 0.9)) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                isDownDir = controller3.isDownDir(13);
            } else {
                isDownDir = true;
            }
            var isDown: Bool;
            if (!isDownDir) {
                var controller5: tool.Controller.ControllerAccess = this.controller;
                isDown = controller5.isDown(23);
            } else {
                isDown = true;
            }
            if (isDown && !this.needToDropStick && (this._level == null ? null : this._level.game.user).br_numActivated() < (this._level == null ? null : this._level.game.user).br_numGot()) {
                var audioRecv2 = Audio.ME;
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv2.playUIEvent((cast loader2.loadCache("sfx/inter/bosscells_select.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                var user: User = (this._level == null ? null : this._level.game.user);
                user.br_enableOne();
                if (this.ttbr != null) {
                    this.ttbr.updateDetails(true);
                }
                this.updateCells(true);
                this.needToDropStick = true;
            } else {
                var controller = this.controller;
                var value2 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks4 = controller.getMovementSticks(null);
                var back = 11;
                var forward = 13;
                var leftDeadZone:Null<Float> = controller.leftDeadZone;
                var value3: Float;
                if (controller.isInputLocked()) {
                    value3 = 0.0;
                } else if (controller.parent.isHeld(back)) {
                    value3 = -1.0 * value2;
                } else if (controller.parent.isHeld(forward)) {
                    value3 = 1.0 * value2;
                } else if (controller.parent.gc == null) {
                    value3 = 0.0;
                } else {
                    var rpSum2: Float = 0.0;
                    for (rpStick2 in movementSticks4) {
                        rpSum2 += controller.parent.gc.stickValue(rpStick2, leftDeadZone);
                    }
                    value3 = rpSum2 * value2;
                }
                var isDownDir2:Bool;
                if (!(value3 <= -0.9)) {
                    var controller13 = this.controller;
                    isDownDir2 = controller13.isDownDir(11);
                } else {
                    isDownDir2 = true;
                }
                var isDown2:Bool;
                if (!isDownDir2) {
                    var controller14 = this.controller;
                    isDown2 = controller14.isDown(22);
                } else {
                    isDown2 = true;
                }
                if (isDown2 && !this.needToDropStick) {
                    var user2: User;
                    if (this._level == null) {
                        user2 = null;
                    } else {
                        user2 = this._level.game.user;
                    }
                    var br_numActivated = user2.br_numActivated();
                    if (br_numActivated > 0) {
                        var audioRecv = Audio.ME;
                        var loader: hxd.res.Loader = hxd.Res.get_loader();
                        audioRecv.playUIEvent((cast loader.loadCache("sfx/inter/bosscells_select.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                        var user3: User;
                        if (this._level == null) {
                            user3 = null;
                        } else {
                            user3 = this._level.game.user;
                        }
                        user3.br_disableOne();
                        if (this.ttbr != null) {
                            this.ttbr.updateDetails(false);
                        }
                        this.updateCells(false);
                        this.needToDropStick = true;
                    }
                }
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = controller6.getMovementSticks(null);
            var rpButton3 = 11;
            var rpButton4 = 13;
            var leftDeadZone3: Null<Float> = controller6.leftDeadZone;
            var value4: Float;
            if (controller6.isInputLocked()) {
                value4 = 0.0;
            } else if (controller6.parent.isHeld(rpButton3)) {
                value4 = -1.0 * n2;
            } else if (controller6.parent.isHeld(rpButton4)) {
                value4 = 1.0 * n2;
            } else if (controller6.parent.gc == null) {
                value4 = 0.0;
            } else {
                var rpSum3: Float = 0.0;
                for (rpStick3 in movementSticks2) {
                    rpSum3 += controller6.parent.gc.stickValue(rpStick3, leftDeadZone3);
                }
                value4 = rpSum3 * n2;
            }
            var flag: Bool;
            if (value4 <= 0.9) {
                var controller7: tool.Controller.ControllerAccess = this.controller;
                var n3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks3: Array<Int> = controller7.getMovementSticks(null);
                var rpButton5 = 11;
                var rpButton6 = 13;
                var leftDeadZone4: Null<Float> = controller7.leftDeadZone;
                var value5: Float;
                if (controller7.isInputLocked()) {
                    value5 = 0.0;
                } else if (controller7.parent.isHeld(rpButton5)) {
                    value5 = -1.0 * n3;
                } else if (controller7.parent.isHeld(rpButton6)) {
                    value5 = 1.0 * n3;
                } else if (controller7.parent.gc == null) {
                    value5 = 0.0;
                } else {
                    var rpSum4: Float = 0.0;
                    for (rpStick4 in movementSticks3) {
                        rpSum4 += controller7.parent.gc.stickValue(rpStick4, leftDeadZone4);
                    }
                    value5 = rpSum4 * n3;
                }
                flag = value5 >= -0.9;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var isDownDir3: Bool = controller8.isDownDir(11);
                flag2 = !isDownDir3;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                var controller9: tool.Controller.ControllerAccess = this.controller;
                var isDownDir4: Bool = controller9.isDownDir(13);
                flag3 = !isDownDir4;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                var isDown3: Bool = controller10.isDown(23);
                flag4 = !isDown3;
            } else {
                flag4 = false;
            }
            var flag5: Bool;
            if (flag4) {
                var controller11: tool.Controller.ControllerAccess = this.controller;
                var isDown4: Bool = controller11.isDown(22);
                flag5 = !isDown4;
            } else {
                flag5 = false;
            }
            if (flag5) {
                this.needToDropStick = false;
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var isDown5: Bool = controller12.isDown(14);
            if (isDown5) {
                this.close();
            } else {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var isDown6: Bool = controller4.isDown(16);
                if (isDown6) {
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
        var flag: Bool;
        if (this.summary != null && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            flag = !(gameHero.focused != null && this == gameHero.focused);
        } else {
            flag = false;
        }
        if (flag) {
            var summary2: SummaryBossRuneEffect = this.summary;
            var parentProcessTw: Tweenie = summary2.parentProcess.tw;

            parentProcessTw.create_(function(): Dynamic { return summary2.alpha; }, function(alpha: Dynamic): Void { summary2.alpha = cast(alpha, Float); }, null, 0.0, null, 200.0).onEnd = summary2.destroy;
            this.summary = null;
        }
        if (this.summary != null) {
            var summary3: SummaryBossRuneEffect = this.summary;
            var globalSprX: Float = super.get_globalSprX();
            summary3.x = globalSprX - (this.summary.wid >> 1);
            var summary4: SummaryBossRuneEffect = this.summary;
            var value: Float = super.get_globalSprY() - this.summary.hei;
            summary4.y = value - 120.0 * Main.ME.pixelScale;
        }
        var mask: HSprite = this.mask;
        mask.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        mask.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 65.0;
        var cellsContainer: h2d.Object = this.cellsContainer;
        cellsContainer.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        cellsContainer.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 66.0;
        var i: Int = 0;
        for (c in this.cells) {
            var cRoot: h2d.Layers;
            cRoot = c.root;
            var varY2: Float;
            varY2 = this.dataCells[i].varY;
            var value2: Float;
            value2 = Math.cos((c.ftime % 376.8 + i * 20) / this.dataCells[i].speedY);
            cRoot.y = varY2 * value2;
            var cRoot2: h2d.Layers;
            cRoot2 = c.root;
            var baseScale: Float;
            baseScale = this.dataCells[i].baseScale;
            var value3: Float;
            value3 = Math.sin((c.ftime % 376.8 + i * 20) / this.dataCells[i].speedY);
            var scaleX: Float;
            scaleX = baseScale + value3 * 0.05;
            cRoot2.scaleX = scaleX;
            cRoot2.scaleY = scaleX;
            i++;
        }
        if (!this.cd._hasSetF(541065216, 0.03 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var value4: Float = this.cx + this.xr;
            var value5: Float = this.cy + this.yr;
            var user: User = (this._level == null ? null : this._level.game.user);
            var value6: Float = user.br_numActivated() / 3.0;
            fx2.runeTube(value4 * 24.0 - 72.0, value5 * 24.0 - 76.80000000000001, 146.39999999999998, 24.0, (value6 < 0.0 ? 0.0 : (value6 > 1.0 ? 1.0 : value6)));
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
}
