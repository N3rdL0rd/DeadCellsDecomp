// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.HSprite;

class AnchorAmmo extends Entity {
    @:generated public static var __eclids: Array<Int> = [5181, 38538];

    @:s public var dr: Float = 0.0;
    @:s public var ang: Float = 0.0;
    @:s public var shakeRotSpd: Float = 0.07;
    @:s public var baseAng: Float;
    @:s public var snapOff: { var dir: Int; var ox: Float; var oy: Float; };
    @:s public var stuckInWall: Bool = false;
    public var fromMob: en.mob.AnchorGuy;
    public var glowInnerColor: Int;
    public var glowOuterColor: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, from: Entity, innerColor: Int, outerColor: Int) {
        super(lvl, x, y);
        super.cancelVelocities();
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.isAlwaysUpdated = true;
        this.fromMob = (cast from : en.mob.AnchorGuy);
        if (this.fromMob == null) {
            super.destroy();
            return;
        }
        this.fromMob.anchorAmmo = this;
        this.fromMob.anchorBullet = null;
        this.glowInnerColor = innerColor;
        this.glowOuterColor = outerColor;
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "AnchorWeapon", (Const.DP_ROOM_FRONT : Float), null, null, null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = this.ang;
        super.setGlowColor(this.glowInnerColor, this.glowOuterColor, null, null);
    }

    public function stickInWall(b: en.Bullet): Void {
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        super.disableAllPhysics();
        super.cancelVelocities();
        this.baseAng = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var tries: Int = 72;
        while (true) {
            var tries2: Int = tries;
            tries--;
            var hasColl: Bool;
            if (tries2 > 0) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (!hasColl) {
                break;
            }
            this.xr += Math.cos(this.baseAng + 3.14) * 0.1;
            this.yr += Math.sin(this.baseAng + 3.14) * 0.1;
            while (this.xr > 1.0) {
                this.cx++;
                this.xr -= 1.0;
            }
            while (this.xr < 0.0) {
                this.cx--;
                this.xr += 1.0;
            }
            while (this.yr > 1.0) {
                this.cy++;
                this.yr -= 1.0;
            }
            while (this.yr < 0.0) {
                this.cy--;
                this.yr += 1.0;
            }
        }
        if (tries <= 0) {
            super.setPosCase(b.lastStablePt.cx, b.lastStablePt.cy, null, null);
        }
        this.xr += Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.yr += Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.stuckInWall = true;
    }

    public override function onTouchGround(): Void {
        if (this.hasGravity) {
            var ang: Float = this.ang;
            while (ang < -3.141592653589793) {
                ang += 6.283185307179586;
            }
            while (ang > 3.141592653589793) {
                ang -= 6.283185307179586;
            }
            var value: Float = 0.0;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            var value2: Float = ang - value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var horiz: Float = ((value2 < 0.0 ? -value2 : value2) <= 1.57 ? 0.0 : 3.14);
            this.dr *= 0.7;
            this.dy = 0.0;
            this.dr = 0.0;
            this.ang = horiz + Math.random() * 0.05 * (Std.random(2) * 2 - 1);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1889533952);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        if (!this.hasGravity) {
            var ang2: Float = this.ang;
            var baseAng: Float = this.baseAng;
            while (baseAng < -3.141592653589793) {
                baseAng += 6.283185307179586;
            }
            while (baseAng > 3.141592653589793) {
                baseAng -= 6.283185307179586;
            }
            var ang: Float = ang2;
            while (ang < -3.141592653589793) {
                ang += 6.283185307179586;
            }
            while (ang > 3.141592653589793) {
                ang -= 6.283185307179586;
            }
            var value: Float = baseAng - ang;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            if (value > 0.1) {
                this.dr += this.shakeRotSpd * super.get_tmod();
            }
            var ang3: Float = this.ang;
            var baseAng2: Float = this.baseAng;
            while (baseAng2 < -3.141592653589793) {
                baseAng2 += 6.283185307179586;
            }
            while (baseAng2 > 3.141592653589793) {
                baseAng2 -= 6.283185307179586;
            }
            var ang4: Float = ang3;
            while (ang4 < -3.141592653589793) {
                ang4 += 6.283185307179586;
            }
            while (ang4 > 3.141592653589793) {
                ang4 -= 6.283185307179586;
            }
            var value2: Float = baseAng2 - ang4;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            if (value2 < -0.1) {
                this.dr -= this.shakeRotSpd * super.get_tmod();
            }
            this.shakeRotSpd *= Math.pow(0.94, super.get_tmod());
            this.dr *= Math.pow(0.93, super.get_tmod());
        }
        this.ang += this.dr * super.get_tmod();
        this.dr *= Math.pow(0.98, super.get_tmod());
        var spr3: HSprite = this.spr;
        spr3.rotation = this.ang;
        if (this.fromMob == null) {
            super.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.destroyed) {
            return;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.AnchorAmmo.__eclids;
    }
}
