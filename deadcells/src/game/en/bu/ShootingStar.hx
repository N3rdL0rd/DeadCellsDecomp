// This file has been completely decompiled.
package en.bu;

class ShootingStar extends en.bu.Homing {
    @:generated public static var __eclids: Array<Int> = [53208, 19797, 1428, 38538];

    public var maxY: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, t: Entity, speed: Null<Float>, maxDist: Null<Float>) {
        super(from, atk, t);
        if (speed != null) {
            this.speed = cast(speed, Float);
        }
        this.radius = 12.0;
        var maxDist2: Float = (maxDist == null ? 99999.0 : cast(maxDist, Float));
        this.maxDist = maxDist2 * 24.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "starfuryMeteor", 0.5, 0.5, null, null, null, null);
        this.spr.get_anim().play("starfuryMeteor", null, null).loop(null);
        this.bulletRotation = -Math.PI / 2.0;
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(16733850, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function doTail(): Void {
        this._level.fx.tailShootingStar(this, 2, 1, 1, 1);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.canHome()) {
            var target: Entity = this.target;
            this.maxY = (target.cy + target.yr) * 24.0 - target.hei * 0.5;
        } else {
            if ((this.cy + this.yr) * 24.0 - this.hei * 0.5 >= this.maxY) {
                this.ignoreWalls = false;
            }
        }
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        this._level.fx.impactShootingStar(this.spr.x, this.spr.y, 30, 16);
    }

    public override function onCantHome(): Void {
        if (!this.destroyed) {
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.ShootingStar.__eclids;
    }

    public override dynamic function onBlock(byEntity: Bool): Void {
    }
}
