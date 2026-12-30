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
        var spr2: HSprite = this.spr;
                spr2.set(null, "ballArrow");
        this.sprScaleX = 1.0;
        this.sprScaleY = 0.25;
        this.spr.blendMode = h2d.BlendMode.Add;
        var colorIn2: Int = this.colorIn;
        var var107: Float = ((colorIn2 >>> 16 : UInt));
        var var31: Float = var107 + ((16777215 >>> 16) - var107) * 0.7;
        var var117: Float = ((colorIn2 >>> 8 & 255 : UInt));
        var var125: Float = var117 + ((16777215 >>> 8 & 255) - var117) * 0.7;
        var var128: Float = (colorIn2 & 255 : UInt);
        var var134: Float = var128 + ((16777215 & 255) - var128) * 0.7;
        var var157: Int = Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) << 16 | Std.int((var125 > 0.0 ? var125 + 0.5 : (var125 < 0.0 ? var125 - 0.5 : 0.0))) << 8 | Std.int((var134 > 0.0 ? var134 + 0.5 : (var134 < 0.0 ? var134 - 0.5 : 0.0)));
        var sprColor: h3d.Vector = this.spr.color;
        var var40: Null<Float> = 1.0;
        if (var40 == null) {
            var40 = 1.0;
        }
        var var166: Int = Std.int(cast(var40, Float) * 255.0) << 24 | var157;
        sprColor.x = (var166 >> 16 & 255) / 255.0;
        sprColor.y = (var166 >> 8 & 255) / 255.0;
        sprColor.z = (var166 & 255) / 255.0;
        sprColor.w = (var166 >>> 24) / 255.0;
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
            var lAudio2: LevelAudio = this._level.lAudio;
            var loader = hxd.Res.get_loader();
            lAudio2.playEventAt(loader.loadCache("sfx/env/magic_arrow_hit.wav", hxd.res.Sound), (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MagicSalve.__eclids;
    }

}
