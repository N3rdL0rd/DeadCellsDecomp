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
        var rtChooser:Int->Int = null;
        var rtParent:Null<h2d.Object<Dynamic>> = null;
        var rtFirst = 0;
        if (rtFirst < 0 || !slib2.groups.exists("cadavre") || (slib2.groups.get("cadavre") : LibGroup).frames.length <= rtFirst) {
            throw "Unknown group " + "cadavre";
        }
        var var17: ((Int) -> Int) = (rtChooser == null ? Std.random : rtChooser);
        var var18: Null<Int> = var17((slib2.groups.get("cadavre") : LibGroup).frames.length);
        var rtSmooth:Null<Bool> = null;
        if (var18 == null) {
            var18 = 0;
        }
        var hSprite: HSprite = new HSprite(slib2, "cadavre", var18);
        if (rtParent != null) {
            rtParent.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtSmooth != null) {
            hSprite.smooth = rtSmooth;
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
            en.deco.HangedDeadBody.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            this._level.lAudio.playEventAt(en.deco.HangedDeadBody.tingleSounds[Std.random(en.deco.HangedDeadBody.tingleSounds.length)], (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
            this.cd._setF(832569344, 0.2 * this.cd.baseFps, false);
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
