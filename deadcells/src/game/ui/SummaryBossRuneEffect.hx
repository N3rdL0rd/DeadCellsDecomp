// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.UIBox;

class SummaryBossRuneEffect extends h2d.Layers {
    public var isInUI: Bool;
    public var maxWid: Null<Int>;
    public var wid: Int;
    public var hei: Int;
    public var parentProcess: Pkg_libs_Process;
    public var previousPS: Float;

    public function new(p: Pkg_libs_Process, maxWid: Null<Int>, isInUI: Null<Bool> = false) {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        super(null);
        this.isInUI = cast(isInUI, Bool);
        this.maxWid = maxWid;
        this.parentProcess = p;
        this.previousPS = -1.0;
        this.onResize();
        var parentProcessTw: Tweenie = this.parentProcess.tw;
        var var11: (Void -> Dynamic) = () -> this.alpha;
        if (var11 == null) {
            var12 = null;
        } else {
            var12 = () -> cast(var11(), Float);
        }
        var var13: ((Dynamic) -> Void) = (_setV) -> this.alpha = cast(_setV, Float);
        var14 = var13;
        var _tween: Tween = parentProcessTw.create_(var12, var14, cast 0, 1.0, null, 200.0);
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function destroy(): Void {
        super.removeChildren();
        if (this.parent != null) {
            this.parent.removeChild(this);
        }
    }

    public function onResize(): Void {
        var var25: h2d.Tile;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var b1: h2d.Bitmap;
        var var100: h2d.Tile;
        var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var get5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var get6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        super.removeChildren();
        var user: User = pr.Game.ME.user;
        if (!user.br_hasAnyActivated()) {
            return;
        }
        var flow: h2d.Flow = new h2d.Flow(null);
        flow.set_isVertical(true);
        flow.set_horizontalAlign(h2d.FlowAlign.Middle);
        flow.set_verticalSpacing(Std.int(10.0 * this.get_pixelScale()));
        if (!this.isInUI) {
            flow.set_padding(Std.int(5.0 * this.get_pixelScale()));
        }
        super.addChildAt(flow, 1);
        var title: Text = Assets.makeText(GetText.inlineL113(Lang.t, "Configuration actuelle", null), null, false, null);
        flow.addChild(title);
        var flowIcons: h2d.Flow = new h2d.Flow(null);
        flowIcons.set_isVertical(false);
        flowIcons.set_horizontalSpacing(Std.int(15.0 * this.get_pixelScale()));
        flow.addChild(flowIcons);
        if (this.maxWid != null) {
            flowIcons.set_maxWidth(this.maxWid);
            flowIcons.set_multiline(true);
            flowIcons.set_horizontalAlign(h2d.FlowAlign.Middle);
            flowIcons.set_verticalSpacing(Std.int(15.0 * this.get_pixelScale()));
        }
        if (user.br_getDifficulty() > 0) {
            var b: h2d.Bitmap = new h2d.Bitmap(Assets.getDifficulty(user.br_getDifficulty()), null);
            var pixelScale: Float = this.get_pixelScale();
            b.posChanged = true;
            b.scaleX = pixelScale;
            b.posChanged = true;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        var var13: Int = user.br_getCellMultiplier();
        if (var13 > 1) {
            var13 = user.br_getCellMultiplier();
            switch (var13) {
                case 2:
                    get2 = Data.truelle.byId.get("Cell2");
                    var25 = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                case 3:
                    get3 = Data.truelle.byId.get("Cell3");
                    var25 = Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size);
                default:
                    var25 = null;
            }
            b1 = new h2d.Bitmap(var25, null);
            var pixelScale2: Float = this.get_pixelScale();
            b1.posChanged = true;
            b1.scaleX = pixelScale2;
            b1.posChanged = true;
            b1.scaleY = pixelScale2;
            flowIcons.addChild(b1);
        }
        var13 = user.br_healFountainLockLevel();
        if (var13 > 0) {
            var13 = user.br_healFountainLockLevel();
            switch (var13) {
                case 1:
                    get4 = Data.truelle.byId.get("BrokenFountain1");
                    var100 = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
                case 2:
                    var100 = Assets.getItem("FlaskRefill");
                case 3:
                    get5 = Data.truelle.byId.get("BrokenFountain2");
                    var100 = Assets.truelleIcons.sub(get5.tile.x * get5.tile.size, get5.tile.y * get5.tile.size, get5.tile.size, get5.tile.size);
                case 4:
                    get6 = Data.truelle.byId.get("BrokenFountain2");
                    var100 = Assets.truelleIcons.sub(get6.tile.x * get6.tile.size, get6.tile.y * get6.tile.size, get6.tile.size, get6.tile.size);
                default:
                    var100 = null;
            }
            b1 = new h2d.Bitmap(var100, null);
            var pixelScale3: Float = this.get_pixelScale();
            b1.posChanged = true;
            b1.scaleX = pixelScale3;
            b1.posChanged = true;
            b1.scaleY = pixelScale3;
            flowIcons.addChild(b1);
        }
        if (user.br_hasAnyActivated()) {
            var get7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Forge");
            b1 = new h2d.Bitmap(Assets.truelleIcons.sub(get7.tile.x * get7.tile.size, get7.tile.y * get7.tile.size, get7.tile.size, get7.tile.size), null);
            var pixelScale4: Float = this.get_pixelScale();
            b1.posChanged = true;
            b1.scaleX = pixelScale4;
            b1.posChanged = true;
            b1.scaleY = pixelScale4;
            flowIcons.addChild(b1);
        }
        if (user.br_hasInfection()) {
            var get8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Infection");
            b1 = new h2d.Bitmap(Assets.truelleIcons.sub(get8.tile.x * get8.tile.size, get8.tile.y * get8.tile.size, get8.tile.size, get8.tile.size), null);
            var pixelScale5: Float = this.get_pixelScale();
            b1.posChanged = true;
            b1.scaleX = pixelScale5;
            b1.posChanged = true;
            b1.scaleY = pixelScale5;
            flowIcons.addChild(b1);
        }
        flow.set_padding(Std.int(10.0 * this.get_pixelScale()));
        flow.reflow();
        this.hei = flow.get_outerHeight();
        this.wid = flow.get_outerWidth();
        if (!this.isInUI) {
            var bg: UIBox = UIBox.drawBoxValidation(this.wid, this.hei, 0, 0, null, null);
            super.addChildAt(bg, 0);
        }
    }

    public function update(): Void {
        if (this.previousPS != this.get_pixelScale()) {
            this.previousPS = this.get_pixelScale();
            this.onResize();
        }
    }
}
