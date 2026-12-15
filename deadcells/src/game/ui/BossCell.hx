// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class BossCell extends Pkg_libs_Process {
    public var hasShineFx: Bool;
    public var inTube: Bool;
    public var wid: Int;
    public var backSmoke: Array<HSprite>;
    public var cores: Array<HSprite>;
    public var coreLight: HSprite;
    public var phong: HSprite;
    public var id: Int;
    public var fxAddSb: h2d.SpriteBatch;
    public var fxNormalSb: h2d.SpriteBatch;
    public var fxPool: ParticlePool;
    public var isVisible: Bool;

    public function new(p: Pkg_libs_Process) {
        var var29: Null<Int>;
        var var31: Null<Float>;
        var var32: Null<Float>;
        var root2: h2d.Layers;
        var e: HSprite;
        var ePivot: SpritePivot;
        var eColor: h3d.Vector;
        var var86: Null<Float>;
        var var39: Int;
        var var121: Null<Int>;
        var var123: Null<Float>;
        var var125: Null<Float>;
        var root3: h2d.Layers;
        var ePivot2: SpritePivot;
        var eColor2: h3d.Vector;
        var var148: Null<Float>;
        var var157: Int;
        this.inTube = false;
        this.hasShineFx = true;
        super(p);
        super.createRoot(null);
        this.id = Std.random(9999);
        this.wid = Assets.gameElements.getTile("cytoplasm", 0, (null : libs.heaps.slib.TileFlipMode)).width;
        var coreColor: Int = 5645459;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxNormalSb = new h2d.SpriteBatch(assetsFx2.pages[0], this.root);
        this.fxNormalSb.hasRotationScale = true;
        this.fxNormalSb.blendMode = h2d.BlendMode.Add;
        this.fxNormalSb.smooth = false;
        var var67: Array<HSprite> = ([] : Array<HSprite>);
        var67[4] = cast null;
        this.backSmoke = var67;
        var var17: Int = this.backSmoke.length;
        for (i in 0...var17) {
            var29 = 0;
            var31 = 0.5;
            var32 = 0.5;
            root2 = this.root;
            if (var32 == null) {
                var32 = 0.0;
            }
            if (var31 == null) {
                var31 = 0.0;
            }
            if (var29 == null) {
                var29 = 0;
            }
            e = new HSprite(Assets.fx, "fxBlurrySmoke", var29, null);
            if (root2 != null) {
                root2.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var31, Float);
            ePivot.centerFactorY = cast(var32, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            var zzSmooth0: Null<Bool> = null;
            if (zzSmooth0 != null) {
                e.smooth = zzSmooth0;
            }
            this.backSmoke[i] = e;
            eColor = e.color;
            var86 = 1.0;
            if (var86 == null) {
                var86 = 1.0;
            }
            var39 = Std.int(cast(var86, Float) * 255.0);
            var39 = var39 << 24;
            var39 = var39 | 7929859;
            eColor.x = (var39 >> 16 & 255) / 255.0;
            eColor.y = (var39 >> 8 & 255) / 255.0;
            eColor.z = (var39 & 255) / 255.0;
            eColor.w = (var39 >>> 24) / 255.0;
        }
        var var117: Array<HSprite> = ([] : Array<HSprite>);
        var117[2] = cast null;
        this.cores = var117;
        var17 = this.cores.length;
        for (i in 0...var17) {
            var121 = 0;
            var123 = 0.5;
            var125 = 0.5;
            root3 = this.root;
            if (var125 == null) {
                var125 = 0.0;
            }
            if (var123 == null) {
                var123 = 0.0;
            }
            if (var121 == null) {
                var121 = 0;
            }
            e = new HSprite(Assets.gameElements, "nucleus", var121, null);
            if (root3 != null) {
                root3.addChild(e);
            }
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = cast(var123, Float);
            ePivot2.centerFactorY = cast(var125, Float);
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            var zzSmooth1: Null<Bool> = null;
            if (zzSmooth1 != null) {
                e.smooth = zzSmooth1;
            }
            this.cores[i] = e;
            eColor2 = e.color;
            var148 = 1.0;
            if (var148 == null) {
                var148 = 1.0;
            }
            var157 = Std.int(cast(var148, Float) * 255.0) << 24 | coreColor;
            eColor2.x = (var157 >> 16 & 255) / 255.0;
            eColor2.y = (var157 >> 8 & 255) / 255.0;
            eColor2.z = (var157 & 255) / 255.0;
            eColor2.w = (var157 >>> 24) / 255.0;
            e.alpha = 0.5;
        }
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxAddSb = new h2d.SpriteBatch(assetsFx3.pages[0], this.root);
        this.fxAddSb.blendMode = h2d.BlendMode.Add;
        this.fxAddSb.hasRotationScale = true;
        this.fxAddSb.smooth = false;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxPool = new ParticlePool(assetsFx.pages[0], 256, 30);
        var var206: Null<Int> = 0;
        var var208: Null<Float> = 0.5;
        var var210: Null<Float> = 0.5;
        var root4: h2d.Layers = this.root;
        if (var210 == null) {
            var210 = 0.0;
        }
        if (var208 == null) {
            var208 = 0.0;
        }
        if (var206 == null) {
            var206 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "nucleusCore", var206, null);
        if (root4 != null) {
            root4.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var208, Float);
        pivot2.centerFactorY = cast(var210, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite.smooth = zzSmooth2;
        }
        this.coreLight = hSprite;
        this.coreLight.blendMode = h2d.BlendMode.Add;
        var coreLightColor: h3d.Vector = this.coreLight.color;
        var var232: Null<Float> = 1.0;
        if (var232 == null) {
            var232 = 1.0;
        }
        var17 = Std.int(cast(var232, Float) * 255.0) << 24 | coreColor;
        coreLightColor.x = (var17 >> 16 & 255) / 255.0;
        coreLightColor.y = (var17 >> 8 & 255) / 255.0;
        coreLightColor.z = (var17 & 255) / 255.0;
        coreLightColor.w = (var17 >>> 24) / 255.0;
        var var262: Null<Int> = 0;
        var var264: Null<Float> = 0.5;
        var var266: Null<Float> = 0.5;
        var root5: h2d.Layers = this.root;
        if (var266 == null) {
            var266 = 0.0;
        }
        if (var264 == null) {
            var264 = 0.0;
        }
        if (var262 == null) {
            var262 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "nucleusPhong", var262, null);
        if (root5 != null) {
            root5.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var264, Float);
        pivot3.centerFactorY = cast(var266, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite2.smooth = zzSmooth3;
        }
        this.phong = hSprite2;
        this.isVisible = true;
    }

    public function fxNucleus(): Void {
        var s: Float;
        var n: Int = 0;
        var assetsFxTile: tool.FxTileCache;
        var var12: Array<tool.FxTileCache.FxTile>;
        var var14: tool.FxTileCache.FxTile;
        var p: HParticle;
        var var41: Float;
        var var46: Float;
        var var27: Float;
        var var60: Float;
        var var68: Float;
        var var80: Float;
        var var85: Float;
        var var86: Float;
        var assetsFxTile2: tool.FxTileCache;
        var var143: Array<tool.FxTileCache.FxTile>;
        var var147: tool.FxTileCache.FxTile;
        var var163: Float;
        var var169: Float;
        var var170: Float;
        var var185: Float;
        var var194: Float;
        var var207: Float;
        var var213: Float;
        var var214: Float;
        var assetsFxTile3: tool.FxTileCache;
        var var281: Array<tool.FxTileCache.FxTile>;
        var var283: tool.FxTileCache.FxTile;
        var var299: Float;
        var var305: Float;
        var var306: Float;
        var var321: Float;
        var var330: Float;
        var var343: Float;
        var var349: Float;
        var var350: Float;
        if (this.hasShineFx) {
            s = 0.4;
            for (i in 0...n) {
                assetsFxTile = Assets.fxTile;
                var12 = cast assetsFxTile._fxLongLine;
                var14 = assetsFxTile._fxLongLine[Std.random(assetsFxTile._fxLongLine.length)];
                p = this.fxPool.alloc(this.fxNormalSb, var14, 0.0, 0.0, false, null, null);
                var41 = 16777215 >>> 16;
                var46 = ((15799836 >>> 16) - var41) * 1.0;
                var27 = var41 + var46;
                p.r = Std.int((var41 + var46 > 0.0 ? var27 + 0.5 : (var27 < 0.0 ? var27 - 0.5 : 0.0))) / 255.0;
                var60 = 16777215 >>> 8 & 255;
                var68 = var60 + ((15799836 >>> 8 & 255) - var60) * 1.0;
                p.g = Std.int((var68 > 0.0 ? var68 + 0.5 : (var68 < 0.0 ? var68 - 0.5 : 0.0))) / 255.0;
                var80 = 16777215 & 255;
                var85 = ((15799836 & 255) - var80) * 1.0;
                var86 = var80 + var85;
                p.b = Std.int((var80 + var85 > 0.0 ? var86 + 0.5 : (var86 < 0.0 ? var86 - 0.5 : 0.0))) / 255.0;
                p.rotation = this.ftime * 0.2 + 6.28 * i / (cast 3) + Math.random() * 0.3 * (Std.random(2) * 2 - 1);
                p.scaleX = 0.8;
                p.dsX = 0.1 + Math.random() * 0.04999999999999999;
                p.dsFrict = 0.97 + Math.random() * 0.010000000000000009;
                p.scaleXMul = 0.97 + Math.random() * 0.020000000000000018;
                p.set_lifeS(0.3 + Math.random() * 0.10000000000000003);
            }
        }
        s = 0.45;
        n = 2;
        for (i in 0...n) {
            assetsFxTile2 = Assets.fxTile;
            var143 = cast assetsFxTile2._fxSpikedCircle;
            var147 = assetsFxTile2._fxSpikedCircle[Std.random(assetsFxTile2._fxSpikedCircle.length)];
            p = this.fxPool.alloc(this.fxAddSb, var147, 0.0, 0.0, false, null, null);
            var163 = 16777215 >>> 16;
            var169 = ((16693302 >>> 16) - var163) * 1.0;
            var170 = var163 + var169;
            p.r = Std.int((var163 + var169 > 0.0 ? var170 + 0.5 : (var170 < 0.0 ? var170 - 0.5 : 0.0))) / 255.0;
            var185 = 16777215 >>> 8 & 255;
            var194 = var185 + ((16693302 >>> 8 & 255) - var185) * 1.0;
            p.g = Std.int((var194 > 0.0 ? var194 + 0.5 : (var194 < 0.0 ? var194 - 0.5 : 0.0))) / 255.0;
            var207 = 16777215 & 255;
            var213 = ((16693302 & 255) - var207) * 1.0;
            var214 = var207 + var213;
            p.b = Std.int((var207 + var213 > 0.0 ? var214 + 0.5 : (var214 < 0.0 ? var214 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.14999999999999997, 0.0, 0.06);
            p.scaleX = s * (1.0 + 0.1 * Math.cos(this.id + i * 0.9 + this.ftime * 0.1));
            p.scaleY = s * (1.0 + 0.1 * Math.sin(this.id + i * 0.9 + this.ftime * 0.1));
            p.rotation = this.id + this.ftime * 0.01 * (i % 2 == 0 ? 1 : -1);
            p.set_lifeS(0.1);
        }
        var s1: Int = 1;
        n = 2;
        for (i in 0...n) {
            assetsFxTile3 = Assets.fxTile;
            var281 = cast assetsFxTile3._fxNucleusSkin;
            var283 = assetsFxTile3._fxNucleusSkin[Std.random(assetsFxTile3._fxNucleusSkin.length)];
            p = this.fxPool.alloc(this.fxAddSb, var283, 0.0, 0.0, false, null, null);
            var299 = 16777215 >>> 16;
            var305 = ((16004143 >>> 16) - var299) * 1.0;
            var306 = var299 + var305;
            p.r = Std.int((var299 + var305 > 0.0 ? var306 + 0.5 : (var306 < 0.0 ? var306 - 0.5 : 0.0))) / 255.0;
            var321 = 16777215 >>> 8 & 255;
            var330 = var321 + ((16004143 >>> 8 & 255) - var321) * 1.0;
            p.g = Std.int((var330 > 0.0 ? var330 + 0.5 : (var330 < 0.0 ? var330 - 0.5 : 0.0))) / 255.0;
            var343 = 16777215 & 255;
            var349 = ((16004143 & 255) - var343) * 1.0;
            var350 = var343 + var349;
            p.b = Std.int((var343 + var349 > 0.0 ? var350 + 0.5 : (var350 < 0.0 ? var350 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((this.inTube ? 0.5 : 1.0) * (0.25 + Math.random() * 0.09999999999999998), 0.0, 0.06);
            p.scaleX = s1 * (1.0 + 0.1 * Math.cos(this.ftime * 0.05 + i * 0.1));
            p.scaleY = s1 * (1.0 + 0.1 * Math.sin(this.ftime * 0.05 + i * 0.1));
            p.rotation = this.id + this.ftime * 0.01 + i * 0.15;
            p.set_lifeS(0.06);
        }
    }

    public function fxPlanets(): Void {
        var z: Float;
        var assetsFxTile: tool.FxTileCache;
        var var20: Array<tool.FxTileCache.FxTile>;
        var var22: tool.FxTileCache.FxTile;
        var var57: Float;
        var var67: Float;
        var p: HParticle;
        var r: Int = 14;
        var a: Float = this.id + this.ftime * 0.09;
        var count: Int = (this.inTube ? 1 : 5);
        for (j in 0...count) {
            for (i in 0...8) {
                a = this.id + a + i * 0.1 + j / count * 6.28;
                z = 0.5 + 0.5 * Math.cos(a - 1.57);
                assetsFxTile = Assets.fxTile;
                var20 = cast assetsFxTile._fxDotWhite;
                var22 = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
                var57 = Math.cos(a) * r;
                var67 = Math.sin(a + j * 1.5 + this.ftime * 0.01) * r;
                p = this.fxPool.alloc(this.fxAddSb, var22, var57, var67, false, null, null);
                p.colorAnimS(16754176, 2442170, 0.1 + Math.random() * 0.1);
                p.setFadeS(0.1 + 0.4 * z * (1.0 - i * 0.15), 0.0, 0.15);
                p.scaleX = p.scaleY = 1.0 + 0.8 * z;
                p.set_lifeS(0.12);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.fxPool.dispose();
        this.fxPool = null;
        this.backSmoke = null;
        this.cores = null;
        this.coreLight = null;
    }

    public override function postUpdate(): Void {
        var e: HSprite;
        var var99: Float;
        var var127: Float;
        var var138: Float;
        var var150: Float;
        var var26: Bool;
        var var188: CdInst;
        super.postUpdate();
        if (!this.isVisible) {
            return;
        }
        this.fxPool.update(this.tmod * 0.5, null);
        var x: Int = 0;
        var y: Int = 0;
        var phong2: HSprite = this.phong;
        phong2.posChanged = true;
        phong2.x = x;
        phong2.posChanged = true;
        phong2.y = y;
        var phong3: HSprite = this.phong;
        var var46: Float = 0.9 + 0.1 * Math.cos(this.ftime * 0.04);
        phong3.posChanged = true;
        phong3.scaleX = var46;
        var phong4: HSprite = this.phong;
        phong4.posChanged = true;
        phong4.scaleY = 1.0 / this.phong.scaleX;
        var coreLight2: HSprite = this.coreLight;
        coreLight2.posChanged = true;
        coreLight2.x = x;
        coreLight2.posChanged = true;
        coreLight2.y = y;
        this.coreLight.set_visible(this.hasShineFx && !this.inTube);
        var var67: Float = 0.7 + Math.random() * 0.30000000000000004;
        this.coreLight.alpha = var67 * (this.inTube ? 0.3 : 1.0);
        var coreLight3: HSprite = this.coreLight;
        var var77: Float = 1.8 + Math.random() * 0.19999999999999996;
        coreLight3.posChanged = true;
        coreLight3.scaleX = var77;
        var coreLight4: HSprite = this.coreLight;
        var var84: Float = 0.9 + Math.random() * 0.09999999999999998;
        coreLight4.posChanged = true;
        coreLight4.scaleY = var84;
        var backSmokeLength: Int = this.backSmoke.length;
        for (i in 0...backSmokeLength) {
            e = this.backSmoke[i];
            e.posChanged = true;
            e.x = x;
            e.posChanged = true;
            e.y = y;
            var99 = (this.inTube ? 0.7 : 0.85) + 0.1 * Math.cos(this.id + this.ftime * 0.02);
            e.posChanged = true;
            e.scaleX = var99;
            e.posChanged = true;
            e.scaleY = var99;
            e.posChanged = true;
            e.rotation += 0.001 + 0.003 * i;
            e.alpha = (this.inTube ? 0.2 : 0.45);
        }
        var coresLength: Int = this.cores.length;
        for (i in 0...coresLength) {
            e = this.cores[i];
            var127 = Math.cos(i * 2 + this.ftime * 0.03);
            e.posChanged = true;
            e.x = x + var127;
            var138 = Math.sin(i * 2 + this.ftime * 0.03);
            e.posChanged = true;
            e.y = y + var138;
            var150 = Math.cos(this.id + i + this.ftime * 0.1);
            e.posChanged = true;
            e.scaleX = 1.0 + 0.1 * var150;
            e.posChanged = true;
            e.scaleY = 0.4 / e.scaleX;
        }
        var cd2: Cooldown = this.cd;
        var var160: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(209715200)) {
            var26 = true;
        } else {
            var var167: Float = Math.ffloor(var160 * 1000.0) / 1000.0;
            var var28: CdInst = cd2._getCdObject(209715200);
            if (var28 == null || !(var167 < var28.frames) || !false) {
                if (var167 <= 0.0) {
                    if (var28 != null) {
                        cd2.cdList.remove(var28);
                        var28.frames = 0.0;
                        var28.cb = null;
                        cd2.fastCheck.remove(var28.k);
                    }
                } else {
                    cd2.fastCheck.set(209715200, true);
                    if (var28 != null) {
                        var28.frames = var167;
                    } else {
                        cd2.cdList.push(new CdInst(209715200, var167));
                    }
                }
                var zzCb0: (Void -> Dynamic) = null;
                if (zzCb0 != null) {
                    if (var167 <= 0.0) {
                        (zzCb0 : () -> Dynamic)();
                    } else {
                        var188 = cd2._getCdObject(209715200);
                        if (var188 == null) {
                            throw 'cannot bind onComplete(${209715200}): cooldown ${209715200} isn\'t running';
                        }
                        var188.cb = null;
                    }
                }
            }
            var26 = false;
        }
        if (!var26) {
            this.fxPlanets();
            this.fxNucleus();
        }
    }

    public function setVisibility(isVisible: Bool): Void {
        if (this.isVisible != isVisible) {
            for (smoke in this.backSmoke) {
                smoke.set_visible(isVisible);
            }
            for (core in this.cores) {
                core.set_visible(isVisible);
            }
            this.coreLight.set_visible(isVisible);
            this.phong.set_visible(isVisible);
            this.fxAddSb.set_visible(isVisible);
            this.fxNormalSb.set_visible(isVisible);
            this.isVisible = isVisible;
        }
    }
}
