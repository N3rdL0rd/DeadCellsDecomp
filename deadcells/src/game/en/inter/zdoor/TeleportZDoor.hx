// This file has been completely decompiled.
package en.inter.zdoor;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.RedirectToDisplace;

class TeleportZDoor extends en.inter.ZDoor {
    @:generated public static var __eclids: Array<Int> = [59846, 3929, 47977, 38538];

    @:s public var isExit: Bool;
    @:s public var lightVisible: Bool;
    public var root: h2d.Mask;
    public var bg: HSprite;
    public var ring: HSprite;
    public var add: HSprite;
    public var displace1: HSprite;
    public var displace2: HSprite;
    public var alphaMap: h3d.shader.AlphaMap;
    public var alphaMapSU: Float;
    public var alphaMapSV: Float;
    public var alphaMapDU: Float;
    public var alphaMapDV: Float;
    public var floatingY: Float;
    public var varDX: Float;
    public var varDY: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, lockZDoor: Bool = false) {
        super(lvl, x, y, destMap, linkId, lockZDoor);
        this.visible = lockZDoor;
        this.lightVisible = this.visible;
        this.isExit = lockZDoor;
    }

    public override function initGfx(): Void {
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, this.backLayer, true, 0.85, Assets.gameElements.getNormalMapFromGroup("empty"));
        this.arrow = null;
        var cont: h2d.Object = new h2d.Object(null);
        var bgLib: SpriteLib;
        if (this.isExit) {
            var level2: pr.Level = (this._level.from != null ? this._level.from : this._level);
            bgLib = level2.slib;
        } else {
            bgLib = Assets.common;
        }
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite2: HSprite = new HSprite(bgLib, (this.isExit ? "PortalBackOut" : "PortalBackIn"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite2);
        }
        var pivot2: SpritePivot = hSprite2.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.bg = hSprite2;
        var assetsFx4: SpriteLib = Assets.fx;
        if (assetsFx4.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMap = new h3d.shader.AlphaMap(assetsFx4.pages[0].innerTex);
        (cast this.bg.addShader(this.alphaMap) : h3d.shader.AlphaMap);
        var wid: Int = this.bg.frameData.wid;
        var hei: Int = this.bg.frameData.hei;
        this.root = new h2d.Mask(wid, hei, null);
        this._level.scroller.addChildAt(this.root, Const.DP_ROOM_BACK);
        cont.x = wid >> 1;
        cont.y = hei >> 1;
        this.root.addChild(cont);
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.fx, (this.isExit ? "portalExitRing" : "portalEnterRing"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
        }
        this.ring = hSprite3;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, (this.isExit ? "portalExitAdd" : "portalEnterAdd"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite);
        }
        var pivot4: SpritePivot = hSprite.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.add = hSprite;
        this.add.blendMode = h2d.BlendMode.Add;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (__dcNs != null) {
            hSprite4.smooth = __dcNs;
        }
        this.displace1 = hSprite4;
        this.displace1.smooth = true;
        (cast this.displace1.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY5: Null<Float> = 0.5;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (__dcNs != null) {
            hSprite5.smooth = __dcNs;
        }
        this.displace2 = hSprite5;
        this.displace2.smooth = true;
        (cast this.displace2.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        if (bgLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var assetsFx5: SpriteLib = Assets.fx;
        if (assetsFx5.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapSU = bgLib.pages[0].width / assetsFx5.pages[0].width;
        if (bgLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapSV = bgLib.pages[0].height / assetsFx.pages[0].height;
        var get2: LibGroup = Assets.fx.groups.get("portalAlphaMap");
        var fdMap: FrameData = (get2 == null ? null : get2.frames[0]);
        var fdBg: FrameData = this.bg.frameData;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        if (bgLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapDU = fdMap.x / assetsFx2.pages[0].width - fdBg.x / bgLib.pages[0].width * this.alphaMapSU;
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        if (bgLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapDV = fdMap.y / assetsFx3.pages[0].height - fdBg.y / bgLib.pages[0].height * this.alphaMapSV;
        this.varDX = 0.0;
        this.varDY = 0.0;
        this.floatingY = 0.0;
        var l: tool.EntityLight = super.createLight((this.isExit ? 16738336 : 3513087), cast 2, cast 13, 0.4);
        l.l.visibilityGroup = 1;
        l.globalAlpha = 0.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.root.set_visible(this.visible);
        if (this.visible) {
            this.floatingY = Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 5.0;
            if (!this.cd._hasSetF(897581056, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.portalPart((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.floatingY, (this.isExit ? 16301458 : 8450041));
            }
        }
        var value: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 20.0);
        this.add.alpha = 0.75 + value * 0.25;
        this.varDX = ((this.cx + this.xr) * 24.0 - this._level.viewport.x) / 10.0;
        this.varDY = ((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this._level.viewport.y) / 10.0;
        var bg2: HSprite = this.bg;
        bg2.x = -this.varDX;
        bg2.y = -this.varDY - this.floatingY;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.varDX /= assetsFx.pages[0].width;
        this.varDY += this.floatingY;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.varDY /= assetsFx2.pages[0].height;
        var alphaMapUvDelta__: h3d.Vector = this.alphaMap.uvDelta;
        alphaMapUvDelta__.x = this.alphaMapDU - this.varDX;
        alphaMapUvDelta__.y = this.alphaMapDV - this.varDY;
        alphaMapUvDelta__.z = 0.0;
        alphaMapUvDelta__.w = 1.0;
        var alphaMapUvScale__: h3d.Vector = this.alphaMap.uvScale;
        alphaMapUvScale__.x = this.alphaMapSU;
        alphaMapUvScale__.y = this.alphaMapSV;
        alphaMapUvScale__.z = 0.0;
        alphaMapUvScale__.w = 1.0;
        var root: h2d.Mask = this.root;
        root.x = (this.cx + this.xr) * 24.0 - (this.root.width >> 1);
        root.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.floatingY - (this.root.height >> 1);
        var ring2: HSprite = this.ring;
        var scaleX: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.03;
        ring2.scaleX = scaleX;
        var ring3: HSprite = this.ring;
        var scaleY: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.03;
        ring3.scaleY = scaleY;
        var displace12: HSprite = this.displace1;
        var rotation: Float = displace12.rotation + 0.01 * super.get_tmod();
        displace12.rotation = rotation;
        var displace13: HSprite = this.displace1;
        var scaleX2: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.05;
        displace13.scaleX = scaleX2;
        var displace14: HSprite = this.displace1;
        var scaleY2: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.05;
        displace14.scaleY = scaleY2;
        var displace22: HSprite = this.displace2;
        var rotation2: Float = displace22.rotation - 0.02 * super.get_tmod();
        displace22.rotation = rotation2;
        var displace23: HSprite = this.displace2;
        var scaleX3: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 50.0) * 0.05;
        displace23.scaleX = scaleX3;
        var displace24: HSprite = this.displace2;
        var scaleY3: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 50.0) * 0.05;
        displace24.scaleY = scaleY3;
        if (!this.lightVisible && this.visible) {
            this.lightVisible = true;
        }
        var l: tool.EntityLight = this.cachedLights[0];
        var lGlobalAlpha: Float = l.globalAlpha;
        var value2: Float = ((this.lightVisible ? 1 : 0) - l.globalAlpha) * 0.02;
        l.globalAlpha = lGlobalAlpha + value2;
        l.offY = this.floatingY;
    }

    public override function enter(h: en.Hero): Void {
        cine.LevelTransition.gotoSub(this.destMap, this.linkId);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.TeleportZDoor.__eclids;
    }
}
