// This file has been completely decompiled.
package en.mob;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class LancerPurple extends en.mob.Lancer {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.LancerPurple);
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.LancerPurple {
        var e: en.mob.LancerPurple = new en.mob.LancerPurple(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
    }

    public static var __eclids: Array<Int> = [14819, 11727, 32068, 38538];

    public override function getKind(): String {
        return "LancerPurple";
    }

    public override function getLib(): SpriteLib {
        return Assets.lib.get("atlas/lancerPurple.atlas");
    }

    public override function getNormalMap(): h3d.mat.Texture {
        return ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/lancerPurple0_n.png", hxd.res.Image); }) : hxd.res.Image));
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var14: hl.Bytes = new hl.Bytes(8);
        var14.setI32(0 << 2, cast(flesh12, Int));
        var14.setI32(0 + 1 << 2, cast(this._infos.flesh2, Int));
        bodyPartArray = en.BodyPart.fromEntity(this, cast hl.types.ArrayBase.allocI32(var14, 2), (this.sprScaleX + this.sprScaleY) * 0.5, cast 1, false, null, false, "bodyPartHauntedArmor", null);
        return bodyPartArray;
    }

    public override function getCLID(): Int {
        return en.mob.LancerPurple.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.LancerPurple.__eclids;
    }
}
