// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class CounteredBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [47596, 1428, 38538];

    public var color: Int;

    public function new(from: Entity, bullet: en.Bullet, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        super.initOrigin((bullet.cx + bullet.xr) * 24.0, (bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5);
        this.color = c;
        this.radius = 6.0;
        this.maxDist = (cast Const.value0("ShootRange")) * 1.5 * 24.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "iceArrow");
        var spr3: HSprite = this.spr;
        spr3.scaleX = 1.5;
        spr3.scaleY = 1.5;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var sprColor: h3d.Vector = this.spr.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | color2;
        sprColor.x = (color >> 16 & 255) / 255.0;
        sprColor.y = (color >> 8 & 255) / 255.0;
        sprColor.z = (color & 255) / 255.0;
        sprColor.w = (color >>> 24) / 255.0;
        this.tail = en.BulletTail.Line(this.color, 1.0, cast 1);
        var color3: Int = this.color;
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color3, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.hasSetF("fx", 0.03 * this.cd.baseFps, false)) {
            this._level.fx.counteredBullet((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), this.color);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.CounteredBullet.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, this.color);
    }
}
