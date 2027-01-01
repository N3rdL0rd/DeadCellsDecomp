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
        tool.EntityHelper.EntityInit.spawn(e);
    }

    @:generated public static var __eclids: Array<Int> = [9867, 12691, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function behaviourAi(): Void {
        var hasMaster: Bool;
        if (this.master != null) {
            var cd2: tool.Cooldown = this.cd;
            var rand: Float = (1.5 + Math.random() * 0.5) * cd2.baseFps;
            if (cd2.has("updateMasterAttach")) {
                hasMaster = true;
            } else {
                cd2.setF("updateMasterAttach", rand, false);
                hasMaster = false;
            }
        } else {
            hasMaster = false;
        }
        if (hasMaster) {
            var master: en.mob.Screamer = this.master;
            this.attach = new tool.FPoint((master.cx + master.xr) * 24.0, (master.cy + master.yr) * 24.0 - master.hei * 0.5);
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("wander");
        }
        super.behaviourAi();
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        if (this.master != null) {
            var master: en.mob.Screamer = this.master;
            flag = !(master.life > 0 && !master.destroyed);
        } else {
            flag = false;
        }
        if (flag) {
            this.master = null;
        }
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.CastleFly.__eclids;
    }
}
