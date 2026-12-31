// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;

class BeholderSpike extends en.Bullet {
    public static var __eclids: Array<Int> = [39940, 1428, 38538];

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float) {
        super(from, atk, ang, 0.5, null);
        this.pierceCount += 999;
        this.switchToMagicOnPierce = false;
        this.radius = 12.0;
        this.maxDist = 2399976.0;
        this.ignoreWalls = true;
        super.initOrigin((from.cx + from.xr) * 24.0, (from.cy + from.yr) * 24.0 - from.hei * 0.5);
        this.colLayer = 16;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxBeholder: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxBeholder);
        super.initSprite(fxBeholder, "fxBeholderBullet", 0.5, 0.5, null, null, null, null);
        this.spr.get_anim().play("fxBeholderBullet", null, null).loop(null);
        this.spr.blendMode = h2d.BlendMode.Add;
        this.spr.get_anim().genSpeed = 2.0;
        var sprColor: h3d.Vector = this.spr.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | 1826069;
        sprColor.x = (color >> 16 & 255) / 255.0;
        sprColor.y = (color >> 8 & 255) / 255.0;
        sprColor.z = (color & 255) / 255.0;
        sprColor.w = (color >>> 24) / 255.0;
        var value2: Null<Float> = cast 1;
        if (value2 == null) {
            value2 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(1826069, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        super.disableOutline();
        this.tail = en.BulletTail.Dots(1826069);
    }

    public override function onStep(): Void {
        super.onStep();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (levelMap.hasCollEq(cx2, cy2, 225, 1)) {
            this.onHitWall();
        }
    }

    public override function onHitWall(): Void {
        super.removeAllLights(false);
        this._level.fx.bulletHit(this.cx * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), super.getTailColor(), this.hitLightIntensity * 0.5);
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BeholderSpike.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 1826069);
    }
}
