// This file has been completely decompiled.
package en.bu;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DookuBFireBall extends en.Bullet {
    public static var __eclids: Array<Int> = [41283, 1428, 38538];

    @:s public var color: Int;
    @:s public var speed: Float;
    public var btween: Tween;
    public var tweenVal: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, c: Int) {
        super(from, atk, ang, spd, null);
        this.color = c;
        this.radius = 12.0;
        this.maxDist = 840.0;
        this.speed = spd;
        this.tail = en.BulletTail.Line(16737860, 1.0, null);
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku), "dookuMiniFireBall", 0.5, 0.5, null, true, null, null);
        this.spr.get_anim().play("dookuMiniFireBall", null, null).loop(null);
        this.btween = this.tw.create_(
            function(): Dynamic { return this.tweenVal; },
            function(value: Dynamic): Void { this.tweenVal = cast(value, Float); },
            0.6, 1.0, null, 70.0
        );
        super.disableOutline();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.sprScaleX = this.sprScaleY = this.tweenVal;
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.btween != null) {
            this.btween.endWithoutCallbacks();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuBFireBall.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35390) : Array<en.inter.FloatingPlatform>)) {
            if (e.cy + e.offsetY == this.cy && this.cx >= e.cx + e.offsetX && e.cx + e.offsetX + e.cwid >= this.cx) {
                e.addForce(this.speed);
            }
        }
        this._level.fx.dispShockWave((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * this.speed, null, null);
        this._level.fx.magicBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.color);
        this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0 * this.speed, this.color);
    }
}
