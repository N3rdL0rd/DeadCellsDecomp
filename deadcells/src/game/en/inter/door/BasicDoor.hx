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
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var8 == null) {
                face2.groupName = null;
                face2.group = null;
                face2.frameData = null;
            }
            if (face2.allocated && face2.lib != null) {
                face2.lib.removeChild(face2);
            }
            face2.lib = null;
            if (face2.allocated) {
                face2.lib.addChild(face2);
            }
            if (face2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = face2.pivot;
                pivot2.centerFactorX = face2.lib.defaultCenterX;
                pivot2.centerFactorY = face2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (var8 != null && var8 != face2.groupName) {
            face2.groupName = var8;
        }
        if (!face2.destroyed && face2.lib != null && face2.groupName != null) {
            var lib3: SpriteLib = face2.lib;
            var groupName2: String = face2.groupName;
            var var58: LibGroup;
            if (groupName2 == null) {
                var58 = lib3.currentGroup;
            } else {
                var58 = lib3.groups.get(groupName2);
            }
            face2.group = var58;
            var lib2: SpriteLib = face2.lib;
            var groupName3: String = face2.groupName;
            var var60: LibGroup;
            if (groupName3 == null) {
                var60 = lib2.currentGroup;
            } else {
                var60 = lib2.groups.get(groupName3);
            }
            var var63: FrameData;
            if (var60 == null) {
                var63 = null;
            } else {
                var63 = var60.frames[0];
            }
            face2.frameData = var63;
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
