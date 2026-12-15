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
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        if (this.fromWeapon != null) {
            this.fromWeapon.registerCardAmmo(this);
            var cd2: tool.Cooldown = this.cd;
            var var24: Float = Math.ffloor(cast(this.fromWeapon.itemInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1400897536);
            if (get2 == null || !(var24 < get2.frames) || !false) {
                if (var24 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var24;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1400897536, var24);
                        cd2.fastCheck.set(1400897536, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
