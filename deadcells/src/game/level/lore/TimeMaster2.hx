// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;

class TimeMaster2 extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(TimeMaster2);

    public var swordY: Float;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.swordY = 0.0;
        for (e in this.sprites) {
            if (e.groupName == "timeMasterSword1") {
                this.swordY = e.y;
                break;
            }
        }
    }

    public override function postUpdate(dt: Float): Void {
        var swordY2: Float;
        var var15: pr.Game;
        var ftime2: Float;
        var var25: Float;
        super.postUpdate(dt);
        var i: Int = 0;
        for (e in this.sprites) {
            if (e.groupName != "timeMasterSword1") {
                continue;
            }
            swordY2 = this.swordY;
            var15 = pr.Game.ME;
            ftime2 = var15.ftime;
            var25 = Math.cos(var15.ftime * 0.02 + i * 2.4);
            e.posChanged = true;
            e.y = swordY2 + 2.0 * var25;
            i++;
        }
    }

    public override function getCLID(): Int {
        return TimeMaster2.__clid;
    }
}
