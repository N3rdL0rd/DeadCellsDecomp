// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import libs.heaps.slib.HSprite;

class BulletBomb extends en.LevelTrap {
    public static var __eclids: Array<Int> = [17203, 41441, 38538];

    public var shootSkill: OldSkill;
    @:s public var scount: Int = 0;
    @:s public var baseAng: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = this.yr = 0.5;
        this.radius = 24.0 * (cast Const.value0("TrapBombRadius"));
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "spikeBall", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
    }

    public override function init(): Void {
        super.init();
        this.shootSkill = new OldSkill("shoot", this, null);
        this.shootSkill.setTimers(Const.value0("TrapBombTiming"), Const.value1("TrapBombTiming"), null);
        this.shootSkill.dynOnChargeStart = function() {
        this._level.fx.bombTrapTrigger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16711680);
        this.baseAng = Math.random() * 6.28;
    };
        this.shootSkill.dynOnCharging = function(r): Void { this._level.fx.bombTrapCharge((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 3443659); };
        this.shootSkill.dynOnExecute = function(_arg) {
            this.scount = Std.int(cast Const.value0("TrapBombShooting"));
        };
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public function shoot(): Void {
        var ang: Float = this.baseAng + 6.28 / (cast Const.value0("TrapBombBullets")) * (1.0 - this.scount / Std.int(cast Const.value0("TrapBombShooting")));
        var n: Int = Std.int(cast Const.value0("TrapBombBullets"));
        var value: Float = this.scount / Std.int(cast Const.value0("TrapBombShooting"));
        var red: Float = 16044299 >>> 16;
        var mixedRed: Float = red + ((16273415 >>> 16) - red) * value;
        var green: Float = 16044299 >>> 8 & 255;
        var mixedGreen: Float = green + ((16273415 >>> 8 & 255) - green) * value;
        var value6: Float = 16044299 & 255;
        var value7: Float = value6 + ((16273415 & 255) - value6) * value;
        var c: Int = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
        for (i in 0...n) {
            var values: Array<Float>;
            values = [15.0];
            var value8: Float;
            var rangeRng: libs.Rand = null;
            if (values.length == 1) {
                if (Cdb.NO_RANDOM) {
                    value8 = values[0];
                } else {
                    var value9: Float;
                    value9 = values[0];
                    var value10: Float;
                    if (rangeRng == null) {
                        value10 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var seed: Float;
                        seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                        rangeRng.seed = seed;
                        value10 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var value11: Float;
                    value11 = value9 * value10;
                    var value12: Float;
                    if (Type.typeof(values[0]) == Type.ValueType.TInt) {
                        value12 = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0)));
                    } else {
                        value12 = value11;
                    }
                    value8 = value12;
                }
            } else {
                if (rangeRng == null) {
                    var value13: Float;
                    value13 = values[0];
                    var rangeUpper: Float = values[1];
                    value8 = value13 + Math.random() * (rangeUpper - value13);
                } else {
                    var value14: Float;
                    value14 = values[0];
                    var seed2: Float;
                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                    rangeRng.seed = seed2;
                    value8 = value14 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value14);
                }
            }
            var a: tool.atk.AttackData;
            a = tool.atk.AttackUtils.createFromMob(this, value8, null);
            a.addTag(19);
            var b: en.bu.MagicMissile;
            b = new en.bu.MagicMissile(this, a, ang + 6.28 * i / n, Const.value0("TrapBombSpeed"), c, i % 2 == 0);
            b.init();
            b.maxDist = (cast Const.value0("ShootRange")) * 4.0 * 24.0;
            var value15: Float;
            value15 = 0.3 * i / (n - 1);
            b.bulletDelayF = (0.03 + value15 <= 0.0 ? 0.0 : 60.0 * (0.03 + value15));
            b.onBulletDelayDone = () -> this._level.fx.bombTrapShoot((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), c);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.shootSkill.isReady()) {
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var dist: Float;
                if (e2 == null) {
                    dist = 99999.0;
                } else {
                    var xPx: Float;
                    xPx = (this.cx + this.xr) * 24.0;
                    var centerY: Float;
                    centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var eX: Float;
                    eX = (e2.cx + e2.xr) * 24.0;
                    var eCenterY: Float;
                    eCenterY = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                    dist = Math.sqrt((xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY));
                }
                if (this.radius + e2.radius >= dist) {
                    this.shootSkill.prepare(null);
                    break;
                }
            }
        }
        if (this.scount > 0 && !this.cd.hasSetS("shoot", Const.value1("TrapBombShooting"), false)) {
            this.shoot();
            this.scount--;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y -= this.hei * 0.5;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.BulletBomb.__eclids;
    }
}
