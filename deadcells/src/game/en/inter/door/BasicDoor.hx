// This file has been completely decompiled.
package en.inter.door;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class BasicDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.BasicDoor);
    public static var __eclids: Array<Int> = [7483, 30924, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, xr: Float) {
        super(lvl, x, y);
        if (!Math.isNaN(xr)) {
            this.xr = xr;
        }
        this.hei = 72.0;
        this.radius = 24.0;
        super.set_closed(true);
        super.set_breakable(true);
    }

    public override function updateDoorSkin(): Void {
        super.updateDoorSkin();
        this.side.set_visible(this.spr.visible && this.life > 0);
        var face2: HSprite = this.face;
        var var8: String = (this.life <= 0 ? "normalDoorBroken" : "normalDoor");
                face2.set(null, var8, 0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("normalDoor", "normalDoorSide", "hingeSmallDoor", null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.BasicDoor.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BasicDoor.__eclids;
    }
}
