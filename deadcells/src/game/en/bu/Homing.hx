// This file has been completely decompiled.
package en.bu;

class Homing extends en.Bullet {
    public static var __eclids: Array<Int> = [19797, 1428, 38538];

    @:s public var target: Entity;
    @:s public var baseSpeed: Float = 0.045;
    @:s public var speed: Float;
    @:s public var ang: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, t: Entity) {
        super(from, atk, 0.0, null, null);
        this.parent = from;
        super.set_team(from._team);
        this.target = t;
        this.ignoreWalls = true;
        this.frict = 1.0;
        this.speed = this.baseSpeed;
        this.radius = 24.0;
        if (this.target == null) {
            this.ang = -(Math.random() * 3.14);
            this.disabled = true;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "smallArrow", cast 1, 0.5, null, null, null, null);
    }

    public override function defaultCanHit(e: Entity): Bool {
        if (super.defaultCanHit(e)) {
            return this.target == null || e == this.target;
        }
        return false;
    }

    public function canHome(): Bool {
        if (!this.disabled && this.target != null && this.target.life > 0 && this.target._targetable) {
            return this.target.canBeHit();
        }
        return false;
    }

    public function onCantHome(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.canHome()) {
            var target2: Entity = this.target;
            var var4: Float = (target2 == null ? 0.0 : Math.atan2((target2.cy + target2.yr) * 24.0 - target2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target2.cx + target2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            this.ang = var4;
        } else {
            this.onCantHome();
        }
        this.dx = Math.cos(this.ang) * this.speed;
        this.dy = Math.sin(this.ang) * this.speed;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Homing.__eclids;
    }
}
