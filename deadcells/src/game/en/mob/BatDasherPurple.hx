// This file has been completely decompiled.
package en.mob;

class BatDasherPurple extends en.mob.BatDasher {
    public static var __eclids: Array<Int> = [35169, 34212, 7586, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BatDasherPurple);

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BatDasherPurple {
        var e: en.mob.BatDasherPurple = new en.mob.BatDasherPurple(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function getAnimName(): String {
        return "brigittePurple";
    }

    public override function getKind(): String {
        return "BatDasherPurple";
    }

    public override function playTriggerSound(): Void {
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_batDasher_Purple_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatDasherPurple.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BatDasherPurple.__clid;
    }
}
