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
        var var48: LibGroup;
        var var60: Bool;
        var get2: LibGroup;
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var dcName: String = "chainBot";
        var dc: HSprite = null;
        var slib2: SpriteLib = this._level.slib;
        if (dcName == null || 0 < 0 || !slib2.groups.exists(dcName) || (slib2.groups.get(dcName) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + dcName;
        }
        if (dcName == null) {
            var48 = slib2.currentGroup;
        } else {
            var48 = slib2.groups.get(dcName);
        }
        var dcFrame: Int = (null == null ? Std.random : null)(var48.frames.length);
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var60 = false;
        } else {
            var slib3: SpriteLib = this._level.slib;
            var var57: String = dcName + "_noblood";
            if (var57 != null && dcFrame >= 0 && slib3.groups.exists(var57)) {
                get2 = slib3.groups.get(var57);
                var60 = dcFrame < get2.frames.length && get2.frames[dcFrame] != null;
            } else {
                var60 = false;
            }
        }
        if (var60) {
            var var28: Null<Int> = dcFrame;
            if (var28 == null) {
                var28 = 0;
            }
            dc = new HSprite(this._level.slib, dcName + "_noblood", var28, null);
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
            var var73: Null<Int> = dcFrame;
            if (var73 == null) {
                var73 = 0;
            }
            dc = new HSprite(this._level.slib, dcName, var73, null);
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
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(24);
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        var var29: Float;
        var var68: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.initTingle(dir, fromHero);
        if (en.deco.DeadCorpse.tingleSounds == null) {
            en.deco.DeadCorpse.tingleSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/chain_flesh1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_flesh2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_flesh3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_flesh4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var var59: hxd.res.Sound = en.deco.DeadCorpse.tingleSounds[Std.random(en.deco.DeadCorpse.tingleSounds.length)];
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
        return en.deco.DeadCorpse.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.DeadCorpse.__eclids;
    }
}
