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
    @:generated public static var __eclids: Array<Int> = [40749, 56468, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y, i);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "vaniaAltar");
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
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        this.isEnabled = false;
        super.removeAllLights(false);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "vaniaAltar", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.off = hSprite;
        this._level.scroller.addChildAt(this.off, this.curLayer);
        var offNrmShader: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/gameElements_n.png", hxd.res.Image); }) : hxd.res.Image)));
        (cast this.off.addShader(offNrmShader) : NormalMap);
        this.off.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.off, "MainProps");
        super.minimapTracking();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.x = (this.cx + this.xr) * 24.0;
            var icon3: Icon = this.icon;
            var y: Float = super.get_headY() + 8.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 20.0) * 2.0;
            icon3.y = y;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.VaniaAltar.__eclids;
    }
}
