// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.RedirectToDisplace;
class Portal extends en.Interactive {
    public static var __eclids: Array<Int> = [45184, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Portal);

    public var destMap: LevelMap;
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
        var var74: pr.Level;
        var bgLib: SpriteLib;
        var fdMap: FrameData;
        super.initGfx();
        var cont: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        if (this.isExit) {
            if (this._level.from != null) {
                var74 = this._level.from;
            } else {
                var74 = this._level;
            }
            bgLib = var74.slib;
        } else {
            bgLib = Assets.common;
        }
        var var9: Null<Float> = 0.5;
        var var10: Null<Float> = 0.5;
        if (var10 == null) {
            var10 = 0.0;
        }
        if (var9 == null) {
            var9 = 0.0;
        }
        var hSprite: HSprite = new HSprite(bgLib, (this.isExit ? "PortalBackOut" : "PortalBackIn"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var9, Float);
        pivot2.centerFactorY = cast(var10, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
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
        cont.posChanged = true;
        cont.x = wid >> 1;
        cont.posChanged = true;
        cont.y = hei >> 1;
        this.root.addChild(cont);
        var var104: Null<Float> = 0.5;
        var var37: Null<Float> = 0.5;
        if (var37 == null) {
            var37 = 0.0;
        }
        if (var104 == null) {
            var104 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.fx, (this.isExit ? "portalExitRing" : "portalEnterRing"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var104, Float);
        pivot3.centerFactorY = cast(var37, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.ring = hSprite3;
        var var121: Null<Float> = 0.5;
        var var41: Null<Float> = 0.5;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var121 == null) {
            var121 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, (this.isExit ? "portalExitAdd" : "portalEnterAdd"), 0, null);
        if (cont != null) {
            cont.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var121, Float);
        pivot4.centerFactorY = cast(var41, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.add = hSprite2;
        this.add.blendMode = h2d.BlendMode.Add;
        var var138: Null<Float> = 0.5;
        var var46: Null<Float> = 0.5;
        if (var46 == null) {
            var46 = 0.0;
        }
        if (var138 == null) {
            var138 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var138, Float);
        pivot5.centerFactorY = cast(var46, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.displace1 = hSprite4;
        this.displace1.smooth = true;
        (cast this.displace1.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var var159: Null<Float> = 0.5;
        var var52: Null<Float> = 0.5;
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var159 == null) {
            var159 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.fxDisplace, "dispFire", 0, null);
        if (cont != null) {
            cont.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var159, Float);
        pivot6.centerFactorY = cast(var52, Float);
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
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.alphaMapSV = bgLib.pages[0].height / assetsFx2.pages[0].height;
        var get2: LibGroup = Assets.fx.groups.get("portalAlphaMap");
        if (get2 == null) {
            fdMap = null;
        } else {
            fdMap = get2.frames[0];
        }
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
        e.addActivate(GetText.inlineL113(Lang.t, "Traverser", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var7: Room;
        var var8: LevelMap;
        super.onActivate(by, lp);
        if (this.visible) {
            if (this._level.isSecret) {
                if (this._level == null) {
                    var7 = null;
                } else {
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    var7 = var8.getRoomAt(this.cx, this.cy);
                }
                if (var7.rType == "Exit") {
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
        var root2: h2d.Mask = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
        }
        this.root = null;
    }

    public function close(): Void {
        this._level.fx.portalClosed((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14849133);
        var var9: Null<Float> = 0.25;
        var var10: Null<Float> = cast 1;
        if (var10 == null) {
            var10 = 0.1;
        }
        if (var9 == null) {
            var9 = 0.35;
        }
        this._level.fx.customMask(14849133, cast(var9, Float), 0.04, cast(var10, Float), cast(var10, Float) * 1.5, null);
        this._level.viewport.shakeS(0.7, 0.7, 1.5);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/portal_depop.wav", hxd.res.Sound) : hxd.res.Sound), null);
        super.destroy();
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Portal.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Portal.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.destMap);
        var var5: Int = (this.isExit ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
        var var16: Int = (this.lightVisible ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var16;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("destMap");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.LevelMap"));
        schema.fieldsNames.push("isExit");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lightVisible");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Portal.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.destMap = (cast __ctx.getRef(LevelMap, LevelMap.__clid) : LevelMap);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isExit = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.lightVisible = input3.get(inPos3) != 0;
    }
}
