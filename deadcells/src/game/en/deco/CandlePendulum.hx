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
        var var75: LibGroup;
        var var87: Bool;
        var get2: LibGroup;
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
        if (tname == null || 0 < 0 || !slib2.groups.exists(tname) || (slib2.groups.get(tname) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + tname;
        }
        if (tname == null) {
            var75 = slib2.currentGroup;
        } else {
            var75 = slib2.groups.get(tname);
        }
        var dcFrame: Int = (null == null ? Std.random : null)(var75.frames.length);
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var87 = false;
        } else {
            var slib3: SpriteLib = this._level.slib;
            var var84: String = tname + "_noblood";
            if (var84 != null && dcFrame >= 0 && slib3.groups.exists(var84)) {
                get2 = slib3.groups.get(var84);
                var87 = dcFrame < get2.frames.length && get2.frames[dcFrame] != null;
            } else {
                var87 = false;
            }
        }
        if (var87) {
            var var32: Null<Int> = dcFrame;
            if (var32 == null) {
                var32 = 0;
            }
            dc = new HSprite(this._level.slib, tname + "_noblood", var32, null);
            if (null != null) {
                null.addChild(dc);
            }
            var dcPivot: SpritePivot = dc.pivot;
            dcPivot.centerFactorX = 0.0;
            dcPivot.centerFactorY = 0.0;
            dcPivot.usingFactor = true;
            dcPivot.isUndefined = false;
            if (null != null) {
                dc.smooth = null;
            }
        } else {
            var var99: Null<Int> = dcFrame;
            if (var99 == null) {
                var99 = 0;
            }
            dc = new HSprite(this._level.slib, tname, var99, null);
            if (null != null) {
                null.addChild(dc);
            }
            var dcPivot2: SpritePivot = dc.pivot;
            dcPivot2.centerFactorX = 0.0;
            dcPivot2.centerFactorY = 0.0;
            dcPivot2.usingFactor = true;
            dcPivot2.isUndefined = false;
            if (null != null) {
                dc.smooth = null;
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
            var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
            var var120: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var120[0] = cast { inner: 16770048, outer: 16751616, animationTextureMask: glowAnimationMask, animationSpeed: 0.5, animationIntensity: 0.5, animationScale: new h3d.Vector(2.0 / glowAnimationMask.width, 2.0 / glowAnimationMask.height) };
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
        var var29: Float;
        var var68: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.initTingle(dir, fromHero);
        if (en.deco.CandlePendulum.tingleSounds == null) {
            en.deco.CandlePendulum.tingleSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var var59: hxd.res.Sound = en.deco.CandlePendulum.tingleSounds[Std.random(en.deco.CandlePendulum.tingleSounds.length)];
            if (this.spr != null) {
                var29 = this.spr.x;
            } else {
                var29 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var68 = this.spr.y;
            } else {
                var68 = (this.cy + this.yr) * 24.0;
            }
            lAudio2.playEventAt(var59, var29, var68, null, null, null);
            var cd2: tool.Cooldown = this.cd;
            var var82: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(832569344);
            if (get2 == null || !(var82 < get2.frames) || !false) {
                if (var82 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var82;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(832569344, var82);
                        cd2.fastCheck.set(832569344, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.deco.CandlePendulum.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CandlePendulum.__eclids;
    }
}
