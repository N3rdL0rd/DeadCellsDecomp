// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

class FlyingShooter extends en.Mob {
    public static var __eclids: Array<Int> = [9822, 32068, 38538];

    @:s public var targetPt: tool.FPoint;
    @:s public var speed: Float;
    @:s public var wSpeed: Float;
    public var wang: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "FlyingShooter", dmgTier, lifeTier);
        this.yr = 0.5;
        this.hei = 36.0;
        this.frict = 0.8;
        this.radius = 24.0;
        this.targetPt = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.wang = Math.random() * 6.28;
        var value: Float = 0.9 + Math.random() * 0.20000000000000007;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var propsSpeed: Float = cast(this._infos.props.speed, Float);
        this.speed = value * propsSpeed;
        this.wSpeed = this.speed * (0.2 + Math.random() * 0.14999999999999997);
        super.disableAllPhysics(true);
        super.disableRepellingForS(99999.0, true);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.FlyingShooter {
        var e: en.mob.FlyingShooter = new en.mob.FlyingShooter(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/eyeFly.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/eyeFly_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setDepth(Const.DP_FOREGROUND);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(cast 11);
        atk.canUseOn = function(e: Entity): Bool {
        var value: Float;
        var arg0TargetPt: tool.FPoint = this.targetPt;
        if (this != null) {
            var x2: Float = arg0TargetPt.x;
            var y2: Float = arg0TargetPt.y;
            var value2: Float = (this.cx + this.xr) * 24.0;
            var value3: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            value = Math.sqrt((value2 - x2) * (value2 - x2) + (value3 - y2) * (value3 - y2));
        } else {
            var x3: Float = arg0TargetPt.x;
            var y3: Float = arg0TargetPt.y;
            var value4: Float = (null : Null<Float>);
            var value5: Float = (null : Null<Float>);
            value = Math.sqrt((x3 - value4) * (x3 - value4) + (y3 - value5) * (y3 - value5));
        }
        return value / 24.0 <= 4.0 && !((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy));
    };
        atk.dynNeedFacing = () -> false;
        atk.dynOnChargeStart = function() {
        this.dx *= 0.5;
        this.dy *= 0.5;
    };
        atk.dynOnAttackAnim = function(): Void { this.lookAt(this.aTarget); };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16711680); };
        atk.dynOnAnnounce = () -> {};
        atk.dynOnExecute = function(value6: Float): Void {
                var aTarget: Entity = this.aTarget;
                var a: Float = (aTarget == null ? 0.0 : Math.atan2((aTarget.cy + aTarget.yr) * 24.0 - aTarget.hei * 0.5 - this.get_shootY(), (aTarget.cx + aTarget.xr) * 24.0 - this.get_shootX()));
                var dist: Int = 15;
                var propsCount: Null<Int> = inf.props.count;
                for (i in 0...propsCount) {
                    var this2: en.mob.FlyingShooter;
                    this2 = this;
                    var inf2: Rows.MobSkillRow;
                    inf2 = inf;
                    var power: Dynamic;
                    power = inf2.power;
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromMob(this2, inf2.power, null);
                    var value7: Float;
                    value7 = -dist * 0.5;
                    var inf3: Rows.MobSkillRow;
                    inf3 = inf;
                    var props2: Rows.MobSkillRowProps;
                    props2 = inf3.props;
                    var off: Float;
                    off = value7 + dist * i / ((cast(inf3.props.count, Int) : Int) - 1);
                    var inf4: Rows.MobSkillRow;
                    inf4 = inf;
                    var props3: Rows.MobSkillRowProps;
                    props3 = inf4.props;
                    var speed: Null<Float>;
                    speed = inf4.props.speed;
                    if (speed == null) {
                        speed = 1.0;
                    }
                    var b: en.Bullet;
                    b = new en.Bullet(this, atk, a, speed, "smallArrow");
                    b.init();
                    b.offsetOrigin(Math.cos(a + 1.57) * off, Math.sin(a + 1.57) * off);
                    b.maxDist = (cast 11) * 1.5 * 24.0;
                    b.tail = en.BulletTail.Line(16722731, 0.7, null);
                    b.sprScaleX = b.sprScaleY = 0.75;
                    b.onBulletHit = function(value6: Entity, e: tool.atk.AttackData) {
                if (e.isSuccess()) {
                    value6.setAffectS(90, inf.props.duration, Const.scaleMobValueToTier(inf.props.dps, Std.int(((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0 : Float))), null);
                }
            };
                }
                this._level.fx.shoot(this.get_shootX(), this.get_shootY(), a, 7819992);
        };
    }

    public override function inDetectArea(e: Entity): Bool {
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        return value <= (cast 15);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(2139095040);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setAffectS(8, cast(this._infos.props.duration, Float));
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var x: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.06) * 7.0;
        spr3.x = x;
        var spr4: HSprite = this.spr;
        var y: Float = spr4.y + Math.cos(pr.Game.ME.ftime * 0.11) * 5.0;
        spr4.y = y;
        this._level.fx.tailLine(this, 9256386, 0.5, 1.0, 1.0, cast 0, this.hei * 0.5);
    }

    public override function behaviourAi(): Void {
        var flag: Bool;
        if (!super.isUnconscious() && this.aTarget != null) {
            if (this.cd.fastCheck.exists(2139095040)) {
                var targetPt2: tool.FPoint = this.targetPt;
                var aTarget3: Entity = this.aTarget;
                var value: Float;
                if (aTarget3 != null) {
                    var x2: Float = targetPt2.x;
                    var y2: Float = targetPt2.y;
                    var value2: Float = (aTarget3.cx + aTarget3.xr) * 24.0;
                    var value3: Float = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                    value = Math.sqrt((value2 - x2) * (value2 - x2) + (value3 - y2) * (value3 - y2));
                } else {
                    var x4: Float = targetPt2.x;
                    var y3: Float = targetPt2.y;
                    var value4: Float = (null : Null<Float>);
                    var value5: Float = (null : Null<Float>);
                    value = Math.sqrt((x4 - value4) * (x4 - value4) + (y3 - value5) * (y3 - value5));
                }
                var flag2: Bool;
                if (value / 24.0 <= 6.0) {
                    flag2 = true;
                } else {
                    var targetPt3: tool.FPoint = this.targetPt;
                    var aTarget2: Entity = this.aTarget;
                    var value6: Float;
                    if (aTarget2 != null) {
                        var x5: Float = targetPt3.x;
                        var y4: Float = targetPt3.y;
                        var value7: Float = (aTarget2.cx + aTarget2.xr) * 24.0;
                        var value8: Float = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                        value6 = Math.sqrt((value7 - x5) * (value7 - x5) + (value8 - y4) * (value8 - y4));
                    } else {
                        var x6: Float = targetPt3.x;
                        var y5: Float = targetPt3.y;
                        var value9: Float = (null : Null<Float>);
                        var value10: Float = (null : Null<Float>);
                        value6 = Math.sqrt((x6 - value9) * (x6 - value9) + (y5 - value10) * (y5 - value10));
                    }
                    flag2 = value6 / 24.0 >= 12.0;
                }
                flag = flag2 && !this.cd.fastCheck.exists(2141192192);
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2139095040, 5.0 * this.cd.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd3._setF(2141192192, (1.0 + Math.random()) * checkedCooldown.baseFps, false);
            var pts: Array<h2d.col.IPoint> = Bresenham.getDisc(this.aTarget.cx, this.aTarget.cy, 12);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
            dh.keepOnly(function(element1) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var x3: Int = element1.x;
                var n: Int = element1.y + 1;
                var flag3: Bool;
                if (levelMap.hasColl(x3, n)) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var x7: Int = element1.x;
                    var y6: Int = element1.y;
                    flag3 = !(levelMap2.hasColl(x7, y6));
                } else {
                    flag3 = false;
                }
                var flag4: Bool;
                if (flag3) {
                    var aTarget4: Entity = this.aTarget;
                    var value11: Float = aTarget4.cx + aTarget4.xr;
                    var value12: Float = aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei;
                    var value13: Float = element1.x + 0.5;
                    var value14: Float = element1.y + 0.5;
                    flag4 = Math.sqrt((value11 - value13) * (value11 - value13) + (value12 - value14) * (value12 - value14)) > 6.0;
                } else {
                    flag4 = false;
                }
                var result: Bool;
                if (flag4) {
                    var aTarget5: Entity = this.aTarget;
                    var value15: Float = aTarget5.cx + aTarget5.xr;
                    var value16: Float = aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei;
                    var value17: Float = element1.x + 0.5;
                    var value18: Float = element1.y + 0.5;
                    result = Math.sqrt((value15 - value17) * (value15 - value17) + (value16 - value18) * (value16 - value18)) < 12.0;
                } else {
                    result = false;
                }
                return result;
            });
            dh.score(function(element2) {
                element2;
                return Math.random() * 3.0;
            });
            dh.score(function(element3) return this.aTarget.sightCheckCase(element3.x, element3.y, (null : Null<Int>)) ? 4.0 : 0.0);
            dh.score(function(element4) {
                var aTarget6: Entity = this.aTarget;
                var value19: Float = aTarget6.cx + aTarget6.xr;
                var value20: Float = aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei;
                var value21: Float = element4.x + 0.5;
                var value22: Float = element4.y + 0.5;
                return Math.sqrt((value19 - value21) * (value19 - value21) + (value20 - value22) * (value20 - value22)) <= 6.0 ? -10.0 : 0.0;
            });
            dh.score(function(element5) {
                var aTarget7: Entity = this.aTarget;
                var value23: Float = aTarget7.cx + aTarget7.xr;
                var value24: Float = aTarget7.cy + aTarget7.yr - 0.020833333333333332 * aTarget7.hei;
                var value25: Float = element5.x + 0.5;
                var value26: Float = element5.y + 0.5;
                var value27: Float = -Math.sqrt((value23 - value25) * (value23 - value25) + (value24 - value26) * (value24 - value26)) / 10.0;
                var value28: Float = this.cx + this.xr;
                var value29: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value30: Float = element5.x + 0.5;
                var value31: Float = element5.y + 0.5;
                return value27 + Math.sqrt((value28 - value30) * (value28 - value30) + (value29 - value31) * (value29 - value31)) / 15.0;
            });
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                var targetPt4: tool.FPoint = this.targetPt;
                targetPt4.x = (pt.x + 0.5) * 24.0;
                targetPt4.y = (pt.y + 0.5) * 24.0;
                var n2: Int = Std.int(this.targetPt.y / 24.0);
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                var h: Int = n2 - levelMap3.getCeilY(Std.int(this.targetPt.x / 24.0), Std.int(this.targetPt.y / 24.0), null, null) + 1;
                var hm: Int = h - 1;
                var value32: Float = ((hm > 4 ? 4 : hm) : Int);
                var targetPt5: tool.FPoint = this.targetPt;
                targetPt5.y -= (2.0 + Math.random() * (value32 - 2.0)) * 24.0;
            }
        }
        var flag5: Bool;
        if (!super.moveBlocked()) {
            var targetPt6: tool.FPoint = this.targetPt;
            var ex: Null<Float> = null;
            var ey: Null<Float> = null;
            var x8: Float = targetPt6.x;
            var y7: Float = targetPt6.y;
            var value33: Float = (this.cx + this.xr) * 24.0;
            var value34: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            flag5 = Math.sqrt((value33 - x8) * (value33 - x8) + (value34 - y7) * (value34 - y7)) / 24.0 >= 1.5;
        } else {
            flag5 = false;
        }
        if (flag5) {
            var targetPt7: tool.FPoint = this.targetPt;
            var a: Float = Math.atan2(targetPt7.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), targetPt7.x - (this.cx + this.xr) * 24.0);
            this.dx += Math.cos(a) * this.speed;
            this.dy += Math.sin(a) * this.speed;
            var targetPt8: tool.FPoint = this.targetPt;
            var ex2: Null<Float> = null;
            var ey2: Null<Float> = null;
            var x9: Float = targetPt8.x;
            var y8: Float = targetPt8.y;
            var value35: Float = (this.cx + this.xr) * 24.0;
            var value36: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((value35 - x9) * (value35 - x9) + (value36 - y8) * (value36 - y8)) / 24.0 <= 2.0) {
                this.dx *= 0.8;
                this.dy *= 0.8;
            }
        }
        if (!super.moveBlocked()) {
            this.dx += Math.cos(this.wang) * this.wSpeed;
            this.dy += Math.sin(this.wang) * this.wSpeed;
            this.wang += 0.12;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FlyingShooter.__eclids;
    }
}
