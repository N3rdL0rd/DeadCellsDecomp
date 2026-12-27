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
        super(null);
        this.isInUI = cast(isInUI, Bool);
        this.maxWid = maxWid;
        this.parentProcess = p;
        this.previousPS = -1.0;
        this.onResize();
        this.parentProcess.tw.create_((cast (() -> cast this.alpha) : (Void -> Dynamic)),
            (function(value: Dynamic): Void { this.alpha = cast(value, Float); }),
            cast 0, 1.0, null, cast 200);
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
        if (user.br_getCellMultiplier() > 1) {
            var get: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
            var sub: h2d.Tile;
            switch (user.br_getCellMultiplier()) {
                case 2:
                    get = Data.truelle.byId.get("Cell2");
                    sub = Assets.truelleIcons.sub(get.tile.x * get.tile.size, get.tile.y * get.tile.size, get.tile.size, get.tile.size);
                case 3:
                    get = Data.truelle.byId.get("Cell3");
                    sub = Assets.truelleIcons.sub(get.tile.x * get.tile.size, get.tile.y * get.tile.size, get.tile.size, get.tile.size);
                default:
                    sub = null;
            }
            var b: h2d.Bitmap = new h2d.Bitmap(sub, null);
            var pixelScale: Float = this.get_pixelScale();
            b.posChanged = true;
            b.scaleX = pixelScale;
            b.posChanged = true;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        if (user.br_healFountainLockLevel() > 0) {
            var get: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
            var sub: h2d.Tile;
            switch (user.br_healFountainLockLevel()) {
                case 1:
                    get = Data.truelle.byId.get("BrokenFountain1");
                    sub = Assets.truelleIcons.sub(get.tile.x * get.tile.size, get.tile.y * get.tile.size, get.tile.size, get.tile.size);
                case 2:
                    sub = Assets.getItem("FlaskRefill");
                case 3:
                    get = Data.truelle.byId.get("BrokenFountain2");
                    sub = Assets.truelleIcons.sub(get.tile.x * get.tile.size, get.tile.y * get.tile.size, get.tile.size, get.tile.size);
                case 4:
                    get = Data.truelle.byId.get("BrokenFountain2");
                    sub = Assets.truelleIcons.sub(get.tile.x * get.tile.size, get.tile.y * get.tile.size, get.tile.size, get.tile.size);
                default:
                    sub = null;
            }
            var b: h2d.Bitmap = new h2d.Bitmap(sub, null);
            var pixelScale: Float = this.get_pixelScale();
            b.posChanged = true;
            b.scaleX = pixelScale;
            b.posChanged = true;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        if (user.br_hasAnyActivated()) {
            var get: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Forge");
            var b: h2d.Bitmap = new h2d.Bitmap(Assets.truelleIcons.sub(get.tile.x * get.tile.size, get.tile.y * get.tile.size, get.tile.size, get.tile.size), null);
            var pixelScale: Float = this.get_pixelScale();
            b.posChanged = true;
            b.scaleX = pixelScale;
            b.posChanged = true;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        if (user.br_hasInfection()) {
            var get: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("Infection");
            var b: h2d.Bitmap = new h2d.Bitmap(Assets.truelleIcons.sub(get.tile.x * get.tile.size, get.tile.y * get.tile.size, get.tile.size, get.tile.size), null);
            var pixelScale: Float = this.get_pixelScale();
            b.posChanged = true;
            b.scaleX = pixelScale;
            b.posChanged = true;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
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
