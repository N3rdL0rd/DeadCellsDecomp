// This file has been completely decompiled.
package en;

import level.LevelDisp;
import level.LevelTypes.Marker;
import libs.heaps.slib.AnimManager.SpriteLib;

class GodRay extends en.LoreDeco {
    public function new(lDisp: LevelDisp, m: Marker, casePosX: Int, casePosY: Int, xr: Float, yr: Float, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool> = false, dir: Null<Int> = 1, ratio: Float = 0.5, reload: Bool = true) {
        super(lDisp, m, casePosX, casePosY, xr, yr, setFlags, abortFlags, onBounds, _templateFlip, dir, ratio, reload);
    }

    public override function getAtlas(): SpriteLib {
        return Assets.tryGetAtlas(DynamicLoadAtlas.LevelGodRay);
    }

    public override function addNormalMap(): Void {
    }

    public override function colorizeSprite(): Void {
        var darkColor: String = this.m.color;
        var lightColor: String;
        if (this.m.color2 == null) {
            lightColor = this.m.color;
        } else {
            lightColor = this.m.color2;
        }
    }
}
