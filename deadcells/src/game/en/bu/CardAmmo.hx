// This file has been completely decompiled.
package en.bu;
class CardAmmo extends en.loot.Ammo {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.CardAmmo);
    public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, w: tool.weap.ThrowingCards): en.bu.CardAmmo {
        var e: en.bu.CardAmmo = new en.bu.CardAmmo(lvl, x, y, i, w);
        e.init();
        return e;
    }

    public var fromWeapon: tool.weap.ThrowingCards;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, w: tool.weap.ThrowingCards) {
        super(lvl, x, y, i, null);
        this.fromWeapon = w;
    }

    public static var __eclids: Array<Int> = [53977, 60619, 35645, 38538];

    public override function init(): Void {
        super.init();
        if (this.fromWeapon != null) {
            this.fromWeapon.registerCardAmmo(this);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1400897536, cast(this.fromWeapon.itemInf.props.duration, Float) * this.cd.baseFps, false);
        }
    }

    public override function getCLID(): Int {
        return en.bu.CardAmmo.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.CardAmmo.__eclids;
    }

    public override dynamic function doCustomUpdate(): Void {
        if (this.fromWeapon != null && !this.cd.fastCheck.exists(1400897536)) {
            this.fromWeapon.unregisterCardAmmo(this);
            super.destroy();
        }
    }
}
