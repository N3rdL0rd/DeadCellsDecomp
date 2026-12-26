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
        this.contentWrapper.set_horizontalAlign(h2d.FlowAlign.Middle);
        var zzSmooth0: Null<Bool> = null;
        var var10: Null<Int> = 0;
        var var6: Null<Float> = cast 0;
        var var11: Null<Float> = cast 0;
        var contentWrapper2 = this.contentWrapper;
        if (var11 == null) {
            var11 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var10 == null) {
            var10 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", var10);
        if (contentWrapper2 != null) {
            contentWrapper2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var11, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        var id: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(id) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + id;
        }
        this.line.alpha = cast(v02, Float);
        var lineColor2: h3d.Vector = this.line.color;
        var var30: Null<Float> = 1.0;
        if (var30 == null) {
            var30 = 1.0;
        }
        var var58: Int = Std.int(cast(var30, Float) * 255.0) << 24 | lineColor;
        lineColor2.x = (var58 >> 16 & 255) / 255.0;
        lineColor2.y = (var58 >> 8 & 255) / 255.0;
        lineColor2.z = (var58 & 255) / 255.0;
        lineColor2.w = (var58 >>> 24) / 255.0;
    }

    public override function beforeReflow(): Void {
        super.beforeReflow();
        this.contentWrapper.set_minHeight(Std.int(this.uHei * super.get_pixelScale()));
        var line2: HSprite = this.line;
        var win2: Window = this.win;
        var var35: Int = Std.int(win2.uMaxWid * win2.get_pixelScale());
        var line3: HSprite = this.line;
        var var22: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var22 = new h2d.col.IPoint();
            var pivot1: SpritePivot = line3.pivot;
            if (!pivot1.isUndefined && !pivot1.usingFactor) {
                var22.x = -Std.int(line3.pivot.coordX + realX2);
                var22.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = line3.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    var22.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var22.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var22 = new h2d.col.IPoint();
            var pivot3: SpritePivot = line3.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var22.x = -Std.int(line3.pivot.coordX);
                var22.y = -Std.int(line3.pivot.coordY);
            } else {
                var pivot4: SpritePivot = line3.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    var22.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var22.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var22.x;
        line3.rawTile.dy = var22.y;
        line2.posChanged = true;
        line2.scaleX = var35 / line3.rawTile.width;
    }
}
