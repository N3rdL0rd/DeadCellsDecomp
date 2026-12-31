// This file has been completely decompiled.
package en.bu;
class HomingSoul extends en.Bullet {
    public static var __eclids: Array<Int> = [3370, 1428, 38538];

    @:s public var target: Entity;
    @:s public var speed: Float;
    @:s public var ang: Float;

    public function new(from: Entity, atk: tool.atk.AttackData, target: Entity, ang: Float, baseSpeed: Float, lifeDuration: Float) {
        super(from, atk, 0.0, null, null);
        this.parent = from;
        super.set_team(from._team);
        this.target = target;
        this.speed = baseSpeed;
        this.ang = ang;
        this.frict = 0.95;
        this.radius = 7.199999999999999;
        this.hasGravity = false;
        this.hitFrequency = 0.1;
        this.ignoreWalls = true;
        this.maxDist = 99999.0;
        super.initOrigin(from.get_shootX(), from.get_shootY());
        this.dx = Math.cos(ang) * this.speed;
        this.dy = Math.sin(ang) * this.speed;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(700448768, lifeDuration * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.FxDeath), "FXAmesChercheuse", 0.5, 0.5, Const.DP_FOREGROUND, false, null, null);
        this.spr.get_anim().play("FXAmesChercheuse", null, null).loop(null);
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
        var value: Float = -2.0 * Math.PI / 3.0;
        var value2: Float = 2.0 * Math.PI / 3.0;
        var value3: Float;
        if (diffAng < value) {
            value3 = value;
        } else {
            if (value2 < diffAng) {
                value3 = value2;
            } else {
                value3 = diffAng;
            }
        }
        this.ang = curAng + value3;
        this.dx += Math.cos(this.ang) * this.speed * 0.12;
        this.dy += Math.sin(this.ang) * this.speed * 0.12;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "life") {
            this.vanish();
        }
    }

    public override function vanish(): Void {
        this._level.fx.electricHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 44799);
        super.vanish();
    }

    public override function onTouchValidTarget(e: Entity): Void {
        var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
        var d: Float = 8.0 + Math.random() * 4.0;
        this._level.fx.electricHit((e.cx + e.xr) * 24.0 + Math.cos(a) * d, (e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.sin(a) * d, 44799);
        super.onTouchValidTarget(e);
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
        return en.bu.HomingSoul.__eclids;
    }

    public override dynamic function onBlock(byEntity: Bool): Void {
    }
}
