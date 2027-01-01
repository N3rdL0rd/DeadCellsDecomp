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
        this.parentProcess.tw.createMs(this.alpha, 0>1.0, 200);
    }

    public var pixelScale(get, never): Float;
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
        flow.isVertical = true;
        flow.horizontalAlign = h2d.Flow.FlowAlign.Middle;
        flow.verticalSpacing = Std.int(10.0 * this.pixelScale);
        if (!this.isInUI) {
            flow.padding = Std.int(5.0 * this.pixelScale);
        }
        super.addChildAt(flow, 1);
        var title: Text = Assets.makeText(Lang.t._("Configuration actuelle"), null, false, null);
        flow.addChild(title);
        var flowIcons: h2d.Flow = new h2d.Flow(null);
        flowIcons.isVertical = false;
        flowIcons.horizontalSpacing = Std.int(15.0 * this.pixelScale);
        flow.addChild(flowIcons);
        if (this.maxWid != null) {
            flowIcons.maxWidth = this.maxWid;
            flowIcons.multiline = true;
            flowIcons.horizontalAlign = h2d.Flow.FlowAlign.Middle;
            flowIcons.verticalSpacing = Std.int(15.0 * this.pixelScale);
        }
        if (user.br_getDifficulty() > 0) {
            var b: h2d.Bitmap = new h2d.Bitmap(Assets.getDifficulty(user.br_getDifficulty()), null);
            var pixelScale: Float = this.pixelScale;
            b.scaleX = pixelScale;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        if (user.br_getCellMultiplier() > 1) {
            var truelleData: Data.Truelle;
            var sub: h2d.Tile;
            switch (user.br_getCellMultiplier()) {
                case 2:
                    truelleData = Data.truelle.byId.get("Cell2");
                    sub = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
                case 3:
                    truelleData = Data.truelle.byId.get("Cell3");
                    sub = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
                default:
                    sub = null;
            }
            var b: h2d.Bitmap = new h2d.Bitmap(sub, null);
            var pixelScale: Float = this.pixelScale;
            b.scaleX = pixelScale;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        if (user.br_healFountainLockLevel() > 0) {
            var truelleData: Data.Truelle;
            var sub: h2d.Tile;
            switch (user.br_healFountainLockLevel()) {
                case 1:
                    truelleData = Data.truelle.byId.get("BrokenFountain1");
                    sub = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
                case 2:
                    sub = Assets.getItem("FlaskRefill");
                case 3:
                    truelleData = Data.truelle.byId.get("BrokenFountain2");
                    sub = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
                case 4:
                    truelleData = Data.truelle.byId.get("BrokenFountain2");
                    sub = Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size);
                default:
                    sub = null;
            }
            var b: h2d.Bitmap = new h2d.Bitmap(sub, null);
            var pixelScale: Float = this.pixelScale;
            b.scaleX = pixelScale;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        if (user.br_hasAnyActivated()) {
            var truelleData = Data.truelle.byId.get("Forge");
            var b: h2d.Bitmap = new h2d.Bitmap(Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size), null);
            var pixelScale: Float = this.pixelScale;
            b.scaleX = pixelScale;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        if (user.br_hasInfection()) {
            var truelleData = Data.truelle.byId.get("Infection");
            var b: h2d.Bitmap = new h2d.Bitmap(Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size), null);
            var pixelScale: Float = this.pixelScale;
            b.scaleX = pixelScale;
            b.scaleY = pixelScale;
            flowIcons.addChild(b);
        }
        flow.padding = Std.int(10.0 * this.pixelScale);
        flow.reflow();
        this.hei = flow.outerHeight;
        this.wid = flow.outerWidth;
        if (!this.isInUI) {
            var bg: UIBox = UIBox.drawBoxValidation(this.wid, this.hei, 0, 0, null, null);
            super.addChildAt(bg, 0);
        }
    }

    public function update(): Void {
        if (this.previousPS != this.pixelScale) {
            this.previousPS = this.pixelScale;
            this.onResize();
        }
    }
}
