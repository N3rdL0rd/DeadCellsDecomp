// This file has been completely decompiled.
package en.bu;
class LaserGlaiveBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [46795, 1428, 38538];

    @:s public var hitEntities: Array<Entity>;
    @:s public var bounceCount: Int = 0;
    @:s public var speed: Float;
    @:s public var bounceDmgMul: Float;
    @:s public var critBounce: Int;
    public var currentHitFrame: Int;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, speed: Float, bounceDmgMul: Float, critBounce: Int, pierceCount: Int) {
        super(from, atk, ang, speed, null);
        this.switchToMagicOnPierce = false;
        this.pierceCount += pierceCount;
        this.speed = speed;
        this.bounceDmgMul = bounceDmgMul;
        this.critBounce = critBounce;
        this.hitEntities = ([] : Array<Entity>);
        this.hitFrequency = 0.15;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "laserGlaive", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.bulletRotation += 0.4 * this.dir * super.get_tmod();
    }

    public override function onTouch(e: Entity): Void {
        if (this.currentHitFrame == hxd.Timer.frameCount) {
            return;
        }
        super.onTouch(e);
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        this.currentHitFrame = hxd.Timer.frameCount;
        if (this.atk.isSuccess()) {
            this._level.fx.playWeaponFx(e, "fxAtkALaserGlaive_hit", 1.0, null, null, null);
            if (this.pierceCount > 0) {
                this.hitEntities.remove(e);
                this.hitEntities.push(e);
                this.bounce();
                this.ignoreWalls = true;
            } else {
                super.destroy();
            }
        }
    }

    public override function onCooldownEnd(cooldownName: String, subIndex: Int): Void {
        if (cooldownName == "laserGlaiveFreeze") {
            this.isFreeze = false;
        }
    }

    public function bounce(): Void {
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.removeIf(function(e: Entity): Bool {
            var entity: Entity;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.inter.HiddenBlock)) {
                var h: Array<Entity> = this.hitEntities;
                entity = h[h.length - 1];
            } else {
                return true;
            }
            return e == entity;
        });
        th.filterByDistance(this.maxDist * 0.041666666666666664, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, (null : Null<Int>));
        th.importantMob(2.0);
        th.is(en.Mob, cast 10);
        for (ent in this.hitEntities) {
            th.scoreOne(ent, -1000.0);
        }
        var t: Entity = th.getBest();
        if (t == null) {
            super.destroy();
            return;
        }
        var ang: Float = (t == null ? 0.0 : Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (t.cx + t.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        super.initOrigin((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.dx = Math.cos(ang) * 0.9 * this.speed;
        this.dy = Math.sin(ang) * 0.9 * this.speed;
        this.bounceCount++;
        if (this.bounceCount == this.critBounce) {
            this.atk.addTag(2);
        } else {
            if (this.bounceCount >= this.critBounce + 1) {
                var atk: tool.atk.AttackData;
                atk = this.atk;
                atk.critMul *= this.bounceDmgMul;
            }
        }
        this.isFreeze = true;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("laserGlaiveFreeze", 3.0, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.LaserGlaiveBullet.__eclids;
    }
}
