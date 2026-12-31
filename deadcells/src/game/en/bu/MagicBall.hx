// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MagicBall extends en.Bullet {
    public static var __eclids: Array<Int> = [14325, 1428, 38538];

    @:s public var color: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        this.color = c;
        this.radius = 6.0;
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "nucleus");
        this.sprScaleX = this.sprScaleY = 0.7;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var sprColor: h3d.Vector = this.spr.color;
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var var109: Int = Std.int(cast(var32, Float) * 255.0) << 24 | color2;
        sprColor.x = (var109 >> 16 & 255) / 255.0;
        sprColor.y = (var109 >> 8 & 255) / 255.0;
        sprColor.z = (var109 & 255) / 255.0;
        sprColor.w = (var109 >>> 24) / 255.0;
        var color3: Int = this.color;
        var var136: Null<Float> = cast 2;
        if (var136 == null) {
            var136 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color3, 1.2 * cast(var136, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function vanish(): Void {
        this._level.fx.magicBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(423624704, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.magicBallElectric(this, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), this.color, 12847369);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.MagicBall.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, this.color);
    }
}
