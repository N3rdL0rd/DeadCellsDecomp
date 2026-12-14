// This file has been completely decompiled.
package en.deco;

import shader.Reflected;

class DockedBoat extends en.Deco {
    public static var __eclids: Array<Int> = [54204, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.DockedBoat);

    public function new(lvl: pr.Level, x: Int, y: Int, xr: Float, yr: Float) {
        super(lvl, x, y);
        this.xr = xr;
        this.yr = yr;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "boatEndgame", 0.5, 1.0, Const.DP_FOREGROUND, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        (cast this.spr.addShader(new Reflected(this.cy * 24)) : Reflected);
        this.isAlwaysUpdated = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.DockedBoat.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.DockedBoat.__clid;
    }
}
