// This file has been completely decompiled.
package ui;

import libs.heaps.slib.SpriteLib;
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
        {
        var outline2: HSpriteBE = this.outline;
        var lineCol: Int = this.lineCol;
        var rtChannelWeight26: Float = 1.0;
        var red: Float = (((16777215 : UInt) >>> 16) : UInt);
        outline2.r = libs.MLib.round(red + (((lineCol >>> 16) : UInt) - red) * rtChannelWeight26) / 255.0;
        var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        outline2.g = libs.MLib.round(green + (((lineCol >>> 8 & 255) : UInt) - green) * rtChannelWeight26) / 255.0;
        var blue: Float = (((16777215 : UInt) & 255) : UInt);
        outline2.b = libs.MLib.round(blue + (((lineCol & 255) : UInt) - blue) * rtChannelWeight26) / 255.0;
        }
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
        {
        var bg2: HSpriteBE = this.bg;
        var colR: Int = col >> 16 & 255;
        var colG: Int = col >> 8 & 255;
        var colB: Int = col & 255;
        var value4: Float = colR / 255.0;
        var value5: Float = colG / 255.0;
        var value6: Float = colB / 255.0;
        var value7: Float;
        if (value5 >= value4 && value6 >= value4) {
            value7 = value4;
        } else {
            if (value6 >= value5) {
                value7 = value5;
            } else {
                value7 = value6;
            }
        }
        var value8: Float;
        if (value4 >= value5 && value4 >= value6) {
            value8 = value4;
        } else {
            if (value5 >= value6) {
                value8 = value5;
            } else {
                value8 = value6;
            }
        }
        var diff: Float = value8 - value7;
        var value10: Float = 0.0;
        var value11: Float = 0.0;
        if (diff != 0.0) {
            value11 = diff / value8;
            var value12: Float = ((value8 - value4) / 6.0 + diff / 2.0) / diff;
            var value13: Float = ((value8 - value5) / 6.0 + diff / 2.0) / diff;
            var value14: Float = ((value8 - value6) / 6.0 + diff / 2.0) / diff;
            if (value4 == value8) {
                value10 = value14 - value13;
            } else {
                if (value5 == value8) {
                    value10 = 0.3333333333333333 + value12 - value14;
                } else {
                    if (value6 == value8) {
                        value10 = 0.6666666666666666 + value13 - value12;
                    }
                }
            }
            if (value10 < 0.0) {
                value10 += 1.0;
            }
            if (value10 > 1.0) {
                value10 -= 1.0;
            }
        }
        var bright: Float = 0.0;
        bright = 0.3;
        var n: Int = 0;
        var n2: Int = 0;
        var n3: Int = 0;
        if (value11 == 0.0) {
            n = n2 = n3 = Math.round(bright * 255.0);
        } else {
            var value15: Float = value10 * 6.0;
            var value16: Int = Math.floor(value15);
            var bright3: Float = bright * (1.0 - value11);
            var bright4: Float = bright * (1.0 - value11 * (value15 - value16));
            var bright5: Float = bright * (1.0 - value11 * (1.0 - (value15 - value16)));
            var bright2: Float = 0.0;
            var bright6: Float = 0.0;
            var bright7: Float = 0.0;
            if (value16 == 0 || value16 == 6) {
                bright2 = bright;
                bright6 = bright5;
                bright7 = bright3;
            } else if (value16 == 1) {
                bright2 = bright4;
                bright6 = bright;
                bright7 = bright3;
            } else if (value16 == 2) {
                bright2 = bright3;
                bright6 = bright;
                bright7 = bright5;
            } else if (value16 == 3) {
                bright2 = bright3;
                bright6 = bright4;
                bright7 = bright;
            } else if (value16 == 4) {
                bright2 = bright5;
                bright6 = bright3;
                bright7 = bright;
            } else {
                bright2 = bright;
                bright6 = bright3;
                bright7 = bright4;
            }
            n = Math.round(bright2 * 255.0);
            n2 = Math.round(bright6 * 255.0);
            n3 = Math.round(bright7 * 255.0);
        }
        var color: Int = n << 16 | n2 << 8 | n3;
        var rtChannelWeight150: Float = 1.0;
        var red: Float = (((16777215 : UInt) >>> 16) : UInt);
        bg2.r = libs.MLib.round(red + (((color >>> 16) : UInt) - red) * rtChannelWeight150) / 255.0;
        var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        bg2.g = libs.MLib.round(green + (((color >>> 8 & 255) : UInt) - green) * rtChannelWeight150) / 255.0;
        var blue: Float = (((16777215 : UInt) & 255) : UInt);
        bg2.b = libs.MLib.round(blue + (((color & 255) : UInt) - blue) * rtChannelWeight150) / 255.0;
        }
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
        {
        var lastMax2: HSpriteBE = this.lastMax;
        var rtChannelWeight174: Float = 1.0;
        var red: Float = (((16777215 : UInt) >>> 16) : UInt);
        lastMax2.r = libs.MLib.round(red + ((((16777215 : UInt) >>> 16) : UInt) - red) * rtChannelWeight174) / 255.0;
        var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        lastMax2.g = libs.MLib.round(green + ((((16777215 : UInt) >>> 8 & 255) : UInt) - green) * rtChannelWeight174) / 255.0;
        var blue: Float = (((16777215 : UInt) & 255) : UInt);
        lastMax2.b = libs.MLib.round(blue + ((((16777215 : UInt) & 255) : UInt) - blue) * rtChannelWeight174) / 255.0;
        }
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
        {
        var bar2: HSpriteBE = this.bar;
        var rtChannelWeight198: Float = 1.0;
        var red: Float = (((16777215 : UInt) >>> 16) : UInt);
        bar2.r = libs.MLib.round(red + (((col >>> 16) : UInt) - red) * rtChannelWeight198) / 255.0;
        var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        bar2.g = libs.MLib.round(green + (((col >>> 8 & 255) : UInt) - green) * rtChannelWeight198) / 255.0;
        var blue: Float = (((16777215 : UInt) & 255) : UInt);
        bar2.b = libs.MLib.round(blue + (((col & 255) : UInt) - blue) * rtChannelWeight198) / 255.0;
        }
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
        var value31: Float = (this.wid - this.padding * 2) / (this.lines.length + 1);
        var n5: Int = 1;
        for (line in this.lines) {
            line.x = this.x + this.padding + value31 * n5;
            line.y = this.y;
            n5++;
        }
    }

    public function init(max: Float, subBarSize: Null<Int> = -1): Void {
		this.max = max;
		for (e in this.lines)
			e.remove();
		this.lines = ([] : Array<HSpriteBE>);
		if (cast(subBarSize, Int) > 0) {
			var value: Float = max / cast(subBarSize, Int);
			var n2: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))) - 1;
			var n: Int = (n2 > 4 ? 4 : n2);
			if (n <= 0)
				return;
			for (i in 0...n) {
				var assetsGameElements: SpriteLib = Assets.gameElements;
				var sb2: HSpriteBatch = this.sb;
				if (sb2.tile.isDisposed() && assetsGameElements.pages.length == 1)
					sb2.tile.setTexture(assetsGameElements.pages[0].innerTex);
				var e: HSpriteBE = new HSpriteBE(sb2, assetsGameElements, "white", 0);
				var p: SpritePivot = e.pivot;
				p.centerFactorX = 0.0;
				p.centerFactorY = 0.0;
				p.usingFactor = true;
				p.isUndefined = false;
				e.updateTile();
				var c: Int = this.lineCol;
				var t: Float = 1.0;
				var v1: Float = ((16777215 : UInt) >>> 16 : Float);
				var v2: Float = ((c >>> 16 : UInt) : Float);
				var v3: Float = v1 + (v2 - v1) * t;
				e.r = Std.int((v3 > 0.0 ? v3 + 0.5 : (v3 < 0.0 ? v3 - 0.5 : 0.0))) / 255.0;
				var v4: Float = (((16777215 : UInt) >>> 8) & 255 : Float);
				var v5: Float = ((c >>> 8 & 255 : UInt) : Float);
				var v6: Float = v4 + (v5 - v4) * t;
				e.g = Std.int((v6 > 0.0 ? v6 + 0.5 : (v6 < 0.0 ? v6 - 0.5 : 0.0))) / 255.0;
				var v7: Float = ((16777215 : UInt) & 255 : Float);
				var v8: Float = ((c & 255 : UInt) : Float);
				var v9: Float = v7 + (v8 - v7) * t;
				e.b = Std.int((v9 > 0.0 ? v9 + 0.5 : (v9 < 0.0 ? v9 - 0.5 : 0.0))) / 255.0;
				e.scaleX = 1.0 / e.t.width;
				e.scaleY = (this.hei : Float) / e.t.height;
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
        if (this.lastPause > 0.0) {
            this.lastPause -= dt;
        }
        if (this.lastPause <= 0.0) {
            var s: Float = 0.08 * dt;
            var diff: Float = this.lastMax.scaleX - this.bar.scaleX;
            if (s >= (diff < 0.0 ? -diff : diff)) {
                this.lastMax.scaleX = this.bar.scaleX;
            } else {
                this.lastMax.scaleX = this.lastMax.scaleX + s * (this.lastMax.scaleX < this.bar.scaleX ? 1 : -1);
            }
        }
    }
}
