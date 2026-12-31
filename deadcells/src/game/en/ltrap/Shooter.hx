// This file has been completely decompiled.
package en.ltrap;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.slib.HSprite;

class Shooter extends en.LevelTrap {
    public static var __eclids: Array<Int> = [16132, 41441, 38538];

    @:s public var shootAng: Float;
    public var sk: OldSkill;
    @:s public var coolDown: Float;
    @:s public var cPointCheck: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, shootAng: Float, coolDown: Null<Float>) {
        super(lvl, x, y);
        var coolDown2: Float = (coolDown == null ? cast 1 : cast(coolDown, Float));
        this.coolDown = coolDown2;
        this.shootAng = shootAng;
        super.set_team(this._level.teamMob);
        this.xr = this.yr = 0.5;
        this.hei = 0.0;
        var sx: Float = this.cx;
        var sy: Float = this.cy;
        while (true) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int = Std.int(sx + Math.cos(shootAng));
            var n2: Int = Std.int(sy + Math.sin(shootAng));
            var hasColl: Bool = levelMap.hasColl(n, n2);
            if (hasColl) {
                break;
            }
            sx += Math.cos(shootAng);
            sy += Math.sin(shootAng);
        }
        this.cPointCheck = new tool.CPoint(Std.int(sx), Std.int(sy));
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "sawRotor", 0.5, 0.5, Const.DP_FOREGROUND + 1, null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = this.shootAng;
    }

    public override function init(): Void {
        super.init();
        this.sk = new OldSkill("shootSaw", this, (_arg) -> this.trigger());
        this.sk.setTimers(0.0, this.coolDown + (Main.ME.options.assistMode.easyTrap ? this.coolDown : 0.0), null);
    }

    public function trigger(): Void {
        if (this.cd._hasSetF(662700032, 1.0, false)) {
            return;
        }
        this.sk.startCooldown(null);
        var values: Array<Float> = [15.0];
        var rand: libs.Rand = null;
        var value: Float;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value = values[0];
            } else {
                var value2: Float;
                value2 = values[0];
                var value3: Float;
                if (rand == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float;
                    seed = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = seed;
                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value4: Float;
                value4 = value2 * value3;
                var value5: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                value = value5;
            }
        } else {
            if (rand == null) {
                var value6: Float;
                value6 = values[0];
                var value7: Float;
                value7 = values[1];
                value = value6 + Math.random() * (value7 - value6);
            } else {
                var value8: Float;
                value8 = values[0];
                var seed2: Float;
                seed2 = (rand.seed * 16807.0) % 2147483647.0;
                rand.seed = seed2;
                value = value8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value8);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, value, null);
        atk.addTag(19);
        (new en.bu.Saw(this, atk, this.shootAng, 0.5)).init();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_shot.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 16132) : Array<en.ltrap.Shooter>)) {
            if (e.cy == this.cy && (e.cx == this.cx - 1 || e.cx == this.cx + 1)) {
                e.trigger();
            }
        }
    }

    public override function _isOnScreen(): Bool {
        if (pr.Game.ME.curLevel == this._level) {
            if (this._level.viewport != null) {
                if (this.cPointCheck.cx > this.cx) {
                    var viewport2: Viewport = this._level.viewport;
                    var value: Float = (this.cx + this.xr) * 24.0;
                    var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 12.0;
                    var padding2: Int = 100;
                    if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < value) && !(value + ((this.cPointCheck.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0) < viewport2.x - (viewport2.wid >> 1) - padding2)) {
                        if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < value2) && !(value2 + 24.0 < viewport2.y - (viewport2.hei >> 1) - padding2)) {
                            return true;
                        }
                        return false;
                    }
                    return false;
                } else {
                    var viewport3: Viewport = this._level.viewport;
                    var value3: Float = (this.cPointCheck.cx + 0.5) * 24.0;
                    var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 12.0;
                    var padding3: Int = 100;
                    if (!(viewport3.x + (viewport3.wid >> 1) + padding3 < value3) && !(value3 + ((this.cx + this.xr) * 24.0 - (this.cPointCheck.cx + 0.5) * 24.0) < viewport3.x - (viewport3.wid >> 1) - padding3)) {
                        if (!(viewport3.y + (viewport3.hei >> 1) + padding3 < value4) && !(value4 + 24.0 < viewport3.y - (viewport3.hei >> 1) - padding3)) {
                            return true;
                        }
                        return false;
                    }
                    return false;
                }
            }
            return false;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.sk.prepare(null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.Shooter.__eclids;
    }
}
