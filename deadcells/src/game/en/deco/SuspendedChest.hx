// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
class SuspendedChest extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.SuspendedChest);
    public static var __eclids: Array<Int> = [9405, 23585, 56110, 38538];

    public var dc: HSprite;
    public var bottomName: String;
    public var flipX: Bool;

    public function new(lvl: pr.Level, posX: Float, posY: Float, chainName: String = "chainTile", botName: String = "chainBot", flipX: Bool = false) {
        super(lvl, chainName, posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.weightMult = 5.0;
        this.bottomName = botName;
        this.flipX = flipX;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        var slib2: SpriteLib = this._level.slib;
        var bottomName2: String = this.bottomName;
        if (bottomName2 == null || 0 < 0 || !slib2.groups.exists(bottomName2) || (slib2.groups.get(bottomName2) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + bottomName2;
        }
        var var39: LibGroup;
        if (bottomName2 == null) {
            var39 = slib2.currentGroup;
        } else {
            var39 = slib2.groups.get(bottomName2);
        }
        var var18: Null<Int> = (null == null ? Std.random : null)(var39.frames.length);
        if (var18 == null) {
            var18 = 0;
        }
        var hSprite: HSprite = new HSprite(slib2, bottomName2, var18, null);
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
        super.initTingle(dir, fromHero);
        if (en.deco.SuspendedChest.tingleSounds == null) {
            en.deco.SuspendedChest.tingleSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var var59: hxd.res.Sound = en.deco.SuspendedChest.tingleSounds[Std.random(en.deco.SuspendedChest.tingleSounds.length)];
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
        return en.deco.SuspendedChest.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.SuspendedChest.__eclids;
    }
}
