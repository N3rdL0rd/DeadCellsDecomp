// This file has been completely decompiled.
package tool;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class HomunculusLigament {
    public var initTime: Float;
    public var parts: Array<HSpriteBE>;
    public var offX: Float;
    public var offY: Float;
    public var curveDist: Float;
    public var oscilSpd: Float;
    public var visible: Bool;

    public function new(sb: HSpriteBatch, n: Int, alpha: Float, color: Null<Int>) {
        this.curveDist = 80.0;
        this.offY = 0.0;
        this.offX = 0.0;
        this.parts = ([] : Array<HSpriteBE>);
        this.oscilSpd = 0.01 + Math.random() * 0.01;
        var i: Int = 0;
        while (i < n) {
            i++;
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var var18: Null<Int> = 0;
            var var19: Null<Float> = cast 0;
            var var20: Null<Float> = 0.5;
            if (var20 == null) {
                var20 = 0.0;
            }
            if (var19 == null) {
                var19 = 0.0;
            }
            if (var18 == null) {
                var18 = 0;
            }
            if (sb.tile.isDisposed() && assetsGameElements.pages.length == 1) {
                sb.tile.setTexture(assetsGameElements.pages[0].innerTex);
            }
            var e: HSpriteBE = new HSpriteBE(sb, assetsGameElements, "ceilTurretLink", var18);
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = cast(var19, Float);
            ePivot.centerFactorY = cast(var20, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            e.updateTile();
            e.a = alpha;
            e.scaleY = (0.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1);
            if (color != null) {
                var var82: Int = cast(color, Int);
                var var85: Null<Float> = cast 1;
                if (var85 == null) {
                    var85 = 1.0;
                }
                var var87: Float = cast(var85, Float);
                var var90: Float = 16777215 >>> 16;
                var var95: Float = var90 + ((var82 >>> 16) - var90) * var87;
                e.r = Std.int((var95 > 0.0 ? var95 + 0.5 : (var95 < 0.0 ? var95 - 0.5 : 0.0))) / 255.0;
                var var109: Float = 16777215 >>> 8 & 255;
                var var116: Float = var109 + ((var82 >>> 8 & 255) - var109) * var87;
                e.g = Std.int((var116 > 0.0 ? var116 + 0.5 : (var116 < 0.0 ? var116 - 0.5 : 0.0))) / 255.0;
                var var128: Float = 16777215 & 255;
                var var133: Float = var128 + ((var82 & 255) - var128) * var87;
                e.b = Std.int((var133 > 0.0 ? var133 + 0.5 : (var133 < 0.0 ? var133 - 0.5 : 0.0))) / 255.0;
            }
            this.parts.push(e);
        }
        this.visible = true;
        for (var29 in this.parts) {
            var29.visible = true;
        }
        this.initTime = pr.Game.ME.ftime;
    }

    public function render(fx: Float, fy: Float, tx: Float, ty: Float, tension: Float): Void {
        fx += this.offX;
        fy += this.offY;
        var var34: Int = this.parts.length - 1;
        for (i in 0...var34) {
            var e: HSpriteBE;
            e = this.parts[i];
            var var18: pr.Game;
            var18 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var18.ftime;
            var var40: Float;
            var40 = (var18.ftime - this.initTime) / 90.0;
            var var50: Float;
            var50 = fy + (ty - fy) * 0.5 + this.curveDist * (1.0 - tension) * (var40 < 0.0 ? 0.0 : (var40 > 1.0 ? 1.0 : var40));
            var var52: pr.Game;
            var52 = pr.Game.ME;
            var ftime3: Float;
            ftime3 = var52.ftime;
            var var69: Float;
            var69 = var50 + Math.cos(var52.ftime * 3.14 * this.oscilSpd + this.offX + this.offY) * (3.0 + 4.0 * (1.0 - tension));
            var var78: Float;
            if (tension >= 1.0) {
                var78 = Math.cos(pr.Game.ME.ftime * 0.8) * 8.0;
            } else {
                var78 = 0.0;
            }
            var curveY: Float;
            curveY = var69 + var78;
            var t: Float;
            t = i / (this.parts.length - 1);
            e.x = fx + t * (tx - fx);
            e.y = (1.0 - t) * (1.0 - t) * fy + 2.0 * t * (1.0 - t) * curveY + t * t * ty;
            var nextT: Float;
            nextT = (i + 1) / (this.parts.length - 1);
            var nextX: Float;
            nextX = fx + nextT * (tx - fx);
            var nextY: Float;
            nextY = (1.0 - nextT) * (1.0 - nextT) * fy + 2.0 * nextT * (1.0 - nextT) * curveY + nextT * nextT * ty;
            e.rotation = Math.atan2(nextY - e.y, nextX - e.x);
            var eX: Float;
            eX = e.x;
            var eY: Float;
            eY = e.y;
            e.scaleX = Math.sqrt((eX - nextX) * (eX - nextX) + (eY - nextY) * (eY - nextY)) / e.t.width;
        }
    }

    public function dispose(): Void {
        for (e in this.parts) {
            e.remove();
        }
        this.parts = null;
    }
}
