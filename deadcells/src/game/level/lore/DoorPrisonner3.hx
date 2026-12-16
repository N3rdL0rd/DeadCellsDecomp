// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;

class DoorPrisonner3 extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(DoorPrisonner3);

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
            var loader = hxd.Res.get_loader();
            la.playEvent((cast loader.loadCache("sfx/cine/scream.wav", hxd.res.Sound) : hxd.res.Sound), 0.3, null, null);
        }
        if (id == "splash") {
            var la2: level.LevelAudio = this.level.lAudio;
            var loader2 = hxd.Res.get_loader();
            la2.playEvent((cast loader2.loadCache("sfx/cine/step_water_splash.wav", hxd.res.Sound) : hxd.res.Sound), 0.3, null, null);
        }
    }

    public override function getCLID(): Int {
        return DoorPrisonner3.__clid;
    }
}
