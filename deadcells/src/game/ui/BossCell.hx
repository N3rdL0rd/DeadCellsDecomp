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
        inline function setColor(v: h3d.Vector, c: Int): Void {
            v.x = (c >> 16 & 255) / 255.0;
            v.y = (c >> 8 & 255) / 255.0;
            v.z = (c & 255) / 255.0;
            v.w = (c >>> 24) / 255.0;
        }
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
        var backSmoke: Array<HSprite> = ([] : Array<HSprite>);
        backSmoke[4] = cast null;
        this.backSmoke = backSmoke;
        var e: HSprite;
        for (i in 0...this.backSmoke.length) {
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            var root2: h2d.Object;
            var zzSmooth0: Null<Bool> = null;
            root2 = this.root;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            e = new HSprite(Assets.fx, "fxBlurrySmoke", n);
            if (root2 != null) {
                root2.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (zzSmooth0 != null) {
                e.smooth = zzSmooth0;
            }
            this.backSmoke[i] = e;
            var eColor: h3d.Vector;
            eColor = e.color;
            var value: Null<Float>;
            value = 1.0;
            if (value == null) {
                value = 1.0;
            }
            setColor(eColor, Std.int(cast(value, Float) * 255.0) << 24 | 7929859);
        }
        var cores: Array<HSprite> = ([] : Array<HSprite>);
        cores[2] = cast null;
        this.cores = cores;
        for (i in 0...this.cores.length) {
            var n2: Null<Int>;
            n2 = 0;
            var centerFactorX2: Null<Float>;
            centerFactorX2 = 0.5;
            var centerFactorY2: Null<Float>;
            centerFactorY2 = 0.5;
            var root3: h2d.Object;
            var zzSmooth1: Null<Bool> = null;
            root3 = this.root;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            e = new HSprite(Assets.gameElements, "nucleus", n2);
            if (root3 != null) {
                root3.addChild(e);
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = cast(centerFactorX2, Float);
            ePivot2.centerFactorY = cast(centerFactorY2, Float);
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            if (zzSmooth1 != null) {
                e.smooth = zzSmooth1;
            }
            this.cores[i] = e;
            var eColor2: h3d.Vector;
            eColor2 = e.color;
            var value2: Null<Float>;
            value2 = 1.0;
            if (value2 == null) {
                value2 = 1.0;
            }
            setColor(eColor2, Std.int(cast(value2, Float) * 255.0) << 24 | coreColor);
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
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        var zzSmooth2: Null<Bool> = null;
        var root4: h2d.Object = this.root;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "nucleusCore", n3);
        if (root4 != null) {
            root4.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX3, Float);
        pivot2.centerFactorY = cast(centerFactorY3, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite.smooth = zzSmooth2;
        }
        this.coreLight = hSprite;
        this.coreLight.blendMode = h2d.BlendMode.Add;
        var coreLightColor: h3d.Vector = this.coreLight.color;
        var value3: Null<Float> = 1.0;
        if (value3 == null) {
            value3 = 1.0;
        }
        setColor(coreLightColor, Std.int(cast(value3, Float) * 255.0) << 24 | coreColor);
        var n4: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        var zzSmooth3: Null<Bool> = null;
        var root5: h2d.Object = this.root;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "nucleusPhong", n4);
        if (root5 != null) {
            root5.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX4, Float);
        pivot3.centerFactorY = cast(centerFactorY4, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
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
                var fxLongLine: tool.FxTileCache.FxTile = assetsFxTile._fxLongLine[Std.random(assetsFxTile._fxLongLine.length)];
                var p: HParticle = this.fxPool.alloc(this.fxNormalSb, fxLongLine, 0.0, 0.0, (null : { var __alloc: Int; }), null);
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
            var fxSpikedCircle: tool.FxTileCache.FxTile = assetsFxTile2._fxSpikedCircle[Std.random(assetsFxTile2._fxSpikedCircle.length)];
            var rtParticleValue24: HParticle = this.fxPool.alloc(this.fxAddSb, fxSpikedCircle, 0.0, 0.0, (null : { var __alloc: Int; }), null);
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
            var fxNucleusSkin: tool.FxTileCache.FxTile = assetsFxTile3._fxNucleusSkin[Std.random(assetsFxTile3._fxNucleusSkin.length)];
            var rtParticleValue37: HParticle = this.fxPool.alloc(this.fxAddSb, fxNucleusSkin, 0.0, 0.0, (null : { var __alloc: Int; }), null);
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
        phong2.x = x;
        phong2.y = y;
        var phong3: HSprite = this.phong;
        var scaleX: Float = 0.9 + 0.1 * Math.cos(this.ftime * 0.04);
        phong3.scaleX = scaleX;
        var phong4: HSprite = this.phong;
        phong4.scaleY = 1.0 / this.phong.scaleX;
        var coreLight2: HSprite = this.coreLight;
        coreLight2.x = x;
        coreLight2.y = y;
        this.coreLight.set_visible(this.hasShineFx && !this.inTube);
        var value: Float = 0.7 + Math.random() * 0.30000000000000004;
        this.coreLight.alpha = value * (this.inTube ? 0.3 : 1.0);
        var coreLight3: HSprite = this.coreLight;
        var scaleX2: Float = 1.8 + Math.random() * 0.19999999999999996;
        coreLight3.scaleX = scaleX2;
        var coreLight4: HSprite = this.coreLight;
        var scaleY: Float = 0.9 + Math.random() * 0.09999999999999998;
        coreLight4.scaleY = scaleY;
        var backSmokeLength: Int = this.backSmoke.length;
        var e: HSprite;
        for (i in 0...backSmokeLength) {
            e = this.backSmoke[i];
            e.x = x;
            e.y = y;
            var scaleX3: Float;
            scaleX3 = (this.inTube ? 0.7 : 0.85) + 0.1 * Math.cos(this.id + this.ftime * 0.02);
            e.scaleX = scaleX3;
            e.scaleY = scaleX3;
            e.rotation += 0.001 + 0.003 * i;
            e.alpha = (this.inTube ? 0.2 : 0.45);
        }
        for (i in 0...this.cores.length) {
            e = this.cores[i];
            var value2: Float;
            value2 = Math.cos(i * 2 + this.ftime * 0.03);
            e.x = x + value2;
            var value3: Float;
            value3 = Math.sin(i * 2 + this.ftime * 0.03);
            e.y = y + value3;
            var value4: Float;
            value4 = Math.cos(this.id + i + this.ftime * 0.1);
            e.scaleX = 1.0 + 0.1 * value4;
            e.scaleY = 0.4 / e.scaleX;
        }
        var cd2: Cooldown = this.cd;
        var value5: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(209715200)) {
            flag = true;
        } else {
            cd2._setCd(209715200, value5, false, null);
            flag = false;
        }
        if (!flag) {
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
