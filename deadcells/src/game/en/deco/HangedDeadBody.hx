// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
class HangedDeadBody extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.HangedDeadBody);
    public static var __eclids: Array<Int> = [37727, 23585, 56110, 38538];

    public var dc: HSprite;

    public function new(lvl: pr.Level, posX: Float, posY: Float) {
        super(lvl, "cageChain", posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.weightMult = 1.5;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        if (0 < 0 || !slib2.groups.exists("cadavre") || (slib2.groups.get("cadavre") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "cadavre";
        }
        var var17: ((Int) -> Int) = (null == null ? Std.random : null);
        var var8: Int = (slib2.groups.get("cadavre") : LibGroup).frames.length;
        var8 = var17(var8);
        var var18: Null<Int> = var8;
        if (var18 == null) {
            var18 = 0;
        }
        var hSprite: HSprite = new HSprite(slib2, "cadavre", var18, null);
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
        var dcPivot: SpritePivot = this.dc.pivot;
        dcPivot.centerFactorX = 0.5;
        dcPivot.centerFactorY = 0.5;
        dcPivot.usingFactor = true;
        dcPivot.isUndefined = false;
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
        super.initTingle(dir, fromHero);
        if (en.deco.HangedDeadBody.tingleSounds == null) {
            en.deco.HangedDeadBody.tingleSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var var59: hxd.res.Sound = en.deco.HangedDeadBody.tingleSounds[Std.random(en.deco.HangedDeadBody.tingleSounds.length)];
            var var29: Float;
            if (this.spr != null) {
                var29 = this.spr.x;
            } else {
                var29 = (this.cx + this.xr) * 24.0;
            }
            var var68: Float;
            if (this.spr != null) {
                var68 = this.spr.y;
            } else {
                var68 = (this.cy + this.yr) * 24.0;
            }
            lAudio2.playEventAt(var59, var29, var68, null, null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(832569344, 0.2 * this.cd.baseFps, false);
        }
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(24 + offset);
    }

    public override function getCLID(): Int {
        return en.deco.HangedDeadBody.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.HangedDeadBody.__eclids;
    }
}
