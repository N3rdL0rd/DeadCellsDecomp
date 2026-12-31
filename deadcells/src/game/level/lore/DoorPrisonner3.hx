// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;

class DoorPrisonner3 extends LoreManager {
    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        super.onCustomEvent(id, e);
        if (id == "death") {
            var la: level.LevelAudio = this.level.lAudio;
            la.playEvent(hxd.Res.sfx.cine.scream, 0.3, null, null);
        }
        if (id == "splash") {
            var la2: level.LevelAudio = this.level.lAudio;
            la2.playEvent(hxd.Res.sfx.cine.step_water_splash, 0.3, null, null);
        }
    }
}
