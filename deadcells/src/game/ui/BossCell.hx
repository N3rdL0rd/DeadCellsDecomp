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
        this.inTube = false;
        this.hasShineFx = true;
        super(p);
        super.createRoot(null);
        this.id = Std.random(9999);
        this.wid = Assets.gameElements.getTile("cytoplasm").width;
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
        var e: HSprite;
        for (i in 0...var17) {
            var var29: Null<Int>;
            var29 = 0;
            var var31: Null<Float>;
            var31 = 0.5;
            var var32: Null<Float>;
            var32 = 0.5;
            var root2: h2d.Layers;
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
            e = new HSprite(Assets.fx, "fxBlurrySmoke", var29);
            if (root2 != null) {
                root2.addChild(e);
            }
            var ePivot: SpritePivot;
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
            var eColor: h3d.Vector;
            eColor = e.color;
            var var86: Null<Float>;
            var86 = 1.0;
            if (var86 == null) {
                var86 = 1.0;
            }
            var var39: Int;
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
            var var121: Null<Int>;
            var121 = 0;
            var var123: Null<Float>;
            var123 = 0.5;
            var var125: Null<Float>;
            var125 = 0.5;
            var root3: h2d.Layers;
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
            e = new HSprite(Assets.gameElements, "nucleus", var121);
            if (root3 != null) {
                root3.addChild(e);
            }
            var ePivot2: SpritePivot;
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
            var eColor2: h3d.Vector;
            eColor2 = e.color;
            var var148: Null<Float>;
            var148 = 1.0;
            if (var148 == null) {
                var148 = 1.0;
            }
            var var157: Int;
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, "nucleusCore", var206);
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
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "nucleusPhong", var262);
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
        var n: Int = 3;
        var s: Float;
        if (this.hasShineFx) {
            s = 0.4;
            for (i in 0...n) {
                var assetsFxTile: tool.FxTileCache = Assets.fxTile;
                var var14: tool.FxTileCache.FxTile = assetsFxTile._fxLongLine[Std.random(assetsFxTile._fxLongLine.length)];
                var p: HParticle = this.fxPool.alloc(this.fxNormalSb, var14, 0.0, 0.0, (null : { var __alloc: Int; }), null);
                p.colorize(15799836);
                p.rotation = this.ftime * 0.2 + 6.28 * i / n + Math.random() * 0.3 * (Std.random(2) * 2 - 1);
                p.scaleX = 0.8;
                p.dsX = 0.1 + Math.random() * 0.04999999999999999;
                p.dsFrict = 0.97 + Math.random() * 0.010000000000000009;
                p.scaleXMul = 0.97 + Math.random() * 0.020000000000000018;
                p.set_lifeS(0.3 + Math.random() * 0.10000000000000003);
            }
        }
        s = 0.45;
        var rtParticleValue20: Int = 2;
        for (i in 0...rtParticleValue20) {
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var var147: tool.FxTileCache.FxTile = assetsFxTile2._fxSpikedCircle[Std.random(assetsFxTile2._fxSpikedCircle.length)];
            var rtParticleValue24: HParticle = this.fxPool.alloc(this.fxAddSb, var147, 0.0, 0.0, (null : { var __alloc: Int; }), null);
            rtParticleValue24.colorize(16693302);
            rtParticleValue24.setFadeS(0.2 + Math.random() * 0.14999999999999997, 0.0, 0.06);
            rtParticleValue24.scaleX = s * (1.0 + 0.1 * Math.cos(this.id + i * 0.9 + this.ftime * 0.1));
            rtParticleValue24.scaleY = s * (1.0 + 0.1 * Math.sin(this.id + i * 0.9 + this.ftime * 0.1));
            rtParticleValue24.rotation = this.id + this.ftime * 0.01 * (i % 2 == 0 ? 1 : -1);
            rtParticleValue24.set_lifeS(0.1);
        }
        var s1: Int = 1;
        var rtParticleValue33: Int = 2;
        for (i in 0...rtParticleValue33) {
            var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
            var var283: tool.FxTileCache.FxTile = assetsFxTile3._fxNucleusSkin[Std.random(assetsFxTile3._fxNucleusSkin.length)];
            var rtParticleValue37: HParticle = this.fxPool.alloc(this.fxAddSb, var283, 0.0, 0.0, (null : { var __alloc: Int; }), null);
            rtParticleValue37.colorize(16004143);
            rtParticleValue37.setFadeS((this.inTube ? 0.5 : 1.0) * (0.25 + Math.random() * 0.09999999999999998), 0.0, 0.06);
            rtParticleValue37.scaleX = s1 * (1.0 + 0.1 * Math.cos(this.ftime * 0.05 + i * 0.1));
            rtParticleValue37.scaleY = s1 * (1.0 + 0.1 * Math.sin(this.ftime * 0.05 + i * 0.1));
            rtParticleValue37.rotation = this.id + this.ftime * 0.01 + i * 0.15;
            rtParticleValue37.set_lifeS(0.06);
        }
    }

    public function fxPlanets(): Void {
        var r: Int = 14;
        var a: Float = this.id + this.ftime * 0.09;
        var count: Int = (this.inTube ? 1 : 5);
        for (j in 0...count) {
            for (i in 0...8) {
                var a2: Float = this.id + a + i * 0.1 + j / count * 6.28;
                var z: Float = 0.5 + 0.5 * Math.cos(a2 - 1.57);
                var assetsFxTile: tool.FxTileCache = Assets.fxTile;
                var tile: tool.FxTileCache.FxTile = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
                var x: Float = Math.cos(a2) * r;
                var y: Float = Math.sin(a2 + j * 1.5 + this.ftime * 0.01) * r;
                var p: HParticle = this.fxPool.alloc(this.fxAddSb, tile, x, y, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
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
        var e: HSprite;
        for (i in 0...backSmokeLength) {
            e = this.backSmoke[i];
            e.posChanged = true;
            e.x = x;
            e.posChanged = true;
            e.y = y;
            var var99: Float;
            var99 = (this.inTube ? 0.7 : 0.85) + 0.1 * Math.cos(this.id + this.ftime * 0.02);
            e.posChanged = true;
            e.scaleX = var99;
            e.posChanged = true;
            e.scaleY = var99;
            e.posChanged = true;
            e.rotation += 0.001 + 0.003 * i;
            e.alpha = (this.inTube ? 0.2 : 0.45);
        }
        for (i in 0...this.cores.length) {
            e = this.cores[i];
            var var127: Float;
            var127 = Math.cos(i * 2 + this.ftime * 0.03);
            e.posChanged = true;
            e.x = x + var127;
            var var138: Float;
            var138 = Math.sin(i * 2 + this.ftime * 0.03);
            e.posChanged = true;
            e.y = y + var138;
            var var150: Float;
            var150 = Math.cos(this.id + i + this.ftime * 0.1);
            e.posChanged = true;
            e.scaleX = 1.0 + 0.1 * var150;
            e.posChanged = true;
            e.scaleY = 0.4 / e.scaleX;
        }
        var cd2: Cooldown = this.cd;
        var var160: Float = 0.03 * this.cd.baseFps;
        var var26: Bool;
        if (cd2.fastCheck.exists(209715200)) {
            var26 = true;
        } else {
            cd2._setCd(209715200, var160, false, null);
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
