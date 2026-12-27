// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
class DeadCorpse extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.DeadCorpse);
    public static var __eclids: Array<Int> = [14743, 23585, 56110, 38538];

    public function new(lvl: pr.Level, posX: Float, posY: Float) {
        super(lvl, "chainTile", posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.weightMult = 2.0;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var dcName: String = "chainBot";
        var dc: HSprite = null;
        var slib2: SpriteLib = this._level.slib;
        var randOverride: Null<(Int -> Int)> = null;
        var frame: Int = 0;
        if (dcName == null || frame < 0 || !slib2.groups.exists(dcName) || (slib2.groups.get(dcName) : LibGroup).frames.length <= frame) {
            throw "Unknown group " + dcName;
        }
        var group: LibGroup = (dcName == null ? slib2.currentGroup : slib2.groups.get(dcName));
        var rand: (Int -> Int) = (randOverride == null ? Std.random : randOverride);
        var dcFrame: Int = rand(group.frames.length);
        var useNoblood: Bool;
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            useNoblood = false;
        } else {
            var slib3: SpriteLib = this._level.slib;
            var nobloodName: String = dcName + "_noblood";
            if (nobloodName != null && dcFrame >= 0 && slib3.groups.exists(nobloodName)) {
                var get2: LibGroup = slib3.groups.get(nobloodName);
                useNoblood = dcFrame < get2.frames.length && get2.frames[dcFrame] != null;
            } else {
                useNoblood = false;
            }
        }
        if (useNoblood) {
            var dcNp1: Null<h2d.Object<Dynamic>> = null;
            var smoothVal1: Null<Bool> = null;
            var f1: Null<Int> = dcFrame;
            if (f1 == null) {
                f1 = 0;
            }
            dc = new HSprite(this._level.slib, dcName + "_noblood", f1, dcNp1);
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
            var dcNp2: Null<h2d.Object<Dynamic>> = null;
            var smoothVal2: Null<Bool> = null;
            var f2: Null<Int> = dcFrame;
            if (f2 == null) {
                f2 = 0;
            }
            dc = new HSprite(this._level.slib, dcName, f2, dcNp2);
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
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(24);
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        super.initTingle(dir, fromHero);
        if (en.deco.DeadCorpse.tingleSounds == null) {
            en.deco.DeadCorpse.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_flesh1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_flesh2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_flesh3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_flesh4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            this._level.lAudio.playEventAt(en.deco.DeadCorpse.tingleSounds[Std.random(en.deco.DeadCorpse.tingleSounds.length)], this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
            this.cd._setF(832569344, 0.2 * this.cd.baseFps, false);
        }
    }

    public override function getCLID(): Int {
        return en.deco.DeadCorpse.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.DeadCorpse.__eclids;
    }
}
