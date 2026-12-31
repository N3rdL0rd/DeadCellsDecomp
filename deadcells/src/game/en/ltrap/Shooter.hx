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
        var var10: Float = (coolDown == null ? cast 1 : cast(coolDown, Float));
        this.coolDown = var10;
        this.shootAng = shootAng;
        super.set_team(this._level.teamMob);
        this.xr = this.yr = 0.5;
        this.hei = 0.0;
        var sx: Float = this.cx;
        var sy: Float = this.cy;
        while (true) {
            var var14: LevelMap = (this._level == null ? null : this._level.map);
            var var32: Int = Std.int(sx + Math.cos(shootAng));
            var var9: Int = Std.int(sy + Math.sin(shootAng));
            var var13: Bool = var14.hasColl(var32, var9);
            if (var13) {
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
        var spr2: HSprite = this.spr;
        spr2.rotation = this.shootAng;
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
        var var16: Array<Float> = [15.0];
        var rand: libs.Rand = null;
        var var76: Float;
        if (var16.length == 1) {
            if (Cdb.NO_RANDOM) {
                var76 = var16[0];
            } else {
                var var79: Float;
                var79 = var16[0];
                var var85: Float;
                if (rand == null) {
                    var85 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var90: Float;
                    var90 = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = var90;
                    var85 = 0.9 + ((Std.int(var90) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var102: Float;
                var102 = var79 * var85;
                var var116: Float = (Type.typeof(var16[0]) == Type.ValueType.TInt ? Std.int((var102 > 0.0 ? var102 + 0.5 : (var102 < 0.0 ? var102 - 0.5 : 0.0))) : var102);
                var76 = var116;
            }
        } else {
            if (rand == null) {
                var var119: Float;
                var119 = var16[0];
                var var120: Float;
                var120 = var16[1];
                var76 = var119 + Math.random() * (var120 - var119);
            } else {
                var var135: Float;
                var135 = var16[0];
                var var143: Float;
                var143 = (rand.seed * 16807.0) % 2147483647.0;
                rand.seed = var143;
                var76 = var135 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * (var16[1] - var135);
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var76, null);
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
                    var var24: Float = (this.cx + this.xr) * 24.0;
                    var var34: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 12.0;
                    var padding2: Int = 100;
                    if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < var24) && !(var24 + ((this.cPointCheck.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0) < viewport2.x - (viewport2.wid >> 1) - padding2)) {
                        if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < var34) && !(var34 + 24.0 < viewport2.y - (viewport2.hei >> 1) - padding2)) {
                            return true;
                        }
                        return false;
                    }
                    return false;
                } else {
                    var viewport3: Viewport = this._level.viewport;
                    var var91: Float = (this.cPointCheck.cx + 0.5) * 24.0;
                    var var103: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 12.0;
                    var padding3: Int = 100;
                    if (!(viewport3.x + (viewport3.wid >> 1) + padding3 < var91) && !(var91 + ((this.cx + this.xr) * 24.0 - (this.cPointCheck.cx + 0.5) * 24.0) < viewport3.x - (viewport3.wid >> 1) - padding3)) {
                        if (!(viewport3.y + (viewport3.hei >> 1) + padding3 < var103) && !(var103 + 24.0 < viewport3.y - (viewport3.hei >> 1) - padding3)) {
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
