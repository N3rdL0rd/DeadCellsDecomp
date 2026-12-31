// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class SonicBolt extends en.Bullet {
    public static var __eclids: Array<Int> = [11041, 1428, 38538];

    @:s public var hasLight: Bool = true;
    @:s public var shouldCrit: Bool = false;
    public var color: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int, hasLight: Bool) {
        super(from, atk, ang, spd, null);
        this.hasLight = hasLight;
        this.color = c;
        this.radius = 6.0;
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "magicMissile");
        this.sprScaleX = 1.0;
        this.sprScaleY = 2.0;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var red: Float = ((color2 >>> 16 : UInt));
        var mixedRed: Float = red + ((16777215 >>> 16) - red) * 0.7;
        var green: Float = ((color2 >>> 8 & 255 : UInt));
        var mixedGreen: Float = green + ((16777215 >>> 8 & 255) - green) * 0.7;
        var blue: Float = (color2 & 255 : UInt);
        var mixedBlue: Float = blue + ((16777215 & 255) - blue) * 0.7;
        var color: Int = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0)));
        var sprColor: h3d.Vector = this.spr.color;
        var value7: Null<Float> = 1.0;
        if (value7 == null) {
            value7 = 1.0;
        }
        var color3: Int = Std.int(cast(value7, Float) * 255.0) << 24 | color;
        sprColor.x = (color3 >> 16 & 255) / 255.0;
        sprColor.y = (color3 >> 8 & 255) / 255.0;
        sprColor.z = (color3 & 255) / 255.0;
        sprColor.w = (color3 >>> 24) / 255.0;
        if (this.hasLight) {
            var color3: Int = this.color;
            var value8: Null<Float> = cast 2;
            if (value8 == null) {
                value8 = 1.0;
            }
            super.removeAllLights(true);
            super.createLight(color3, 1.2 * cast(value8, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        }
    }

    public override function doTail(): Void {
        this._level.fx.tailSonicBolt(this, this.color, 7628484);
    }

    public override function playBlockSound(): Void {
        var lAudio: LevelAudio = this._level.lAudio;
        lAudio.playEventAt(hxd.Res.sfx.env.magic_arrow_hit, this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.SonicBolt.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.bulletHitWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
    }

    public override dynamic function beforeHit(e: Entity, atk: tool.atk.AttackData): Void {
        if (this.shouldCrit) {
            atk.addTag(2);
        } else {
            this.shouldCrit = true;
        }
    }
}
