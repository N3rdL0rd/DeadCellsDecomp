// This file has been completely decompiled.
package tool;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class BrambleLigament {
    public var initTime: Float;
    public var parts: Array<HSpriteBE>;
    public var offX: Float;
    public var offY: Float;
    public var curveDist: Float;
    public var oscilSpd: Float;
    public var visible: Bool;

    public function new(sb: HSpriteBatch, n: Int, alpha: Float, type: Int) {
        this.curveDist = 80.0;
        this.offY = 0.0;
        this.offX = 0.0;
        this.parts = ([] : Array<HSpriteBE>);
        this.oscilSpd = 0.01 + Math.random() * 0.01;
        var e: HSpriteBE;
        var i: Int = 0;
        var max: Int = n;
        while (i < max) {
            i++;
            var rand: Int = 1 + Std.random(5);
            var ind: Int = 1;
            switch (type) {
                case 1:
                    if (rand == 1) {
                        ind = 8;
                    } else {
                        ind = 7;
                    }
                case 2:
                    if (rand == 1) {
                        ind = 2;
                    } else {
                        ind = 1;
                    }
                case 3:
                    if (rand == 1) {
                        ind = 3;
                    } else if (rand == 2) {
                        ind = 4;
                    } else if (rand == 3) {
                        ind = 5;
                    } else {
                        ind = 6;
                    }
            }
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var string2: String = Std.string(ind);
            var var57: String = "ligamentBramble" + string2;
            var var25: Null<Int> = 0;
            var var26: Null<Float> = cast 0;
            var var27: Null<Float> = 0.5;
            if (var27 == null) {
                var27 = 0.0;
            }
            if (var26 == null) {
                var26 = 0.0;
            }
            if (var25 == null) {
                var25 = 0;
            }
            if (sb.tile.isDisposed() && assetsGameElements.pages.length == 1) {
                sb.tile.setTexture(assetsGameElements.pages[0].innerTex);
            }
            var e2: HSpriteBE = new HSpriteBE(sb, assetsGameElements, var57, var25);
            var ePivot: SpritePivot = e2.pivot;
            ePivot.centerFactorX = cast(var26, Float);
            ePivot.centerFactorY = cast(var27, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            e2.updateTile();
            e2.a = alpha;
            e2.scaleY = (0.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1);
            this.parts.push(e2);
        }
        this.visible = true;
        for (var34 in this.parts) {
            var34.visible = true;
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
            var var78: Float = (tension >= 1.0 ? Math.cos(pr.Game.ME.ftime * 0.8) * 8.0 : 0.0);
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
