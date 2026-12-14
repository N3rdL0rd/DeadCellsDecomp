// This file has been completely decompiled.
package ui;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;

class LifeBar {
    public var outline: HSpriteBE;
    public var bg: HSpriteBE;
    public var bar: HSpriteBE;
    public var lastMax: HSpriteBE;
    public var lines: Array<HSpriteBE>;
    public var lastPause: Float;
    public var visible: Bool;
    public var x: Float;
    public var y: Float;
    public var max: Float;
    public var wid: Int;
    public var hei: Int;
    public var padding: Int;
    public var col: Int;
    public var lineCol: Int;
    public var lineAlpha: Float;
    public var sb: HSpriteBatch;
    public var lastV: Float;

    public function new(col: Int, wid: Int, hei: Int, sb: HSpriteBatch) {
        var var188: Float;
        var var189: Float;
        var var232: Int;
        var var233: Int;
        var var234: Int;
        var var249: Float;
        var var250: Float;
        var var251: Float;
        this.lineAlpha = 0.5;
        this.padding = 1;
        this.lastPause = 0.0;
        this.lines = ([] : Array<HSpriteBE>);
        this.max = 1.0;
        this.sb = sb;
        this.col = col;
        this.lineCol = 0;
        this.lineAlpha = 1.0;
        this.wid = wid;
        this.hei = hei;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (sb.tile.isDisposed() && assetsGameElements.pages.length == 1) {
            sb.tile.setTexture(assetsGameElements.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sb, assetsGameElements, "white", 0);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.outline = hSpriteBE;
        var outline2: HSpriteBE = this.outline;
        var lineCol2: Int = this.lineCol;
        var var28: Float = 16777215 >>> 16;
        var var29: Float = var28 + ((lineCol2 >>> 16) - var28) * 1.0;
        outline2.r = Std.int((var29 > 0.0 ? var29 + 0.5 : (var29 < 0.0 ? var29 - 0.5 : 0.0))) / 255.0;
        var var100: Float = 16777215 >>> 8 & 255;
        var var107: Float = var100 + ((lineCol2 >>> 8 & 255) - var100) * 1.0;
        outline2.g = Std.int((var107 > 0.0 ? var107 + 0.5 : (var107 < 0.0 ? var107 - 0.5 : 0.0))) / 255.0;
        var var119: Float = 16777215 & 255;
        var var124: Float = var119 + ((lineCol2 & 255) - var119) * 1.0;
        outline2.b = Std.int((var124 > 0.0 ? var124 + 0.5 : (var124 < 0.0 ? var124 - 0.5 : 0.0))) / 255.0;
        this.outline.a = this.lineAlpha;
        this.outline.scaleX = wid / this.outline.t.width;
        this.outline.scaleY = hei / this.outline.t.height;
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (sb.tile.isDisposed() && assetsGameElements2.pages.length == 1) {
            sb.tile.setTexture(assetsGameElements2.pages[0].innerTex);
        }
        var hSpriteBE2: HSpriteBE = new HSpriteBE(sb, assetsGameElements2, "white", 0);
        var pivot3: SpritePivot = hSpriteBE2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        hSpriteBE2.updateTile();
        this.bg = hSpriteBE2;
        var bg2: HSpriteBE = this.bg;
        var var181: Float = (col >> 16 & 255) / 255.0;
        var var184: Float = (col >> 8 & 255) / 255.0;
        var var187: Float = (col & 255) / 255.0;
        if (var184 >= var181 && var187 >= var181) {
            var188 = var181;
        } else {
            if (var187 >= var184) {
                var188 = var184;
            } else {
                var188 = var187;
            }
        }
        if (var181 >= var184 && var181 >= var187) {
            var189 = var181;
        } else {
            if (var184 >= var187) {
                var189 = var184;
            } else {
                var189 = var187;
            }
        }
        var var190: Float = var189 - var188;
        var var191: Float = 0.0;
        var var192: Float = 0.0;
        if (var190 != 0.0) {
            var192 = var190 / var189;
            var var199: Float = ((var189 - var181) / 6.0 + var190 / 2.0) / var190;
            var var205: Float = ((var189 - var184) / 6.0 + var190 / 2.0) / var190;
            var var211: Float = ((var189 - var187) / 6.0 + var190 / 2.0) / var190;
            if (var181 == var189) {
                var191 = var211 - var205;
            } else {
                if (var184 == var189) {
                    var191 = 0.3333333333333333 + var199 - var211;
                } else {
                    if (var187 == var189) {
                        var191 = 0.6666666666666666 + var205 - var199;
                    }
                }
            }
            if (var191 < 0.0) {
                var191 += 1.0;
            }
            if (var191 > 1.0) {
                var191 -= 1.0;
            }
        }
        if (var192 == 0.0) {
            var var48: Int = Math.round(0.3 * 255.0);
            var232 = var48;
            var233 = var48;
            var234 = var48;
        } else {
            var var236: Float = var191 * 6.0;
            var var237: Int = Math.floor(var191 * 6.0);
            var var239: Float = 0.3 * (1.0 - var192);
            var var241: Float = 0.3 * (1.0 - var192 * (var236 - var237));
            var var247: Float = 0.3 * (1.0 - var192 * (1.0 - (var236 - var237)));
            if (var237 != 0 && var237 != 6) {
                switch (var237) {
                    case 1:
                        var249 = var241;
                        var250 = 0.3;
                        var251 = var239;
                    case 2:
                        var249 = var239;
                        var250 = 0.3;
                        var251 = var247;
                    case 3:
                        var249 = var239;
                        var250 = var241;
                        var251 = 0.3;
                    case 4:
                        var249 = var247;
                        var250 = var239;
                        var251 = 0.3;
                    default:
                        var249 = 0.3;
                        var250 = var239;
                        var251 = var241;
                }
            } else {
                var249 = 0.3;
                var250 = var247;
                var251 = var239;
            }
            var234 = Math.round(var249 * 255.0);
            var233 = Math.round(var250 * 255.0);
            var232 = Math.round(var251 * 255.0);
        }
        var var269: Int = var234 << 16 | var233 << 8 | var232;
        var var274: Float = 16777215 >>> 16;
        var var280: Float = var274 + ((var269 >>> 16) - var274) * 1.0;
        bg2.r = Std.int((var280 > 0.0 ? var280 + 0.5 : (var280 < 0.0 ? var280 - 0.5 : 0.0))) / 255.0;
        var var295: Float = 16777215 >>> 8 & 255;
        var var303: Float = var295 + ((var269 >>> 8 & 255) - var295) * 1.0;
        bg2.g = Std.int((var303 > 0.0 ? var303 + 0.5 : (var303 < 0.0 ? var303 - 0.5 : 0.0))) / 255.0;
        var var316: Float = 16777215 & 255;
        var var322: Float = var316 + ((var269 & 255) - var316) * 1.0;
        bg2.b = Std.int((var322 > 0.0 ? var322 + 0.5 : (var322 < 0.0 ? var322 - 0.5 : 0.0))) / 255.0;
        this.bg.scaleX = (wid - this.padding * 2) / this.bg.t.width;
        this.bg.scaleY = (hei - this.padding * 2) / this.bg.t.height;
        var assetsGameElements3: SpriteLib = Assets.gameElements;
        if (sb.tile.isDisposed() && assetsGameElements3.pages.length == 1) {
            sb.tile.setTexture(assetsGameElements3.pages[0].innerTex);
        }
        var hSpriteBE3: HSpriteBE = new HSpriteBE(sb, assetsGameElements3, "white", 0);
        var pivot4: SpritePivot = hSpriteBE3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        hSpriteBE3.updateTile();
        this.lastMax = hSpriteBE3;
        var lastMax2: HSpriteBE = this.lastMax;
        var var380: Float = 16777215 >>> 16;
        var var387: Float = var380 + ((16777215 >>> 16) - var380) * 1.0;
        lastMax2.r = Std.int((var387 > 0.0 ? var387 + 0.5 : (var387 < 0.0 ? var387 - 0.5 : 0.0))) / 255.0;
        var var402: Float = 16777215 >>> 8 & 255;
        var var411: Float = var402 + ((16777215 >>> 8 & 255) - var402) * 1.0;
        lastMax2.g = Std.int((var411 > 0.0 ? var411 + 0.5 : (var411 < 0.0 ? var411 - 0.5 : 0.0))) / 255.0;
        var var424: Float = 16777215 & 255;
        var var431: Float = var424 + ((16777215 & 255) - var424) * 1.0;
        lastMax2.b = Std.int((var431 > 0.0 ? var431 + 0.5 : (var431 < 0.0 ? var431 - 0.5 : 0.0))) / 255.0;
        this.lastMax.a = 0.75;
        this.lastMax.scaleX = 0.0;
        var assetsGameElements4: SpriteLib = Assets.gameElements;
        if (sb.tile.isDisposed() && assetsGameElements4.pages.length == 1) {
            sb.tile.setTexture(assetsGameElements4.pages[0].innerTex);
        }
        var hSpriteBE4: HSpriteBE = new HSpriteBE(sb, assetsGameElements4, "white", 0);
        var pivot5: SpritePivot = hSpriteBE4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        hSpriteBE4.updateTile();
        this.bar = hSpriteBE4;
        var bar2: HSpriteBE = this.bar;
        var var471: Float = 16777215 >>> 16;
        var var477: Float = var471 + ((col >>> 16) - var471) * 1.0;
        bar2.r = Std.int((var477 > 0.0 ? var477 + 0.5 : (var477 < 0.0 ? var477 - 0.5 : 0.0))) / 255.0;
        var var492: Float = 16777215 >>> 8 & 255;
        var var500: Float = var492 + ((col >>> 8 & 255) - var492) * 1.0;
        bar2.g = Std.int((var500 > 0.0 ? var500 + 0.5 : (var500 < 0.0 ? var500 - 0.5 : 0.0))) / 255.0;
        var var513: Float = 16777215 & 255;
        var var519: Float = var513 + ((col & 255) - var513) * 1.0;
        bar2.b = Std.int((var519 > 0.0 ? var519 + 0.5 : (var519 < 0.0 ? var519 - 0.5 : 0.0))) / 255.0;
        var outline3: HSpriteBE = this.outline;
        outline3.x = this.x;
        outline3.y = this.y;
        var bg3: HSpriteBE = this.bg;
        bg3.x = this.x + this.padding;
        bg3.y = this.y + this.padding;
        var bar3: HSpriteBE = this.bar;
        bar3.x = this.x + this.padding;
        bar3.y = this.y + this.padding;
        var lastMax3: HSpriteBE = this.lastMax;
        lastMax3.x = this.bar.x;
        lastMax3.y = this.bar.y;
        var var565: Float = (this.wid - this.padding * 2) / (this.lines.length + 1);
        var var566: Int = 1;
        for (var571 in this.lines) {
            var571.x = this.x + this.padding + var565 * var566;
            var571.y = this.y;
            var566++;
        }
    }

    public function init(max: Float, subBarSize: Null<Int> = -1): Void {
        var e: HSpriteBE;
        var assetsGameElements: SpriteLib;
        var sb2: HSpriteBatch;
        var tile2: h2d.Tile;
        var isDisposed2: Bool;
        var ePivot: SpritePivot;
        var lineCol2: Int;
        var var68: Float;
        var var31: Float;
        var var30: Float;
        var var86: Float;
        var var33: Float;
        var var93: Float;
        var var105: Float;
        var var35: Float;
        var var110: Float;
        var eT: h2d.Tile;
        var hei2: Float;
        var eT2: h2d.Tile;
        this.max = max;
        var e: HSpriteBE = null;
        for (e_it in this.lines) {
            e = e_it;
            e.remove();
        }
        this.lines = ([] : Array<HSpriteBE>);
        if (cast(subBarSize, Int) > 0) {
            var var4: Float = max / cast(subBarSize, Int);
            var var50: Int = Std.int((var4 > 0.0 ? var4 + 0.5 : (var4 < 0.0 ? var4 - 0.5 : 0.0))) - 1;
            var n: Int = (var50 > 4 ? 4 : var50);
            if (n <= 0) {
                return;
            }
            var i: Int = 0;
            while (i < n) {
                i++;
                assetsGameElements = Assets.gameElements;
                sb2 = this.sb;
                tile2 = sb2.tile;
                isDisposed2 = sb2.tile.isDisposed();
                if (isDisposed2 && assetsGameElements.pages.length == 1) {
                    sb2.tile.setTexture(assetsGameElements.pages[0].innerTex);
                }
                e = new HSpriteBE(sb2, assetsGameElements, "white", 0);
                ePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                e.updateTile();
                lineCol2 = this.lineCol;
                var68 = 16777215 >>> 16;
                var31 = lineCol2 >>> 16;
                var30 = var68 + (var31 - var68) * 1.0;
                e.r = Std.int((var68 + (var31 - var68) * 1.0 > 0.0 ? var30 + 0.5 : (var30 < 0.0 ? var30 - 0.5 : 0.0))) / 255.0;
                var86 = 16777215 >>> 8 & 255;
                var33 = lineCol2 >>> 8 & 255;
                var93 = var86 + (var33 - var86) * 1.0;
                e.g = Std.int((var86 + (var33 - var86) * 1.0 > 0.0 ? var93 + 0.5 : (var93 < 0.0 ? var93 - 0.5 : 0.0))) / 255.0;
                var105 = 16777215 & 255;
                var35 = lineCol2 & 255;
                var110 = var105 + (var35 - var105) * 1.0;
                e.b = Std.int((var105 + (var35 - var105) * 1.0 > 0.0 ? var110 + 0.5 : (var110 < 0.0 ? var110 - 0.5 : 0.0))) / 255.0;
                eT = e.t;
                e.scaleX = 1.0 / e.t.width;
                hei2 = this.hei;
                eT2 = e.t;
                e.scaleY = hei2 / e.t.height;
                e.a = this.lineAlpha;
                this.lines.push(e);
            }
        }
    }

    public function destroy(): Void {
        this.outline.remove();
        this.bg.remove();
        this.bar.remove();
        this.lastMax.remove();
        this.bg = null;
        this.bar = null;
        for (e in this.lines) {
            e.remove();
        }
        this.lines = null;
    }

    public function update(dt: Float): Void {
        var lastMax2: HSpriteBE;
        var scaleX2: Float;
        var var9: Int;
        if (this.lastPause > 0.0) {
            this.lastPause -= dt;
        }
        if (this.lastPause <= 0.0) {
            var s: Float = 0.08 * dt;
            var var19: Float = this.lastMax.scaleX - this.bar.scaleX;
            if (s >= (var19 < 0.0 ? -var19 : var19)) {
                this.lastMax.scaleX = this.bar.scaleX;
            } else {
                lastMax2 = this.lastMax;
                scaleX2 = lastMax2.scaleX;
                var9 = (this.lastMax.scaleX < this.bar.scaleX ? 1 : -1);
                lastMax2.scaleX = scaleX2 + s * var9;
            }
        }
    }
}
