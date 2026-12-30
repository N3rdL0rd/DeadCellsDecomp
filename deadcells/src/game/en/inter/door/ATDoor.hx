// This file has been completely decompiled.
package en.inter.door;

import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class ATDoor extends en.inter.Door {
    @:generated public static var __eclids: Array<Int> = [9227, 30924, 47977, 38538];

    @:s public var isBlue: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, isBlue: Bool, xr: Float) {
        super(lvl, x, y);
        this.isBlue = isBlue;
        if (!Math.isNaN(xr)) {
            this.xr = xr;
        }
        this.hei = 96.0;
        this.radius = 24.0;
        super.set_breakable(false);
        super.set_closed(!isBlue);
        this.locked = true;
        this.autoClose = false;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 15369493, "minimapOrangeDoor", null, null, null, null, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.isBlue) {
            super.initDoorSkin("blueDoor", "blueDoorSide", "hingeBigDoors", null, null, null);
            super.setGlowColor(44287, null, null, this.face);
            super.setGlowColor(44287, null, null, this.side);
        } else {
            super.initDoorSkin("orangeDoor", "orangeDoorSide", "hingeBigDoors", null, null, null);
            super.setGlowColor(16744448, null, null, this.face);
            super.setGlowColor(16744448, null, null, this.side);
        }
    }

    public override function updateDoorSkin(): Void {
        if (this.isBlue) {
            this.face.set(null, "orangeDoor");
            this.side.set(null, "orangeDoorSide");
            this.hinge.set(null, "hingeBigDoors");
        } else {
            this.face.set(null, "blueDoor");
            this.side.set(null, "blueDoorSide");
            this.hinge.set(null, "hingeBigDoors");
        }
        super.updateDoorSkin();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function toggle(): Void {
        if (this._closed) {
            super.open(this.dir, null, null);
        } else {
            super.close();
        }
        this.updateDoorSkin();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.ATDoor.__eclids;
    }
}
