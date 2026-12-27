// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.NormalMap;
class CandlePendulum extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.CandlePendulum);
    public static var __eclids: Array<Int> = [31668, 23585, 56110, 38538];

    public function new(lvl: pr.Level, posX: Float, posY: Float) {
        super(lvl, "chainTile", posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.weightMult = 2.0;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var rand: ((Int) -> Int) = this._level.lDisp.rng.random;
        var hasCandles: Bool = true;
        var tname: String = "chainBot";
        if (rand(100) < 25) {
            hasCandles = false;
            tname = "astronomyObject";
        }
        var dc: HSprite = null;
        var slib2: SpriteLib = this._level.slib;
        var randOverride: Null<(Int -> Int)> = null;
        var frame: Int = 0;
        if (tname == null || frame < 0 || !slib2.groups.exists(tname) || (slib2.groups.get(tname) : LibGroup).frames.length <= frame) {
            throw "Unknown group " + tname;
        }
        var group: LibGroup = (tname == null ? slib2.currentGroup : (slib2.groups.get(tname) : LibGroup));
        var dcFrame: Int = (randOverride == null ? Std.random : randOverride)(group.frames.length);
        var var87: Bool;
        if (Main.ME == null || !(Main.ME.options.noBlood == false)) {
            var slib3: SpriteLib = this._level.slib;
            var var84: String = tname + "_noblood";
            if (var84 == null || dcFrame < 0 || !slib3.groups.exists(var84)) {
                var87 = false;
            } else {
                var get2: LibGroup = slib3.groups.get(var84);
                var87 = dcFrame < get2.frames.length && get2.frames[dcFrame] != null;
            }
        } else {
            var87 = false;
        }
        if (var87) {
            var f1: Null<Int> = dcFrame;
            var smoothVal1: Null<Bool> = null;
            var dcNp1: Null<h2d.Object<Dynamic>> = null;
            if (f1 == null) {
                f1 = 0;
            }
            dc = new HSprite(this._level.slib, tname + "_noblood", f1, null);
            if (dcNp1 != null) {
                dcNp1.addChild(dc);
            }
            var dcPivot: SpritePivot = dc.pivot;
            dcPivot.centerFactorX = 0.0;
            dcPivot.centerFactorY = 0.0;
            dcPivot.usingFactor = true;
            dcPivot.isUndefined = false;
            if (smoothVal1 != null) {
                dc.smooth = smoothVal1;
            }
        } else {
            var f2: Null<Int> = dcFrame;
            var smoothVal2: Null<Bool> = null;
            var dcNp2: Null<h2d.Object<Dynamic>> = null;
            if (f2 == null) {
                f2 = 0;
            }
            dc = new HSprite(this._level.slib, tname, f2, null);
            if (dcNp2 != null) {
                dcNp2.addChild(dc);
            }
            var dcPivot2: SpritePivot = dc.pivot;
            dcPivot2.centerFactorX = 0.0;
            dcPivot2.centerFactorY = 0.0;
            dcPivot2.usingFactor = true;
            dcPivot2.isUndefined = false;
            if (smoothVal2 != null) {
                dc.smooth = smoothVal2;
            }
        }
        var dcPivot3: SpritePivot = dc.pivot;
        dcPivot3.centerFactorX = 0.5;
        dcPivot3.centerFactorY = 0.5;
        dcPivot3.usingFactor = true;
        dcPivot3.isUndefined = false;
        this.cont.addChild(dc);
        this.nrmShader = new NormalMap(this._level.norm);
        (cast dc.addShader(this.nrmShader) : NormalMap);
        dc.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(dc, "MainBackProps");
        if (hasCandles) {
            var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
            var var120: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var120[0] = cast { inner: 16770048, outer: (cast 16751616 : Null<Int>), animationTextureMask: glowAnimationMask, animationSpeed: (cast 0.5 : Null<Float>), animationIntensity: (cast 0.5 : Null<Float>), animationScale: new h3d.Vector(2.0 / glowAnimationMask.width, 2.0 / glowAnimationMask.height) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var120);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast dc.addShader(glow) : GlowKey);
            super.createConfLight("Torch");
        }
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(24);
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        super.initTingle(dir, fromHero);
        if (en.deco.CandlePendulum.tingleSounds == null) {
            en.deco.CandlePendulum.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio2: LevelAudio = this._level.lAudio;
            lAudio2.playEventAt(en.deco.CandlePendulum.tingleSounds[Std.random(en.deco.CandlePendulum.tingleSounds.length)], (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
            this.cd._setF(832569344, 0.2 * this.cd.baseFps, false);
        }
    }

    public override function getCLID(): Int {
        return en.deco.CandlePendulum.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CandlePendulum.__eclids;
    }
}
