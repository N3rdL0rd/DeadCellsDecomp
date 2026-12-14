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
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var16: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var51: LibGroup;
        var var21: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var120: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var125: LibGroup;
        var var128: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var205: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var210: LibGroup;
        var var213: FrameData;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName8: String;
        var var290: LibGroup;
        var lib9: SpriteLib;
        var groupName9: String;
        var var295: LibGroup;
        var var298: FrameData;
        var pivot6: SpritePivot;
        var lib10: SpriteLib;
        var groupName10: String;
        var var375: LibGroup;
        var lib11: SpriteLib;
        var groupName11: String;
        var var380: LibGroup;
        var var383: FrameData;
        var pivot7: SpritePivot;
        var lib12: SpriteLib;
        var groupName12: String;
        var var460: LibGroup;
        var lib13: SpriteLib;
        var groupName13: String;
        var var465: LibGroup;
        var var468: FrameData;
        if (this.isBlue) {
            var face2: HSprite = this.face;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (face2.allocated && face2.lib != null) {
                    face2.lib.removeChild(face2);
                }
                face2.lib = null;
                if (face2.allocated) {
                    face2.lib.addChild(face2);
                }
                if (face2.pivot.isUndefined) {
                    pivot2 = face2.pivot;
                    pivot2.centerFactorX = face2.lib.defaultCenterX;
                    pivot2.centerFactorY = face2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (face2.groupName != "orangeDoor") {
                face2.groupName = "orangeDoor";
            }
            if (!face2.destroyed && face2.lib != null && face2.groupName != null) {
                lib3 = face2.lib;
                groupName2 = face2.groupName;
                if (groupName2 == null) {
                    var16 = lib3.currentGroup;
                } else {
                    var16 = lib3.groups.get(groupName2);
                }
                face2.group = var16;
                lib2 = face2.lib;
                groupName3 = face2.groupName;
                if (groupName3 == null) {
                    var51 = lib2.currentGroup;
                } else {
                    var51 = lib2.groups.get(groupName3);
                }
                if (var51 == null) {
                    var21 = null;
                } else {
                    var21 = var51.frames[0];
                }
                face2.frameData = var21;
                if (face2.frameData == null) {
                    throw 'Unknown frame: ${face2.groupName}(${0})';
                }
                if (face2.rawTile == null) {
                    face2.rawTile = face2.lib.pages[face2.frameData.page].clone();
                } else {
                    face2.rawTile.setTexture(face2.lib.pages[face2.frameData.page].innerTex);
                }
                if (face2.lastPage != face2.frameData.page && face2.onPageChange != null) {
                    face2.onPageChange();
                }
                face2.lastPage = face2.frameData.page;
                face2.setFrame(0);
            } else {
                face2.setEmptyTexture();
            }
            var side2: HSprite = this.side;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (side2.allocated && side2.lib != null) {
                    side2.lib.removeChild(side2);
                }
                side2.lib = null;
                if (side2.allocated) {
                    side2.lib.addChild(side2);
                }
                if (side2.pivot.isUndefined) {
                    pivot3 = side2.pivot;
                    pivot3.centerFactorX = side2.lib.defaultCenterX;
                    pivot3.centerFactorY = side2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (side2.groupName != "orangeDoorSide") {
                side2.groupName = "orangeDoorSide";
            }
            if (!side2.destroyed && side2.lib != null && side2.groupName != null) {
                lib4 = side2.lib;
                groupName4 = side2.groupName;
                if (groupName4 == null) {
                    var120 = lib4.currentGroup;
                } else {
                    var120 = lib4.groups.get(groupName4);
                }
                side2.group = var120;
                lib5 = side2.lib;
                groupName5 = side2.groupName;
                if (groupName5 == null) {
                    var125 = lib5.currentGroup;
                } else {
                    var125 = lib5.groups.get(groupName5);
                }
                if (var125 == null) {
                    var128 = null;
                } else {
                    var128 = var125.frames[0];
                }
                side2.frameData = var128;
                if (side2.frameData == null) {
                    throw 'Unknown frame: ${side2.groupName}(${0})';
                }
                if (side2.rawTile == null) {
                    side2.rawTile = side2.lib.pages[side2.frameData.page].clone();
                } else {
                    side2.rawTile.setTexture(side2.lib.pages[side2.frameData.page].innerTex);
                }
                if (side2.lastPage != side2.frameData.page && side2.onPageChange != null) {
                    side2.onPageChange();
                }
                side2.lastPage = side2.frameData.page;
                side2.setFrame(0);
            } else {
                side2.setEmptyTexture();
            }
            var hinge2: HSprite = this.hinge;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (hinge2.allocated && hinge2.lib != null) {
                    hinge2.lib.removeChild(hinge2);
                }
                hinge2.lib = null;
                if (hinge2.allocated) {
                    hinge2.lib.addChild(hinge2);
                }
                if (hinge2.pivot.isUndefined) {
                    pivot4 = hinge2.pivot;
                    pivot4.centerFactorX = hinge2.lib.defaultCenterX;
                    pivot4.centerFactorY = hinge2.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                }
            }
            if (hinge2.groupName != "hingeBigDoors") {
                hinge2.groupName = "hingeBigDoors";
            }
            if (!hinge2.destroyed && hinge2.lib != null && hinge2.groupName != null) {
                lib6 = hinge2.lib;
                groupName6 = hinge2.groupName;
                if (groupName6 == null) {
                    var205 = lib6.currentGroup;
                } else {
                    var205 = lib6.groups.get(groupName6);
                }
                hinge2.group = var205;
                lib7 = hinge2.lib;
                groupName7 = hinge2.groupName;
                if (groupName7 == null) {
                    var210 = lib7.currentGroup;
                } else {
                    var210 = lib7.groups.get(groupName7);
                }
                if (var210 == null) {
                    var213 = null;
                } else {
                    var213 = var210.frames[0];
                }
                hinge2.frameData = var213;
                if (hinge2.frameData == null) {
                    throw 'Unknown frame: ${hinge2.groupName}(${0})';
                }
                if (hinge2.rawTile == null) {
                    hinge2.rawTile = hinge2.lib.pages[hinge2.frameData.page].clone();
                } else {
                    hinge2.rawTile.setTexture(hinge2.lib.pages[hinge2.frameData.page].innerTex);
                }
                if (hinge2.lastPage != hinge2.frameData.page && hinge2.onPageChange != null) {
                    hinge2.onPageChange();
                }
                hinge2.lastPage = hinge2.frameData.page;
                hinge2.setFrame(0);
            } else {
                hinge2.setEmptyTexture();
            }
        } else {
            var face3: HSprite = this.face;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (face3.allocated && face3.lib != null) {
                    face3.lib.removeChild(face3);
                }
                face3.lib = null;
                if (face3.allocated) {
                    face3.lib.addChild(face3);
                }
                if (face3.pivot.isUndefined) {
                    pivot5 = face3.pivot;
                    pivot5.centerFactorX = face3.lib.defaultCenterX;
                    pivot5.centerFactorY = face3.lib.defaultCenterY;
                    pivot5.usingFactor = true;
                    pivot5.isUndefined = false;
                }
            }
            if (face3.groupName != "blueDoor") {
                face3.groupName = "blueDoor";
            }
            if (!face3.destroyed && face3.lib != null && face3.groupName != null) {
                lib8 = face3.lib;
                groupName8 = face3.groupName;
                if (groupName8 == null) {
                    var290 = lib8.currentGroup;
                } else {
                    var290 = lib8.groups.get(groupName8);
                }
                face3.group = var290;
                lib9 = face3.lib;
                groupName9 = face3.groupName;
                if (groupName9 == null) {
                    var295 = lib9.currentGroup;
                } else {
                    var295 = lib9.groups.get(groupName9);
                }
                if (var295 == null) {
                    var298 = null;
                } else {
                    var298 = var295.frames[0];
                }
                face3.frameData = var298;
                if (face3.frameData == null) {
                    throw 'Unknown frame: ${face3.groupName}(${0})';
                }
                if (face3.rawTile == null) {
                    face3.rawTile = face3.lib.pages[face3.frameData.page].clone();
                } else {
                    face3.rawTile.setTexture(face3.lib.pages[face3.frameData.page].innerTex);
                }
                if (face3.lastPage != face3.frameData.page && face3.onPageChange != null) {
                    face3.onPageChange();
                }
                face3.lastPage = face3.frameData.page;
                face3.setFrame(0);
            } else {
                face3.setEmptyTexture();
            }
            var side3: HSprite = this.side;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (side3.allocated && side3.lib != null) {
                    side3.lib.removeChild(side3);
                }
                side3.lib = null;
                if (side3.allocated) {
                    side3.lib.addChild(side3);
                }
                if (side3.pivot.isUndefined) {
                    pivot6 = side3.pivot;
                    pivot6.centerFactorX = side3.lib.defaultCenterX;
                    pivot6.centerFactorY = side3.lib.defaultCenterY;
                    pivot6.usingFactor = true;
                    pivot6.isUndefined = false;
                }
            }
            if (side3.groupName != "blueDoorSide") {
                side3.groupName = "blueDoorSide";
            }
            if (!side3.destroyed && side3.lib != null && side3.groupName != null) {
                lib10 = side3.lib;
                groupName10 = side3.groupName;
                if (groupName10 == null) {
                    var375 = lib10.currentGroup;
                } else {
                    var375 = lib10.groups.get(groupName10);
                }
                side3.group = var375;
                lib11 = side3.lib;
                groupName11 = side3.groupName;
                if (groupName11 == null) {
                    var380 = lib11.currentGroup;
                } else {
                    var380 = lib11.groups.get(groupName11);
                }
                if (var380 == null) {
                    var383 = null;
                } else {
                    var383 = var380.frames[0];
                }
                side3.frameData = var383;
                if (side3.frameData == null) {
                    throw 'Unknown frame: ${side3.groupName}(${0})';
                }
                if (side3.rawTile == null) {
                    side3.rawTile = side3.lib.pages[side3.frameData.page].clone();
                } else {
                    side3.rawTile.setTexture(side3.lib.pages[side3.frameData.page].innerTex);
                }
                if (side3.lastPage != side3.frameData.page && side3.onPageChange != null) {
                    side3.onPageChange();
                }
                side3.lastPage = side3.frameData.page;
                side3.setFrame(0);
            } else {
                side3.setEmptyTexture();
            }
            var hinge3: HSprite = this.hinge;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (hinge3.allocated && hinge3.lib != null) {
                    hinge3.lib.removeChild(hinge3);
                }
                hinge3.lib = null;
                if (hinge3.allocated) {
                    hinge3.lib.addChild(hinge3);
                }
                if (hinge3.pivot.isUndefined) {
                    pivot7 = hinge3.pivot;
                    pivot7.centerFactorX = hinge3.lib.defaultCenterX;
                    pivot7.centerFactorY = hinge3.lib.defaultCenterY;
                    pivot7.usingFactor = true;
                    pivot7.isUndefined = false;
                }
            }
            if (hinge3.groupName != "hingeBigDoors") {
                hinge3.groupName = "hingeBigDoors";
            }
            if (!hinge3.destroyed && hinge3.lib != null && hinge3.groupName != null) {
                lib12 = hinge3.lib;
                groupName12 = hinge3.groupName;
                if (groupName12 == null) {
                    var460 = lib12.currentGroup;
                } else {
                    var460 = lib12.groups.get(groupName12);
                }
                hinge3.group = var460;
                lib13 = hinge3.lib;
                groupName13 = hinge3.groupName;
                if (groupName13 == null) {
                    var465 = lib13.currentGroup;
                } else {
                    var465 = lib13.groups.get(groupName13);
                }
                if (var465 == null) {
                    var468 = null;
                } else {
                    var468 = var465.frames[0];
                }
                hinge3.frameData = var468;
                if (hinge3.frameData == null) {
                    throw 'Unknown frame: ${hinge3.groupName}(${0})';
                }
                if (hinge3.rawTile == null) {
                    hinge3.rawTile = hinge3.lib.pages[hinge3.frameData.page].clone();
                } else {
                    hinge3.rawTile.setTexture(hinge3.lib.pages[hinge3.frameData.page].innerTex);
                }
                if (hinge3.lastPage != hinge3.frameData.page && hinge3.onPageChange != null) {
                    hinge3.onPageChange();
                }
                hinge3.lastPage = hinge3.frameData.page;
                hinge3.setFrame(0);
            } else {
                hinge3.setEmptyTexture();
            }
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isBlue = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.ATDoor.__eclids;
    }
}
