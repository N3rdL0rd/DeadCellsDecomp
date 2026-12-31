// This file has been completely decompiled.
package en.bu;

import libs.heaps.slib.HSprite;

class HomingBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [7948, 1428, 38538];

    @:s public var target: Entity;
    @:s public var speed: Float;
    @:s public var ang: Float;

    public function new(from: Entity, target: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float = 1.0, spriteName: String = "smallArrow", lifeDuration: Float) {
        super(from, atk, ang, 0.0, spriteName);
        this.target = target;
        this.speed = spd;
        this.ang = ang;
        this.hasGravity = false;
        this.maxDist = 99999.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(700448768, lifeDuration * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.disabled || this.target == null || this.target.life <= 0) {
            return;
        }
        var curAng: Float = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
        var target: Entity = this.target;
        var targetAng: Float = (target == null ? 0.0 : Math.atan2((target.cy + target.yr) * 24.0 - target.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (target.cx + target.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        var diffAng: Float = this.normalizeAngle(targetAng - curAng);
        var value: Float = -Math.PI;
        var pi: Float = Math.PI;
        var value2: Float;
        if (diffAng < value) {
            value2 = value;
        } else {
            if (pi < diffAng) {
                value2 = pi;
            } else {
                value2 = diffAng;
            }
        }
        this.ang = curAng + value2;
        this.dx += Math.cos(this.ang) * this.speed * 0.05;
        this.dy += Math.sin(this.ang) * this.speed * 0.05;
        var totalSpeed: Float = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
        if (this.speed < totalSpeed) {
            this.dx *= this.speed / totalSpeed;
            this.dy *= this.speed / totalSpeed;
        }
    }

    public override function setSpriteTransform(): Void {
        if (this.spr == null) {
            return;
        }
        var spr: HSprite = this.spr;
        var value: Float = (this.dir > 0 ? Math.atan2(this.dy, this.dx) : Math.atan2(this.dy, this.dx) + Math.PI);
        spr.rotation = value + this.bulletRotation;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "life") {
            super.vanish();
        }
    }

    public function normalizeAngle(ang: Float): Float {
        if (Math.PI < ang) {
            return ang - 2.0 * Math.PI;
        }
        if (-Math.PI >= ang) {
            return ang + 2.0 * Math.PI;
        }
        return ang;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.HomingBullet.__eclids;
    }
}
