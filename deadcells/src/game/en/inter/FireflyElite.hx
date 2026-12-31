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
        var inlineL41: Array<en.inter.FireflyElite> = pr.Level.inlineL41(e._level.entitiesByClass, 776);
        for (se in inlineL41) {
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
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        this.shoot.setTimers(this.skillInf.charge, this.skillInf.coolDown, null);
        this.shoot.dynOnChargeStart = function() {
        var shootAng: Float;
        this.cancelVelocities();
        var parentMobATarget: Entity = this.parentMob.aTarget;
        if (parentMobATarget == null) {
            shootAng = 0.0;
        } else {
            shootAng = Math.atan2((parentMobATarget.cy + parentMobATarget.yr) * 24.0 - parentMobATarget.hei * 0.5 - this.get_shootY(), (parentMobATarget.cx + parentMobATarget.xr) * 24.0 - this.get_shootX());
        }
        this.shootAng = shootAng;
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
        var x: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.x = x;
        var spr4: HSprite = this.spr;
        var y: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
        spr4.y = y;
        if (!this.cd._hasSetF(1176502272, 0.03 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            fx2.subTeleporter(((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.color);
        }
    }

    public override function fixedUpdate(): Void {
        var value: Float;
        var value2: Float;
        var a: Float;
        var flag: Bool;
        var value3: Float;
        var value4: Float;
        var flag2: Bool;
        super.fixedUpdate();
        this._level.fx.markerFreeDot(this.get_shootX(), this.get_shootY(), 2415519, 0.06);
        var parent: Entity = this.parent;
        if (!(parent.life > 0 && !parent.destroyed && this.parentMob.aTarget != null)) {
            super.destroy();
            return;
        } else {
            var parentMob2: en.Mob = this.parentMob;
            var parentMobATarget3: Entity = this.parentMob.aTarget;
            if (parentMobATarget3 == null) {
                value = 99999.0;
            } else {
                if (parentMobATarget3 == null) {
                    value2 = 99999.0;
                } else {
                    var value5: Float = parentMob2.cx + parentMob2.xr - (parentMobATarget3.cx + parentMobATarget3.xr);
                    var roundtripScale:Float = 0.020833333333333332;
                    var value6: Float = parentMob2.cy + parentMob2.yr - roundtripScale * parentMob2.hei - (parentMobATarget3.cy + parentMobATarget3.yr - roundtripScale * parentMobATarget3.hei);
                    value2 = value5 * value5 + value6 * value6;
                }
                value = Math.sqrt(value2);
            }
        }
        var ownerAtRange: Bool = value <= cast(this.skillInf.props.range, Int);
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
                var value7: Float = (parentMobATarget4 == null ? 0.0 : Math.atan2((parentMobATarget4.cy + parentMobATarget4.yr) * 24.0 - parentMobATarget4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parentMobATarget4.cx + parentMobATarget4.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                var shootAng: Float = this.shootAng;
                var value8: Float = value7;
                while (value8 < -3.141592653589793) {
                    value8 += 6.283185307179586;
                }
                while (value8 > 3.141592653589793) {
                    value8 -= 6.283185307179586;
                }
                var shootAng2: Float = shootAng;
                while (shootAng2 < -3.141592653589793) {
                    shootAng2 += 6.283185307179586;
                }
                while (shootAng2 > 3.141592653589793) {
                    shootAng2 -= 6.283185307179586;
                }
                var value9: Float = value8 - shootAng2;
                while (value9 < -3.141592653589793) {
                    value9 += 6.283185307179586;
                }
                while (value9 > 3.141592653589793) {
                    value9 -= 6.283185307179586;
                }
                value9 < -0.1 ? -0.1 : (value9 > 0.1 ? 0.1 : value9);
                };
            }
        }
        if (this.shootCount <= 0) {
            if (ownerAtRange) {
                var parentMob3: en.Mob = this.parentMob;
                var parentMobATarget5: Entity = this.parentMob.aTarget;
                var dir: Int = (parentMobATarget5 == null ? parentMob3.dir : ((parentMob3.cx + parentMob3.xr) * 24.0 > (parentMobATarget5.cx + parentMobATarget5.xr) * 24.0 ? -1 : 1));
                a = -1.57 - dir * 0.7;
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
            var value10: Float = (this.cx + this.xr) * 24.0;
            var value11: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((value10 - tx2) * (value10 - tx2) + (value11 - ty2) * (value11 - ty2)) >= 20.0) {
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * cast(this.skillInf.props.speed, Float);
                this.dy += Math.sin(a) * cast(this.skillInf.props.speed, Float);
            } else {
                var value12: Float = this.dx + this.bdx;
                if (!((value12 < 0.0 ? -value12 : value12) >= 0.02)) {
                    var value13: Float = this.dy + this.bdy;
                    flag = (value13 < 0.0 ? -value13 : value13) >= 0.02;
                } else {
                    flag = true;
                }
                if (flag) {
                    this.dx *= 0.6;
                    this.dy *= 0.6;
                }
            }
            var tx3: Float = this.tx;
            var ty3: Float = this.ty;
            var value14: Float = (this.cx + this.xr) * 24.0;
            var value15: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((value14 - tx3) * (value14 - tx3) + (value15 - ty3) * (value15 - ty3)) <= 40.0 && ownerAtRange) {
                var parentMobATarget6: Entity = this.parentMob.aTarget;
                if (parentMobATarget6 == null) {
                    value3 = 99999.0;
                } else {
                    if (parentMobATarget6 == null) {
                        value4 = 99999.0;
                    } else {
                        var value16: Float = this.cx + this.xr - (parentMobATarget6.cx + parentMobATarget6.xr);
                        var roundtripScale:Float = 0.020833333333333332;
                        var value17: Float = this.cy + this.yr - roundtripScale * this.hei - (parentMobATarget6.cy + parentMobATarget6.yr - roundtripScale * parentMobATarget6.hei);
                        value4 = value16 * value16 + value17 * value17;
                    }
                    value3 = Math.sqrt(value4);
                }
                flag2 = value3 <= cast(this.skillInf.props.range, Int) * 1.5;
            } else {
                flag2 = false;
            }
            if (flag2 && this.shoot.isReady()) {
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
