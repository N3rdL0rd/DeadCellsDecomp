// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.slib.HSprite;

class TimedShooter extends en.LevelTrap {
    public static var __eclids: Array<Int> = [16128, 41441, 38538];

    @:s public var ang: Float;
    @:s public var tickS: Float;
    @:s public var offsetF: Float;
    @:s public var oldTime: Float;
    @:s public var end: tool.CPoint;
    public var shoot: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, a: Float, offsetS: Null<Float> = 0.0) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.oldTime = this._level.game.ftime;
        this.tickS = 1.5;
        this.offsetF = cast(offsetS, Float) * 60.0;
        this.ang = a;
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.end = new tool.CPoint(this.cx, this.cy);
        var limit: Int = 30;
        while (true) {
            var var16: LevelMap = (this._level == null ? null : this._level.map);
            var endCx: Int = this.end.cx;
            var endCy: Int = this.end.cy;
            if (var16.hasColl(endCx, endCy)) {
                break;
            }
            var var51: Int = limit;
            limit--;
            if (var51 <= 0) {
                break;
            }
            var end3: tool.CPoint = this.end;
            var cx2: Int = end3.cx;
            var var56: Float = Math.cos(this.ang);
            end3.cx = cx2 + Std.int((var56 > 0.0 ? var56 + 0.5 : (var56 < 0.0 ? var56 - 0.5 : 0.0)));
            var end2: tool.CPoint = this.end;
            var cy2: Int = end2.cy;
            var var65: Float = Math.sin(this.ang);
            end2.cy = cy2 + Std.int((var65 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0)));
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "sawRotor", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * 10.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * 10.0;
    }

    public override function init(): Void {
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        this.shoot.setTimers(0.4, 0.0, null);
        this.shoot.dynOnChargeStart = function() {
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/trap_multishot_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        };
        this.shoot.dynOnCharging = function(r): Void { this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10.0, r, 16464900); };
        this.shoot.dynOnExecute = function(_arg: Float) {
            var b: en.bu.MagicMissile;
            var d: Float;
            var var73: Float;
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/trap_multishot.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
            this._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), this.ang, 4789228);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, 6.0, null);
            atk.addTag(19);
            var n: Int = Std.int(cast 3);
            for (i in 0...n) {
                b = new en.bu.MagicMissile(this, atk, this.ang, 0.8, 4789228, true);
                b.init();
                d = -6.0 + 12 * i / (n - 1);
                b.offsetOrigin(Math.cos(this.ang + 1.57) * d, Math.sin(this.ang + 1.57) * d);
                var73 = i * 0.12;
                b.bulletDelayF = (var73 <= 0.0 ? 0.0 : 60.0 * var73);
                b.maxDist = 17280.0;
                b.hasSound = false;
            }
        };
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function _isOnScreen(): Bool {
        var viewport3: Viewport;
        var var6: Int;
        var var27: Float;
        if (pr.Game.ME.curLevel == this._level && this._level.viewport != null) {
            viewport3 = this._level.viewport;
            var6 = 100;
            var var26: Float = (this.cx + this.xr) * 24.0 - viewport3.x;
            var27 = (var26 < 0.0 ? -var26 : var26);
        } else {
            return false;
        }
        var var15: Bool;
        if ((viewport3.wid >> 1) + var6 >= var27) {
            var var42: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport3.y;
            var15 = (var42 < 0.0 ? -var42 : var42) <= ((viewport3.hei >> 1) + var6 : Float);
        } else {
            var15 = false;
        }
        var viewport2: Viewport;
        var var51: Int;
        var var61: Float;
        if (!var15) {
            viewport2 = this._level.viewport;
            var51 = 100;
            var var59: Float = (this.end.cx + 0.5) * 24.0 - viewport2.x;
            var61 = (var59 < 0.0 ? -var59 : var59);
        } else {
            return true;
        }
        var var75: Float;
        if ((viewport2.wid >> 1) + var51 >= var61) {
            var var74: Float = (this.end.cy + 0.5) * 24.0 - viewport2.y;
            var75 = (var74 < 0.0 ? -var74 : var74);
        } else {
            return false;
        }
        return var75 <= (viewport2.hei >> 1) + var51;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.x = (this.cx + this.xr) * 24.0;
        var spr3: HSprite = this.spr;
        spr3.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var spr4: HSprite = this.spr;
        spr4.rotation = this.ang;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.oldTime = this._level.game.ftime;
        if (this.isOutOfGame) {
            this.shoot.interrupt();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var oldTimeRatio: Int = Std.int((this.oldTime - this.offsetF) / (this.tickS * 60.0));
        var currentTimeRatio: Int = Std.int((this._level.game.ftime - this.offsetF) / (this.tickS * 60.0));
        if (!this.isOutOfGame && this.shoot.isReady() && oldTimeRatio != currentTimeRatio) {
            this.shoot.prepare(null);
        }
        this.oldTime = this._level.game.ftime;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TimedShooter.__eclids;
    }
}
