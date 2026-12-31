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
            var n2: Null<Int> = 0;
            var centerFactorX: Null<Float> = cast 0;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            if (sb.tile.isDisposed() && assetsGameElements.pages.length == 1) {
                sb.tile.setTexture(assetsGameElements.pages[0].innerTex);
            }
            var e: HSpriteBE = new HSpriteBE(sb, assetsGameElements, "ceilTurretLink", n2);
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            e.updateTile();
            e.a = alpha;
            e.scaleY = (0.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1);
            if (color != null) {
                var color2: Int = cast(color, Int);
                var value: Null<Float> = cast 1;
                if (value == null) {
                    value = 1.0;
                }
                var value2: Float = cast(value, Float);
                var value3: Float = 16777215 >>> 16;
                var value4: Float = value3 + ((((color2 >>> 16 : UInt))) - value3) * value2;
                e.r = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
                var value5: Float = 16777215 >>> 8 & 255;
                var value6: Float = value5 + ((((color2 >>> 8 & 255 : UInt))) - value5) * value2;
                e.g = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
                var value7: Float = 16777215 & 255;
                var value8: Float = value7 + (((color2 & 255 : UInt)) - value7) * value2;
                e.b = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
            }
            this.parts.push(e);
        }
        this.visible = true;
        for (part in this.parts) {
            part.visible = true;
        }
        this.initTime = pr.Game.ME.ftime;
    }

    public function render(fx: Float, fy: Float, tx: Float, ty: Float, tension: Float): Void {
        fx += this.offX;
        fy += this.offY;
        var n: Int = this.parts.length - 1;
        for (i in 0...n) {
            var e: HSpriteBE;
            e = this.parts[i];
            var me: pr.Game;
            me = pr.Game.ME;
            var ftime2: Float;
            ftime2 = me.ftime;
            var value: Float;
            value = (me.ftime - this.initTime) / 90.0;
            var value2: Float;
            value2 = fy + (ty - fy) * 0.5 + this.curveDist * (1.0 - tension) * (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            var me2: pr.Game;
            me2 = pr.Game.ME;
            var ftime3: Float;
            ftime3 = me2.ftime;
            var value3: Float;
            value3 = value2 + Math.cos(me2.ftime * 3.14 * this.oscilSpd + this.offX + this.offY) * (3.0 + 4.0 * (1.0 - tension));
            var value4: Float = (tension >= 1.0 ? Math.cos(pr.Game.ME.ftime * 0.8) * 8.0 : 0.0);
            var curveY: Float;
            curveY = value3 + value4;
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
