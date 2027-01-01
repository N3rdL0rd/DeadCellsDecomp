// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.RedirectToDisplace;

class Portal extends en.Interactive {
    public static var __eclids: Array<Int> = [45184, 47977, 38538];

    @:s public var destMap: LevelMap;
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

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, isExit: Bool = false) {
        super(lvl, x, y);
        this.destMap = destMap;
        this.isExit = isExit;
        this.hei = 120.0;
        super.disableAllPhysics();
        this.lightVisible = false;
        this.activationPriority = 1.0;
        this.visible = false;
    }

    public override function initGfx(): Void {
        var level2: pr.Level;
        var bgLib: SpriteLib;
        var fdMap: FrameData;
        super.initGfx();
        var cont: h2d.Object = new h2d.Object(null);
        if (this.isExit) {
            level2 = (this._level.from != null ? this._level.from : this._level);
            bgLib = level2.slib;
        } else {
            bgLib = Assets.common;
        }
        var hSprite: HSprite = bgLib.h_get((this.isExit ? "PortalBackOut" : "PortalBackIn"), 0.5, 0.5, cont);
        this.bg = hSprite;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMap = new h3d.shader.AlphaMap(assetsFx.pages[0].innerTex);
        (cast this.bg.addShader(this.alphaMap) : h3d.shader.AlphaMap);
        var wid: Int = this.bg.frameData.wid;
        var hei: Int = this.bg.frameData.hei;
        this.root = new h2d.Mask(wid, hei, null);
        this._level.scroller.addChildAt(this.root, Const.DP_ROOM_BACK);
        cont.x = wid >> 1;
        cont.y = hei >> 1;
        this.root.addChild(cont);
        var hSprite3: HSprite = Assets.fx.h_get((this.isExit ? "portalExitRing" : "portalEnterRing"), 0.5, 0.5, cont);
        this.ring = hSprite3;
        var hSprite2: HSprite = Assets.fx.h_get((this.isExit ? "portalExitAdd" : "portalEnterAdd"), 0.5, 0.5, cont);
        this.add = hSprite2;
        this.add.blendMode = h2d.BlendMode.Add;
        var hSprite4: HSprite = Assets.fxDisplace.h_get("dispFire", 0.5, 0.5, cont);
        this.displace1 = hSprite4;
        this.displace1.smooth = true;
        (cast this.displace1.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var hSprite5: HSprite = Assets.fxDisplace.h_get("dispFire", 0.5, 0.5, cont);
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
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapSV = bgLib.pages[0].height / assetsFx2.pages[0].height;
        var group: LibGroup = Assets.fx.groups.get("portalAlphaMap");
        fdMap = (group == null ? null : group.frames[0]);
        var fdBg: FrameData = this.bg.frameData;
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        if (bgLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapDU = fdMap.x / assetsFx3.pages[0].width - fdBg.x / bgLib.pages[0].width * this.alphaMapSU;
        var assetsFx4: SpriteLib = Assets.fx;
        if (assetsFx4.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        if (bgLib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapDV = fdMap.y / assetsFx4.pages[0].height - fdBg.y / bgLib.pages[0].height * this.alphaMapSV;
        this.varDX = 0.0;
        this.varDY = 0.0;
        this.floatingY = 0.0;
        var l: tool.EntityLight = super.createLight((this.isExit ? 16738336 : 3513087), cast 2, cast 13, 0.4);
        l.l.visibilityGroup = 1;
        l.globalAlpha = 0.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.root != null) {
            this.root.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.visible) {
            HUD.ME.minimap.track(this, 16744448, "minimapSecret" + (this.isExit ? "Exit" : "Enter"), null, null, null, null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.visible && super.canBeActivated(by) && this.destMap != null;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Traverser"), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.visible) {
            if (this._level.isSecret) {
                var roomAt: Room;
                if (this._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt = levelMap.getRoomAt(this.cx, this.cy);
                }
                if (roomAt.rType == "Exit") {
                    this._level.slm.success();
                }
            }
            cine.LevelTransition.gotoSub(this.destMap, null);
        }
    }

    public function show(): Void {
        this.lightVisible = true;
        this.visible = true;
        this.minimapTracking();
    }

    public override function dispose(): Void {
        super.dispose();
        var root: h2d.Mask = this.root;
        if (root != null && root.parent != null) {
            root.parent.removeChild(root);
        }
        this.root = null;
    }

    public function close(): Void {
        this._level.fx.portalClosed((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14849133);
        var value: Null<Float> = 0.25;
        var value2: Null<Float> = cast 1;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(14849133, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this._level.viewport.shakeS(0.7, 0.7, 1.5);
        var la: Audio = Audio.ME;
        la.playUIEvent(hxd.Res.sfx.inter.portal_depop, null);
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.root.set_visible(this.visible);
        if (this.visible) {
            this.floatingY = Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 5.0;
            if (!this.cd.hasSetS("portalFx", 0.03, false)) {
                this._level.fx.portalPart((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.floatingY, (this.isExit ? 16301458 : 8450041));
            }
        }
        var cosVal: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 20.0);
        this.add.alpha = 0.75 + cosVal * 0.25;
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Portal.__eclids;
    }
}
