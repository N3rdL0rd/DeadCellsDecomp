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
        this.radius = 24.0 * (cast 4);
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
        this.shootSkill.setTimers(0.75, 2.5, null);
        this.shootSkill.dynOnChargeStart = function() {
        this._level.fx.bombTrapTrigger((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16711680);
        this.baseAng = Math.random() * 6.28;
    };
        this.shootSkill.dynOnCharging = function(r): Void { this._level.fx.bombTrapCharge((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, r, 3443659); };
        this.shootSkill.dynOnExecute = function(_arg) {
            this.scount = Std.int(cast 5);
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
        var ang: Float = this.baseAng + 6.28 / (cast 10) * (1.0 - this.scount / Std.int(cast 5));
        var n: Int = Std.int(cast 10);
        var var55: Float = this.scount / Std.int(cast 5);
        var var58: Float = 16044299 >>> 16;
        var var65: Float = var58 + ((16273415 >>> 16) - var58) * var55;
        var var71: Float = 16044299 >>> 8 & 255;
        var var11: Float = var71 + ((16273415 >>> 8 & 255) - var71) * var55;
        var var82: Float = 16044299 & 255;
        var var13: Float = var82 + ((16273415 & 255) - var82) * var55;
        var c: Int = Std.int((var65 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0))) << 16 | Std.int((var11 > 0.0 ? var11 + 0.5 : (var11 < 0.0 ? var11 - 0.5 : 0.0))) << 8 | Std.int((var13 > 0.0 ? var13 + 0.5 : (var13 < 0.0 ? var13 - 0.5 : 0.0)));
        for (i in 0...n) {
            var var19: Array<Float>;
            var19 = [15.0];
            var var124: Float;
            var rangeRng: libs.Rand = null;
            if (var19.length == 1) {
                if (Cdb.NO_RANDOM) {
                    var124 = var19[0];
                } else {
                    var var127: Float;
                    var127 = var19[0];
                    var var25: Float;
                    if (rangeRng == null) {
                        var25 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var var137: Float;
                        var137 = (rangeRng.seed * 16807.0) % 2147483647.0;
                        rangeRng.seed = var137;
                        var25 = 0.9 + ((Std.int(var137) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var var149: Float;
                    var149 = var127 * var25;
                    var var162: Float;
                    if (Type.typeof(var19[0]) == Type.ValueType.TInt) {
                        var162 = Std.int((var149 > 0.0 ? var149 + 0.5 : (var149 < 0.0 ? var149 - 0.5 : 0.0)));
                    } else {
                        var162 = var149;
                    }
                    var124 = var162;
                }
            } else {
                if (rangeRng == null) {
                    var var165: Float;
                    var165 = var19[0];
                    var rangeUpper: Float = var19[1];
                    var124 = var165 + Math.random() * (rangeUpper - var165);
                } else {
                    var var181: Float;
                    var181 = var19[0];
                    var var189: Float;
                    var189 = (rangeRng.seed * 16807.0) % 2147483647.0;
                    rangeRng.seed = var189;
                    var124 = var181 + ((Std.int(var189) & 1073741823) : Int) % 10007 / 10007.0 * (var19[1] - var181);
                }
            }
            var a: tool.atk.AttackData;
            a = tool.atk.AttackUtils.createFromMob(this, var124, null);
            a.addTag(19);
            var b: en.bu.MagicMissile;
            b = new en.bu.MagicMissile(this, a, ang + 6.28 * i / n, 0.7, c, i % 2 == 0);
            b.init();
            b.maxDist = (cast 11) * 4.0 * 24.0;
            var var232: Float;
            var232 = 0.3 * i / (n - 1);
            b.bulletDelayF = (0.03 + var232 <= 0.0 ? 0.0 : 60.0 * (0.03 + var232));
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
                var var28: tool.Team;
                var28 = this._team;
                e = var28.opponentsIterator.reset(var28);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var8: Float;
                if (e1 == null) {
                    var8 = 99999.0;
                } else {
                    var var35: Float;
                    var35 = (this.cx + this.xr) * 24.0;
                    var var43: Float;
                    var43 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var49: Float;
                    var49 = (e1.cx + e1.xr) * 24.0;
                    var var57: Float;
                    var57 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    var8 = Math.sqrt((var35 - var49) * (var35 - var49) + (var43 - var57) * (var43 - var57));
                }
                if (this.radius + e1.radius >= var8) {
                    this.shootSkill.prepare(null);
                    break;
                }
            }
        }
        if (this.scount > 0 && !this.cd._hasSetF(966787072, 0.3 * this.cd.baseFps, false)) {
            this.shoot();
            this.scount--;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei * 0.5;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.BulletBomb.__eclids;
    }
}
