// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
class SuspendedCage extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.SuspendedCage);
    public static var __eclids: Array<Int> = [8152, 23585, 56110, 38538];

    public var dc: HSprite;
    public var bottomName: String;
    public var flipX: Bool;
    public var forcedFrame: Null<Int>;

    public function new(lvl: pr.Level, posX: Float, posY: Float, chainName: String = "chainTile", botName: String = "chainBot", flipX: Bool = false, frame: Null<Int>) {
        super(lvl, chainName, posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.weightMult = 1.5;
        this.bottomName = botName;
        this.forcedFrame = frame;
        this.flipX = flipX;
    }

    public override function initGfx(): Void {
        var var45: LibGroup;
        var dcFrame: Null<Int>;
        var var60: Bool;
        var get2: LibGroup;
        var var191: Null<Int>;
        var var192: Null<Int>;
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        this.dc = null;
        if (this.forcedFrame == null) {
            var slib2: SpriteLib = this._level.slib;
            var bottomName2: String = this.bottomName;
            if (bottomName2 == null || 0 < 0 || !slib2.groups.exists(bottomName2) || (slib2.groups.get(bottomName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + bottomName2;
            }
            if (bottomName2 == null) {
                var45 = slib2.currentGroup;
            } else {
                var45 = slib2.groups.get(bottomName2);
            }
            dcFrame = (null == null ? Std.random : null)(var45.frames.length);
        } else {
            dcFrame = this.forcedFrame;
        }
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var60 = false;
        } else {
            var slib3: SpriteLib = this._level.slib;
            var var56: String = this.bottomName + "_noblood";
            var var9: Int = cast(dcFrame, Int);
            if (var56 != null && var9 >= 0 && slib3.groups.exists(var56)) {
                get2 = slib3.groups.get(var56);
                var60 = var9 < get2.frames.length && get2.frames[var9] != null;
            } else {
                var60 = false;
            }
        }
        if (var60) {
            if (dcFrame == null) {
                var191 = 0;
            } else {
                var191 = dcFrame;
            }
            var hSprite: HSprite = new HSprite(this._level.slib, this.bottomName + "_noblood", var191, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.dc = hSprite;
        } else {
            if (dcFrame == null) {
                var192 = 0;
            } else {
                var192 = dcFrame;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, this.bottomName, var192, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.dc = hSprite2;
        }
        var dcPivot: SpritePivot = this.dc.pivot;
        dcPivot.centerFactorX = 0.5;
        dcPivot.centerFactorY = 0.5;
        dcPivot.usingFactor = true;
        dcPivot.isUndefined = false;
        if (this.flipX) {
            var dc2: HSprite = this.dc;
            dc2.posChanged = true;
            dc2.scaleX *= -1.0;
        }
        this.cont.addChild(this.dc);
        this.nrmShader = new NormalMap(this._level.norm);
        (cast this.dc.addShader(this.nrmShader) : NormalMap);
        this.dc.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.dc, "MainBackProps");
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.dc != null) {
            this.dc.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        var var29: Float;
        var var68: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.initTingle(dir, fromHero);
        if (en.deco.SuspendedCage.tingleSounds == null) {
            en.deco.SuspendedCage.tingleSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var var59: hxd.res.Sound = en.deco.SuspendedCage.tingleSounds[Std.random(en.deco.SuspendedCage.tingleSounds.length)];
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

    public override function initChain(offset: Int = 0): Void {
        super.initChain(24 + offset);
    }

    public override function getCLID(): Int {
        return en.deco.SuspendedCage.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.SuspendedCage.__eclids;
    }
}
