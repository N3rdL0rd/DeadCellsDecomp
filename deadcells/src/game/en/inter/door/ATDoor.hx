// This file has been completely decompiled.
package en.inter.door;

import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class ATDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.ATDoor);
    public static var __eclids: Array<Int> = [9227, 30924, 47977, 38538];

    public var isBlue: Bool;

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
            var face2: HSprite = this.face;
                        face2.set(null, "orangeDoor");
            var side2: HSprite = this.side;
                        side2.set(null, "orangeDoorSide");
            var hinge2: HSprite = this.hinge;
                        hinge2.set(null, "hingeBigDoors");
        } else {
            var face3: HSprite = this.face;
                        face3.set(null, "blueDoor");
            var side3: HSprite = this.side;
                        side3.set(null, "blueDoorSide");
            var hinge3: HSprite = this.hinge;
                        hinge3.set(null, "hingeBigDoors");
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

    public override function getCLID(): Int {
        return en.inter.door.ATDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isBlue ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isBlue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.ATDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isBlue = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.ATDoor.__eclids;
    }
}
