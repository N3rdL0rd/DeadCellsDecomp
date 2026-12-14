// This file has been completely decompiled.
package en.inter.exit;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.RedirectToDisplace;
class TeleportExit extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.TeleportExit);
    public static var __eclids: Array<Int> = [32011, 52268, 47977, 38538];

    public var lightVisible: Bool;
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

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>) {
        super(lvl, x, y, destLevel, _destName, _destColor);
        this.hei = 108.0;
        this.visible = false;
        this.lightVisible = false;
    }

    public override function initGfx(): Void {
        var fdMap: FrameData;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_ROOM_WALLS, true, 0.85, Assets.common.getNormalMapFromGroup("empty"));
        this.lightTip = null;
        var cont: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        var bgLib: SpriteLib = Assets.common;
        var var80: Null<Float> = 0.5;
        var var82: Null<Float> = 0.5;
        if (var82 == null) {
            var82 = 0.0;
        }
        if (var80 == null) {
            var80 = 0.0;
        }
        var hSprite: HSprite = new HSprite(bgLib, "PortalBackIn", 0, null);
        if (cont != null) {
            cont.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var80, Float);
        pivot2.centerFactorY = cast(var82, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.bg = hSprite;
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
        cont.posChanged = true;
        cont.x = wid >> 1;
        cont.posChanged = true;
        cont.y = hei >> 1;
        this.root.addChild(cont);
        var var115: Null<Float> = 0.5;
        var var40: Null<Float> = 0.5;
        if (var40 == null) {
            var40 = 0.0;
        }
        if (var115 == null) {
            var115 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.fx, "portalEnterRing", 0, null);
        if (cont != null) {
            cont.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var115, Float);
        pivot3.centerFactorY = cast(var40, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.ring = hSprite3;
        var var131: Null<Float> = 0.5;
        var var44: Null<Float> = 0.5;
        if (var44 == null) {
            var44 = 0.0;
        }
        if (var131 == null) {
            var131 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, "portalEnterAdd", 0, null);
        if (cont != null) {
            cont.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var131, Float);
        pivot4.centerFactorY = cast(var44, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.add = hSprite2;
        this.add.blendMode = h2d.BlendMode.Add;
        var var147: Null<Float> = 0.5;
        var var49: Null<Float> = 0.5;
        if (var49 == null) {
            var49 = 0.0;
        }
        if (var147 == null) {
            var147 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var147, Float);
        pivot5.centerFactorY = cast(var49, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.displace1 = hSprite4;
        this.displace1.smooth = true;
        (cast this.displace1.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var var168: Null<Float> = 0.5;
        var var55: Null<Float> = 0.5;
        if (var55 == null) {
            var55 = 0.0;
        }
        if (var168 == null) {
            var168 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var168, Float);
        pivot6.centerFactorY = cast(var55, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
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
        if (get2 == null) {
            fdMap = null;
        } else {
            fdMap = get2.frames[0];
        }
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
        var l: tool.EntityLight = super.createLight(3513087, cast 2, cast 13, 0.4);
        l.l.visibilityGroup = 1;
        l.globalAlpha = 0.0;
    }

    public override function getDestName(): String {
        return Lang.t.untranslated("");
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        cine.LevelTransition.goto(this.destLevel);
    }

    public override function postUpdate(): Void {
        var var13: Bool;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        this.root.set_visible(this.visible);
        if (this.visible) {
            this.floatingY = Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 5.0;
            var cd2: tool.Cooldown = this.cd;
            var var44: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(897581056)) {
                var13 = true;
            } else {
                var49 = Math.ffloor(var44 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(897581056);
                if (get2 == null || var49 >= get2.frames || !false) {
                    if (var49 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(897581056, var49);
                            cd2.fastCheck.set(897581056, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            if (!var13) {
                this._level.fx.portalPart((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.floatingY, 8450041);
            }
        }
        var var90: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 20.0);
        this.add.alpha = 0.75 + var90 * 0.25;
        this.varDX = ((this.cx + this.xr) * 24.0 - this._level.viewport.x) / 10.0;
        this.varDY = ((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this._level.viewport.y) / 10.0;
        var bg2: HSprite = this.bg;
        bg2.posChanged = true;
        bg2.x = -this.varDX;
        bg2.posChanged = true;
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
        var alphaMapUvDelta__: h3d.Vector = this.alphaMap.uvDelta__;
        alphaMapUvDelta__.x = this.alphaMapDU - this.varDX;
        alphaMapUvDelta__.y = this.alphaMapDV - this.varDY;
        alphaMapUvDelta__.z = 0.0;
        alphaMapUvDelta__.w = 1.0;
        var alphaMapUvScale__: h3d.Vector = this.alphaMap.uvScale__;
        alphaMapUvScale__.x = this.alphaMapSU;
        alphaMapUvScale__.y = this.alphaMapSV;
        alphaMapUvScale__.z = 0.0;
        alphaMapUvScale__.w = 1.0;
        var root2: h2d.Mask = this.root;
        root2.posChanged = true;
        root2.x = (this.cx + this.xr) * 24.0 - (this.root.width >> 1);
        root2.posChanged = true;
        root2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.floatingY - (this.root.height >> 1);
        var ring2: HSprite = this.ring;
        var var217: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.03;
        ring2.posChanged = true;
        ring2.scaleX = var217;
        var ring3: HSprite = this.ring;
        var var231: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.03;
        ring3.posChanged = true;
        ring3.scaleY = var231;
        var displace12: HSprite = this.displace1;
        var var238: Float = displace12.rotation + 0.01 * super.get_tmod();
        displace12.posChanged = true;
        displace12.rotation = var238;
        var displace13: HSprite = this.displace1;
        var var252: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.05;
        displace13.posChanged = true;
        displace13.scaleX = var252;
        var displace14: HSprite = this.displace1;
        var var266: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.05;
        displace14.posChanged = true;
        displace14.scaleY = var266;
        var displace22: HSprite = this.displace2;
        var var273: Float = displace22.rotation - 0.02 * super.get_tmod();
        displace22.posChanged = true;
        displace22.rotation = var273;
        var displace23: HSprite = this.displace2;
        var var287: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 50.0) * 0.05;
        displace23.posChanged = true;
        displace23.scaleX = var287;
        var displace24: HSprite = this.displace2;
        var var301: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 50.0) * 0.05;
        displace24.posChanged = true;
        displace24.scaleY = var301;
        if (!this.lightVisible && this.visible) {
            this.lightVisible = true;
        }
        var l: tool.EntityLight = this.cachedLights[0];
        var lGlobalAlpha: Float = l.globalAlpha;
        var var318: Float = ((this.lightVisible ? 1 : 0) - l.globalAlpha) * 0.02;
        l.globalAlpha = lGlobalAlpha + var318;
        l.offY = this.floatingY;
    }

    public override function getCLID(): Int {
        return en.inter.exit.TeleportExit.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.lightVisible ? 1 : 0);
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
        schema.fieldsNames.push("lightVisible");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.exit.TeleportExit.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.lightVisible = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.TeleportExit.__eclids;
    }
}
