// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import tool.skill.OldSkill;
import level.LevelAudio.Event;

class TumulusTimedShooter extends en.LevelTrap {
    public static var __eclids: Array<Int> = [1621, 41441, 38538];

    @:s public var ang: Float;
    @:s public var tickS: Float;
    @:s public var offsetF: Float;
    @:s public var oldTime: Float;
    @:s public var end: tool.CPoint;
    public var shoot: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, a: Float, tick: Float, offsetS: Null<Float> = 0.0) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.oldTime = this._level.game.ftime;
        this.tickS = tick;
        this.offsetF = cast(offsetS, Float) * 60.0;
        this.ang = a;
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.end = new tool.CPoint(this.cx, this.cy);
        var limit: Int = 10;
        while (true) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var endCx: Int = this.end.cx;
            var endCy: Int = this.end.cy;
            if (levelMap.hasColl(endCx, endCy)) {
                break;
            }
            var limit2: Int = limit;
            limit--;
            if (limit2 <= 0) {
                break;
            }
            var end3: tool.CPoint = this.end;
            var cx2: Int = end3.cx;
            var value: Float = Math.cos(this.ang);
            end3.cx = cx2 + Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
            var end2: tool.CPoint = this.end;
            var cy2: Int = end2.cy;
            var value2: Float = Math.sin(this.ang);
            end2.cy = cy2 + Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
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
        this.shoot.dynOnChargeStart = () -> this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/trap_shot_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.shoot.dynOnCharging = function(r: Float) {
        var fx2: Fx = this._level.fx;
        var value: Float = Math.sin(this.ang);
        fx2.warningTumulusTrap(this, (cast 1) * 24.0, (cast 10) * 24.0, value, r, 16755097);
    };
        this.shoot.dynOnExecute = function(_arg: Float) {
        var value2: Float;
        var values: Array<Float> = [15.0];
        var rand: libs.Rand = null;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value2 = values[0];
            } else {
                var value3: Float;
                value3 = values[0];
                var value4: Float;
                if (rand == null) {
                    value4 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float;
                    seed = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = seed;
                    value4 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value5: Float;
                value5 = value3 * value4;
                var value6: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                value2 = value6;
            }
        } else {
            if (rand == null) {
                var value7: Float;
                value7 = values[0];
                var value8: Float;
                value8 = values[1];
                value2 = value7 + Math.random() * (value8 - value7);
            } else {
                var value9: Float;
                value9 = values[0];
                var seed2: Float;
                seed2 = (rand.seed * 16807.0) % 2147483647.0;
                rand.seed = seed2;
                value2 = value9 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value9);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, value2, null);
        atk.addTag(19);
        (new en.bu.Saw(this, atk, this.ang, 0.5)).init();
        var audioRecv: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_shot.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    };
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function _isOnScreen(): Bool {
        var viewport3: Viewport;
        var n: Int;
        var value: Float;
        if (pr.Game.ME.curLevel == this._level && this._level.viewport != null) {
            viewport3 = this._level.viewport;
            n = 100;
            var value2: Float = (this.cx + this.xr) * 24.0 - viewport3.x;
            value = (value2 < 0.0 ? -value2 : value2);
        } else {
            return false;
        }
        var flag: Bool;
        if ((viewport3.wid >> 1) + n >= value) {
            var value3: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport3.y;
            flag = (value3 < 0.0 ? -value3 : value3) <= ((viewport3.hei >> 1) + n : Float);
        } else {
            flag = false;
        }
        var viewport2: Viewport;
        var n2: Int;
        var value4: Float;
        if (!flag) {
            viewport2 = this._level.viewport;
            n2 = 100;
            var value5: Float = (this.end.cx + 0.5) * 24.0 - viewport2.x;
            value4 = (value5 < 0.0 ? -value5 : value5);
        } else {
            return true;
        }
        var value6: Float;
        if ((viewport2.wid >> 1) + n2 >= value4) {
            var value7: Float = (this.end.cy + 0.5) * 24.0 - viewport2.y;
            value6 = (value7 < 0.0 ? -value7 : value7);
        } else {
            return false;
        }
        return value6 <= (viewport2.hei >> 1) + n2;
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
        return TumulusTimedShooter.__eclids;
    }
}
