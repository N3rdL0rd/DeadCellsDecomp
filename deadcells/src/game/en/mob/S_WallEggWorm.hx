// This file has been completely decompiled.
package en.mob;

class S_WallEggWorm extends en.mob.S_Worm {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.S_WallEggWorm {
        var e: en.mob.S_WallEggWorm = new en.mob.S_WallEggWorm(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "S_WallEggWorm", dmgTier, lifeTier);
    }

    @:generated public static var __eclids: Array<Int> = [65353, 29468, 32068, 38538];

    public override function initGfx(): Void {
        this.idleAnim = "redWorm";
        this.atkAnim = "redWormAtk";
        this.atkLoadAnim = "redWormAtkLoad";
        this.trailColor = 9969432;
        super.initGfx();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_WallEggWorm.__eclids;
    }
}
