// This file has been completely decompiled.
package en.mob;

class BatDasherPurple extends en.mob.BatDasher {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BatDasherPurple {
        var e: en.mob.BatDasherPurple = new en.mob.BatDasherPurple(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [35169, 34212, 7586, 32068, 38538];
    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BatDasherPurple);

    public override function getAnimName(): String {
        return "brigittePurple";
    }

    public override function getKind(): String {
        return "BatDasherPurple";
    }

    public override function playTriggerSound(): Void {
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_batDasher_Purple_trigger.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BatDasherPurple.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BatDasherPurple.__clid;
    }
}
