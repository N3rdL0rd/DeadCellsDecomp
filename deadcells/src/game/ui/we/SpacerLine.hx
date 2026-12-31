// This file has been completely decompiled.
package ui.we;

import ui.Window;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import ui.WindowElement;

class SpacerLine extends WindowElement {
    public var line: HSprite;
    public var uHei: Float;

    public function new(win: Window, lineColor: Int, uHei: Null<Float> = 3.0) {
        super(win);
        this.uHei = cast(uHei, Float);
        this.contentWrapper.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        var zzSmooth: Null<Bool> = null;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = cast 0;
        var contentWrapper = this.contentWrapper;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", n);
        if (contentWrapper != null) {
            contentWrapper.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.line = hSprite;
        var id: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(id) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + id;
        }
        this.line.alpha = cast(v02, Float);
        var lineColor2: h3d.Vector = this.line.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | lineColor;
        lineColor2.x = (color >> 16 & 255) / 255.0;
        lineColor2.y = (color >> 8 & 255) / 255.0;
        lineColor2.z = (color & 255) / 255.0;
        lineColor2.w = (color >>> 24) / 255.0;
    }

    public override function beforeReflow(): Void {
        super.beforeReflow();
        this.contentWrapper.set_minHeight(Std.int(this.uHei * super.get_pixelScale()));
        var line2: HSprite = this.line;
        var win: Window = this.win;
        var n: Int = Std.int(win.uMaxWid * win.get_pixelScale());
        var line3: HSprite = this.line;
        var iPoint: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData.x, frameData.y);
            line3.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot1: SpritePivot = line3.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                iPoint.x = -Std.int(line3.pivot.coordX + realX2);
                iPoint.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = line3.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    iPoint.x = -Std.int(realWid * line3.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: SpritePivot = line3.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(line3.pivot.coordX);
                iPoint.y = -Std.int(line3.pivot.coordY);
            } else {
                var pivot4: SpritePivot = line3.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = iPoint.x;
        line3.rawTile.dy = iPoint.y;
        line2.scaleX = n / line3.rawTile.width;
    }
}
