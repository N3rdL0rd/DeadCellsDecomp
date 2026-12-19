// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class CounteredBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [47596, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.CounteredBullet);

    public var color: Int;

    public function new(from: Entity, bullet: en.Bullet, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        super.initOrigin((bullet.cx + bullet.xr) * 24.0, (bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5);
        this.color = c;
        this.radius = 6.0;
        this.maxDist = (cast 11) * 1.5 * 24.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "iceArrow");
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleX = 1.5;
        spr3.posChanged = true;
        spr3.scaleY = 1.5;
        this.spr.blendMode = h2d.BlendMode.Add;
        var color2: Int = this.color;
        var sprColor: h3d.Vector = this.spr.color;
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var var114: Int = Std.int(cast(var32, Float) * 255.0) << 24 | color2;
        sprColor.x = (var114 >> 16 & 255) / 255.0;
        sprColor.y = (var114 >> 8 & 255) / 255.0;
        sprColor.z = (var114 & 255) / 255.0;
        sprColor.w = (var114 >>> 24) / 255.0;
        this.tail = en.BulletTail.Line(this.color, 1.0, cast 1);
        var color3: Int = this.color;
        var var146: Null<Float> = cast 2;
        if (var146 == null) {
            var146 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(color3, 1.2 * cast(var146, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(423624704, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.counteredBullet((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), this.color);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.CounteredBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.CounteredBullet.__clid;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, this.color);
    }
}
