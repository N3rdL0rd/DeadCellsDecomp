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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.zdoor.TeleportZDoor);
    public static var __eclids: Array<Int> = [59846, 3929, 47977, 38538];

    public var isExit: Bool;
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

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, lockZDoor: Bool = false) {
        super(lvl, x, y, destMap, linkId, lockZDoor);
        this.visible = lockZDoor;
        this.lightVisible = this.visible;
        this.isExit = lockZDoor;
    }

    public override function initGfx(): Void {
        var var80: pr.Level;
        var bgLib: SpriteLib;
        var fdMap: FrameData;
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, this.backLayer, true, 0.85, Assets.gameElements.getNormalMapFromGroup("empty"));
        this.arrow = null;
        var cont: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        if (this.isExit) {
            if (this._level.from != null) {
                var80 = this._level.from;
            } else {
                var80 = this._level;
            }
            bgLib = var80.slib;
        } else {
            bgLib = Assets.common;
        }
        var var83: Null<Float> = 0.5;
        var var85: Null<Float> = 0.5;
        if (var85 == null) {
            var85 = 0.0;
        }
        if (var83 == null) {
            var83 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(bgLib, (this.isExit ? "PortalBackOut" : "PortalBackIn"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite2);
        }
        var pivot2: SpritePivot = hSprite2.pivot;
        pivot2.centerFactorX = cast(var83, Float);
        pivot2.centerFactorY = cast(var85, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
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
        cont.posChanged = true;
        cont.x = wid >> 1;
        cont.posChanged = true;
        cont.y = hei >> 1;
        this.root.addChild(cont);
        var var120: Null<Float> = 0.5;
        var var39: Null<Float> = 0.5;
        if (var39 == null) {
            var39 = 0.0;
        }
        if (var120 == null) {
            var120 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.fx, (this.isExit ? "portalExitRing" : "portalEnterRing"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var120, Float);
        pivot3.centerFactorY = cast(var39, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.ring = hSprite3;
        var var137: Null<Float> = 0.5;
        var var43: Null<Float> = 0.5;
        if (var43 == null) {
            var43 = 0.0;
        }
        if (var137 == null) {
            var137 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, (this.isExit ? "portalExitAdd" : "portalEnterAdd"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite);
        }
        var pivot4: SpritePivot = hSprite.pivot;
        pivot4.centerFactorX = cast(var137, Float);
        pivot4.centerFactorY = cast(var43, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.add = hSprite;
        this.add.blendMode = h2d.BlendMode.Add;
        var var154: Null<Float> = 0.5;
        var var48: Null<Float> = 0.5;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var154 == null) {
            var154 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var154, Float);
        pivot5.centerFactorY = cast(var48, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.displace1 = hSprite4;
        this.displace1.smooth = true;
        (cast this.displace1.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var var175: Null<Float> = 0.5;
        var var54: Null<Float> = 0.5;
        if (var54 == null) {
            var54 = 0.0;
        }
        if (var175 == null) {
            var175 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var175, Float);
        pivot6.centerFactorY = cast(var54, Float);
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
        var l: tool.EntityLight = super.createLight((this.isExit ? 16738336 : 3513087), cast 2, cast 13, 0.4);
        l.l.visibilityGroup = 1;
        l.globalAlpha = 0.0;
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
                this._level.fx.portalPart((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.floatingY, (this.isExit ? 16301458 : 8450041));
            }
        }
        var var91: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 20.0);
        this.add.alpha = 0.75 + var91 * 0.25;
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
        var var218: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.03;
        ring2.posChanged = true;
        ring2.scaleX = var218;
        var ring3: HSprite = this.ring;
        var var232: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.03;
        ring3.posChanged = true;
        ring3.scaleY = var232;
        var displace12: HSprite = this.displace1;
        var var239: Float = displace12.rotation + 0.01 * super.get_tmod();
        displace12.posChanged = true;
        displace12.rotation = var239;
        var displace13: HSprite = this.displace1;
        var var253: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 30.0) * 0.05;
        displace13.posChanged = true;
        displace13.scaleX = var253;
        var displace14: HSprite = this.displace1;
        var var267: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 20.0) * 0.05;
        displace14.posChanged = true;
        displace14.scaleY = var267;
        var displace22: HSprite = this.displace2;
        var var274: Float = displace22.rotation - 0.02 * super.get_tmod();
        displace22.posChanged = true;
        displace22.rotation = var274;
        var displace23: HSprite = this.displace2;
        var var288: Float = 1.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 50.0) * 0.05;
        displace23.posChanged = true;
        displace23.scaleX = var288;
        var displace24: HSprite = this.displace2;
        var var302: Float = 1.0 + Math.sin(Std.int(pr.Game.ME.ftime) / 50.0) * 0.05;
        displace24.posChanged = true;
        displace24.scaleY = var302;
        if (!this.lightVisible && this.visible) {
            this.lightVisible = true;
        }
        var l: tool.EntityLight = this.cachedLights[0];
        var lGlobalAlpha: Float = l.globalAlpha;
        var var319: Float = ((this.lightVisible ? 1 : 0) - l.globalAlpha) * 0.02;
        l.globalAlpha = lGlobalAlpha + var319;
        l.offY = this.floatingY;
    }

    public override function enter(h: en.Hero): Void {
        cine.LevelTransition.gotoSub(this.destMap, this.linkId);
    }

    public override function getCLID(): Int {
        return en.inter.zdoor.TeleportZDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isExit ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.lightVisible ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isExit");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lightVisible");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.zdoor.TeleportZDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isExit = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.lightVisible = input3.get(inPos3) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.TeleportZDoor.__eclids;
    }
}
