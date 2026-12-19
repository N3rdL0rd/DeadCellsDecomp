// This file has been completely decompiled.
package en.inter;

import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
import ui.Tooltip;
import ui.icon.Icon;

class VaniaAltar extends en.inter.ItemAltar {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.VaniaAltar);
    public static var __eclids: Array<Int> = [40749, 56468, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y, i);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "vaniaAltar") {
            spr2.groupName = "vaniaAltar";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var51: LibGroup;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var51 == null) {
                var21 = null;
            } else {
                var21 = var51.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        super.removeAllLights(false);
        super.createConfLight("VaniaAltar").offY = -5.0;
    }

    public override function onFocus(): Void {
        if (this.isEnabled) {
            var tooltip: Tooltip = super.createLargeTip(null);
            tooltip.title(GetText.inlineL113(Lang.t, "Artefact inconnu", null));
            tooltip.activate(GetText.inlineL113(Lang.t, "Ramasser", null), null, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!lp) {
            this.disable(true);
        }
    }

    public override function disable(isPicked: Bool): Void {
        if (!this.isEnabled) {
            return;
        }
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
        }
        this.isEnabled = false;
        super.removeAllLights(false);
        var var7: Null<Float> = 0.5;
        var var9: Null<Float> = cast 1;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var7 == null) {
            var7 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "vaniaAltar", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var7, Float);
        pivot2.centerFactorY = cast(var9, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.off = hSprite;
        this._level.scroller.addChildAt(this.off, this.curLayer);
        var offNrmShader: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        (cast this.off.addShader(offNrmShader) : NormalMap);
        this.off.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.off, "MainProps");
        super.minimapTracking();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.posChanged = true;
            icon2.x = (this.cx + this.xr) * 24.0;
            var icon3: Icon = this.icon;
            var var9: Float = super.get_headY() + 8.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 20.0) * 2.0;
            icon3.posChanged = true;
            icon3.y = var9;
        }
    }

    public override function getCLID(): Int {
        return en.inter.VaniaAltar.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.VaniaAltar.__eclids;
    }
}
