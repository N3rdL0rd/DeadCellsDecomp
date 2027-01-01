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
        var coolDown2: Float = (coolDown == null ? cast Const.value1("TrapShooter") : cast(coolDown, Float));
        this.coolDown = coolDown2;
        this.shootAng = shootAng;
        super.set_team(this._level.teamMob);
        this.xr = this.yr = 0.5;
        this.hei = 0.0;
        var sx: Float = this.cx;
        var sy: Float = this.cy;
        while (true) {
            var levelMap: LevelMap = this.getLevelMap();
            var cx: Int = Std.int(sx + Math.cos(shootAng));
            var cy: Int = Std.int(sy + Math.sin(shootAng));
            var hasColl: Bool = levelMap.hasColl(cx, cy);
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
        if (this.cd.hasSetF("triggerLock", 1.0, false)) {
            return;
        }
        this.sk.startCooldown(null);
        var value: Float = Const.rollRange([15.0]);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, value, null);
        atk.addTag(19);
        (new en.bu.Saw(this, atk, this.shootAng, 0.5)).init();
        this._level.lAudio.playEventAt(hxd.Res.sfx.env.trap_shot, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        for (e in this._level.getEntities(en.ltrap.Shooter)) {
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
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 12.0;
                    var padding2: Int = 100;
                    if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < xPx) && !(xPx + ((this.cPointCheck.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0) < viewport2.x - (viewport2.wid >> 1) - padding2)) {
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
