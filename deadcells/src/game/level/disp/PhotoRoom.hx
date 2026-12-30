// This file has been completely decompiled.
package level.disp;

import level.LevelMap;
import level.BiomeDisp;

class PhotoRoom extends BiomeDisp {
    public function new(p: pr.Level, m: LevelMap, parallax_: Array<Rows.LevelParallaxRow>) {
        super(p, m, cast parallax_);
    }

    public override function render(): Void {
        if (this.rendered) {
            throw "Render called twice without a clear()";
        }
        this.rendered = true;
        Boot.tryRender();
        this.lmap.initDecoFlags();
        Boot.tryRender();
        this.decoZones = super.parseDecoZones();
    }
}
