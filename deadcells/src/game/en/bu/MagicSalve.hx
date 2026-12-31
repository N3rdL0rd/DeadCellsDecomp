// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MagicSalve extends en.Bullet {
    public static var __eclids: Array<Int> = [18619, 1428, 38538];

    @:s public var colorIn: Int;
    @:s public var colorOut: Int;
    @:s public var hasSound: Bool = true;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, cIn: Int, cOut: Int) {
        super(from, atk, ang, spd, null);
        this.colorIn = cIn;
        this.colorOut = cOut;
        this.radius = 13.200000000000001;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "ballArrow");
        this.sprScaleX = 1.0;
        this.sprScaleY = 0.25;
        this.spr.blendMode = h2d.BlendMode.Add;
        var colorIn: Int = this.colorIn;
        var value: Float = ((colorIn >>> 16 : UInt));
        var value2: Float = value + ((16777215 >>> 16) - value) * 0.7;
        var value3: Float = ((colorIn >>> 8 & 255 : UInt));
        var value4: Float = value3 + ((16777215 >>> 8 & 255) - value3) * 0.7;
        var value5: Float = (colorIn & 255 : UInt);
        var value6: Float = value5 + ((16777215 & 255) - value5) * 0.7;
        var n: Int = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) << 16 | Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) << 8 | Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
        var sprColor: h3d.Vector = this.spr.color;
        var value7: Null<Float> = 1.0;
        if (value7 == null) {
            value7 = 1.0;
        }
        var n2: Int = Std.int(cast(value7, Float) * 255.0) << 24 | n;
        sprColor.x = (n2 >> 16 & 255) / 255.0;
        sprColor.y = (n2 >> 8 & 255) / 255.0;
        sprColor.z = (n2 & 255) / 255.0;
        sprColor.w = (n2 >>> 24) / 255.0;
    }

    public override function doTail(): Void {
        this._level.fx.tailMagicSalve(this, this.colorIn, this.colorOut);
    }

    public override function onTouchValidTarget(e: Entity): Void {
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var d: Float = 8.0 + Math.random() * 4.0;
        this._level.fx.electricHit((e.cx + e.xr) * 24.0 + Math.cos(a) * d, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.sin(a) * d, this.colorIn);
        super.onTouchValidTarget(e);
    }

    public override function playBlockSound(): Void {
        if (this.hasSound) {
            var lAudio: LevelAudio = this._level.lAudio;
            var loader = hxd.Res.get_loader();
            lAudio.playEventAt(loader.loadCache("sfx/env/magic_arrow_hit.wav", hxd.res.Sound), (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MagicSalve.__eclids;
    }
}
