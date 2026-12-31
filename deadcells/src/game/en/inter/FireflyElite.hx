// This file has been completely decompiled.
package en.inter;

import tool.skill.OldSkill;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class FireflyElite extends en.Interactive {
    public static function getFromOwner(e: Entity): en.inter.FireflyElite {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var var9: Array<en.inter.FireflyElite> = pr.Level.inlineL41(e._level.entitiesByClass, 776);
        for (se in var9) {
            if (se.life > 0 && !se.destroyed && se.parent == e) {
                return se;
            }
        }
        return null;
    }

    public static var __eclids: Array<Int> = [776, 47977, 38538];

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;
    @:s public var skillInf: CdbRow<Rows.MobSkillRow2>;
    @:s public var parentMob: en.Mob;
    public var shoot: OldSkill;
    @:s public var canShoot: Bool = true;
    @:s public var shootAng: Float = 0.0;
    @:s public var shootCount: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, m: en.Mob, inf: Rows.MobSkillRow) {
        super(lvl, x, y);
        this.skillInf = inf;
        this.parent = m;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        this.frict = cast(this.skillInf.props.frict, Float);
        this.onScreenPadding = 200;
        super.disableAllPhysics();
        this.parentMob = m;
        super.set_team(this._level.teamMob);
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        this.isAlwaysUpdated = true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        this.shoot.setTimers(this.skillInf.charge, this.skillInf.coolDown, null);
        this.shoot.dynOnChargeStart = function() {
        var var4: Float;
        this.cancelVelocities();
        var parentMobATarget: Entity = this.parentMob.aTarget;
        if (parentMobATarget == null) {
            var4 = 0.0;
        } else {
            var4 = Math.atan2((parentMobATarget.cy + parentMobATarget.yr) * 24.0 - parentMobATarget.hei * 0.5 - this.get_shootY(), (parentMobATarget.cx + parentMobATarget.xr) * 24.0 - this.get_shootX());
        }
        this.shootAng = var4;
        var t: Float = this.skillInf.charge;
        this._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), t, 15176728);
        this._level.fx.linePreviewFaded(this.get_shootX(), this.get_shootY(), this.shootAng, (cast 11) * 24.0, t, 15418388, null);
    };
        this.shoot.dynOnExecute = function(_arg: Float) {
        this.shootCount = cast(this.skillInf.props.count, Int);
        this.canShoot = true;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var var31: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.x = var31;
        var spr4: HSprite = this.spr;
        var var43: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
        spr4.y = var43;
        if (!this.cd._hasSetF(1176502272, 0.03 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            fx2.subTeleporter(((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.color);
        }
    }

    public override function fixedUpdate(): Void {
        var var55: Float;
        var var57: Float;
        var a: Float;
        var var335: Bool;
        var var371: Float;
        var var373: Float;
        var var405: Bool;
        super.fixedUpdate();
        this._level.fx.markerFreeDot(this.get_shootX(), this.get_shootY(), 2415519, 0.06);
        var parent2: Entity = this.parent;
        if (!(parent2.life > 0 && !parent2.destroyed && this.parentMob.aTarget != null)) {
            super.destroy();
            return;
        } else {
            var parentMob2: en.Mob = this.parentMob;
            var parentMobATarget3: Entity = this.parentMob.aTarget;
            if (parentMobATarget3 == null) {
                var55 = 99999.0;
            } else {
                if (parentMobATarget3 == null) {
                    var57 = 99999.0;
                } else {
                    var var64: Float = parentMob2.cx + parentMob2.xr - (parentMobATarget3.cx + parentMobATarget3.xr);
                    var roundtripScale:Float = 0.020833333333333332;
                    var var77: Float = parentMob2.cy + parentMob2.yr - roundtripScale * parentMob2.hei - (parentMobATarget3.cy + parentMobATarget3.yr - roundtripScale * parentMobATarget3.hei);
                    var57 = var64 * var64 + var77 * var77;
                }
                var55 = Math.sqrt(var57);
            }
        }
        var ownerAtRange: Bool = var55 <= cast(this.skillInf.props.range, Int);
        if (!ownerAtRange) {
            this.shootCount = 0;
        }
        if (this.shootCount > 0 && !this.cd._hasSetF(-2044723200, cast(this.skillInf.props.tick, Float) * this.cd.baseFps, false)) {
            this._level.fx.shootFromAir(this.get_shootX(), this.get_shootY(), 15418388);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.skillInf.power, null);
            var b: en.bu.MagicMissile = new en.bu.MagicMissile(this, atk, this.shootAng, 0.7, 15418388, true);
            b.init();
            b.setDepth(Const.DP_FOREGROUND);
            b.maxDist = (cast 11) * 1.5 * 24.0;
            b.onScreenPadding = 150;
            b.ignoreWalls = true;
            this.shootCount--;
            if (this.parentMob != null && this.parentMob.aTarget != null) {
                this.shootAng += {
                                var parentMobATarget4: Entity = this.parentMob.aTarget;
                var var145: Float = (parentMobATarget4 == null ? 0.0 : Math.atan2((parentMobATarget4.cy + parentMobATarget4.yr) * 24.0 - parentMobATarget4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parentMobATarget4.cx + parentMobATarget4.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                var shootAng3: Float = this.shootAng;
                var var181: Float = var145;
                while (var181 < -3.141592653589793) {
                    var181 += 6.283185307179586;
                }
                while (var181 > 3.141592653589793) {
                    var181 -= 6.283185307179586;
                }
                var var189: Float = shootAng3;
                while (var189 < -3.141592653589793) {
                    var189 += 6.283185307179586;
                }
                while (var189 > 3.141592653589793) {
                    var189 -= 6.283185307179586;
                }
                var var196: Float = var181 - var189;
                while (var196 < -3.141592653589793) {
                    var196 += 6.283185307179586;
                }
                while (var196 > 3.141592653589793) {
                    var196 -= 6.283185307179586;
                }
                var196 < -0.1 ? -0.1 : (var196 > 0.1 ? 0.1 : var196);
                };
            }
        }
        if (this.shootCount <= 0) {
            if (ownerAtRange) {
                var parentMob3: en.Mob = this.parentMob;
                var parentMobATarget5: Entity = this.parentMob.aTarget;
                var var209: Int = (parentMobATarget5 == null ? parentMob3.dir : ((parentMob3.cx + parentMob3.xr) * 24.0 > (parentMobATarget5.cx + parentMobATarget5.xr) * 24.0 ? -1 : 1));
                a = -1.57 - var209 * 0.7;
                var d: Float = cast(this.skillInf.props.distance, Float) * 24.0;
                var parentMobATarget: Entity = this.parentMob.aTarget;
                this.tx = (parentMobATarget.cx + parentMobATarget.xr) * 24.0 + Math.cos(a) * d;
                var parentMobATarget2: Entity = this.parentMob.aTarget;
                this.ty = (parentMobATarget2.cy + parentMobATarget2.yr) * 24.0 - parentMobATarget2.hei * 0.5 + Math.sin(a) * d;
            } else {
                this.tx = this.parent.get_headX();
                this.ty = this.parent.get_headY() - 20.0;
            }
        }
        if (this.shootCount <= 0 && !(0.0 < this.shoot.chargeF)) {
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var var271: Float = (this.cx + this.xr) * 24.0;
            var var281: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var271 - tx2) * (var271 - tx2) + (var281 - ty2) * (var281 - ty2)) >= 20.0) {
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * cast(this.skillInf.props.speed, Float);
                this.dy += Math.sin(a) * cast(this.skillInf.props.speed, Float);
            } else {
                var var325: Float = this.dx + this.bdx;
                if (!((var325 < 0.0 ? -var325 : var325) >= 0.02)) {
                    var var331: Float = this.dy + this.bdy;
                    var335 = (var331 < 0.0 ? -var331 : var331) >= 0.02;
                } else {
                    var335 = true;
                }
                if (var335) {
                    this.dx *= 0.6;
                    this.dy *= 0.6;
                }
            }
            var tx3: Float = this.tx;
            var ty3: Float = this.ty;
            var var349: Float = (this.cx + this.xr) * 24.0;
            var var359: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var349 - tx3) * (var349 - tx3) + (var359 - ty3) * (var359 - ty3)) <= 40.0 && ownerAtRange) {
                var parentMobATarget6: Entity = this.parentMob.aTarget;
                if (parentMobATarget6 == null) {
                    var371 = 99999.0;
                } else {
                    if (parentMobATarget6 == null) {
                        var373 = 99999.0;
                    } else {
                        var var380: Float = this.cx + this.xr - (parentMobATarget6.cx + parentMobATarget6.xr);
                        var roundtripScale:Float = 0.020833333333333332;
                        var var393: Float = this.cy + this.yr - roundtripScale * this.hei - (parentMobATarget6.cy + parentMobATarget6.yr - roundtripScale * parentMobATarget6.hei);
                        var373 = var380 * var380 + var393 * var393;
                    }
                    var371 = Math.sqrt(var373);
                }
                var405 = var371 <= cast(this.skillInf.props.range, Int) * 1.5;
            } else {
                var405 = false;
            }
            if (var405 && this.shoot.isReady()) {
                this.dx *= 0.6;
                this.dy *= 0.6;
                this.shoot.prepare(null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FireflyElite.__eclids;
    }
}
