// This file has been completely decompiled.
package en.mob;
class CastleFly extends en.mob.Fly {
    public static function preloadGfx(): Void {
        en.mob.Fly.preloadGfx();
    }

    @:s public var master: en.mob.Screamer;

    public function new(lvl: pr.Level, x: Int, y: Int, master: en.mob.Screamer) {
        super(lvl, x, y, Std.int((master.brutalityTier + master.survivalTier + master.tacticTier) / 3.0), Std.int((master.brutalityTier + master.survivalTier + master.tacticTier) / 3.0));
        this.master = master;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, master: en.mob.Screamer): en.mob.CastleFly {
        var e: en.mob.CastleFly = new en.mob.CastleFly(lvl, x, y, master);
        e.init();
        return e;
    }

    @:generated public static var __eclids: Array<Int> = [9867, 12691, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function behaviourAi(): Void {
        var var11: Bool;
        if (this.master != null) {
            var cd2: tool.Cooldown = this.cd;
            var var21: Float = (1.5 + Math.random() * 0.5) * cd2.baseFps;
            if (cd2.fastCheck.exists(643825664)) {
                var11 = true;
            } else {
                cd2._setF(643825664, var21, false);
                var11 = false;
            }
        } else {
            var11 = false;
        }
        if (var11) {
            var master2: en.mob.Screamer = this.master;
            this.attach = new tool.FPoint((master2.cx + master2.xr) * 24.0, (master2.cy + master2.yr) * 24.0 - master2.hei * 0.5);
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(645922816);
        }
        super.behaviourAi();
    }

    public override function fixedUpdate(): Void {
        var var8: Bool;
        if (this.master != null) {
            var master2: en.mob.Screamer = this.master;
            var8 = !(master2.life > 0 && !master2.destroyed);
        } else {
            var8 = false;
        }
        if (var8) {
            this.master = null;
        }
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.CastleFly.__eclids;
    }
}
