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
    @:generated public static var __eclids: Array<Int> = [8152, 23585, 56110, 38538];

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
        this.sbChain = this._level.sbPendulum_ChainBack;
        super.initGfx();
        this.dc = null;
        var dcFrame: Null<Int>;
        if (this.forcedFrame == null) {
            var slib2: SpriteLib = this._level.slib;
            var bottomName: String = this.bottomName;
            var rnd: ((Int) -> Int) = null;
            var zero: Int = 0;
            if (bottomName == null || zero < 0 || !slib2.groups.exists(bottomName) || (slib2.groups.get(bottomName) : LibGroup).frames.length <= zero) {
                throw "Unknown group " + bottomName;
            }
            var currentGroup: LibGroup = (bottomName == null ? slib2.currentGroup : slib2.groups.get(bottomName));
            dcFrame = (rnd == null ? Std.random : rnd)(currentGroup.frames.length);
        } else {
            dcFrame = this.forcedFrame;
        }
        var flag: Bool;
        if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
            var slib3: SpriteLib = this._level.slib;
            var str: String = this.bottomName + "_noblood";
            var dcFrame2: Int = cast(dcFrame, Int);
            if (!(str != null && dcFrame2 >= 0 && slib3.groups.exists(str))) {
                flag = false;
            } else {
                var get2: LibGroup;
                get2 = slib3.groups.get(str);
                flag = dcFrame2 < get2.frames.length && get2.frames[dcFrame2] != null;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var dcFrame3: Null<Int> = (dcFrame == null ? 0 : dcFrame);
            var rtSpriteSmooth33: Null<Bool> = null;
            var rtSpriteParent33: h2d.Object = null;
            var hSprite: HSprite = new HSprite(this._level.slib, this.bottomName + "_noblood", dcFrame3);
            if (rtSpriteParent33 != null) {
                rtSpriteParent33.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rtSpriteSmooth33 != null) {
                hSprite.smooth = rtSpriteSmooth33;
            }
            this.dc = hSprite;
        } else {
            var dcFrame4: Null<Int> = (dcFrame == null ? 0 : dcFrame);
            var rtSpriteSmooth48: Null<Bool> = null;
            var rtSpriteParent48: h2d.Object = null;
            var hSprite2: HSprite = new HSprite(this._level.slib, this.bottomName, dcFrame4);
            if (rtSpriteParent48 != null) {
                rtSpriteParent48.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rtSpriteSmooth48 != null) {
                hSprite2.smooth = rtSpriteSmooth48;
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
        if (en.deco.SuspendedCage.tingleSounds == null) {
            en.deco.SuspendedCage.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio: LevelAudio = this._level.lAudio;
            lAudio.playEventAt(en.deco.SuspendedCage.tingleSounds[Std.random(en.deco.SuspendedCage.tingleSounds.length)], (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
            this.cd._setF(832569344, 0.2 * this.cd.baseFps, false);
        }
    }

    public override function initChain(offset: Int = 0): Void {
        super.initChain(24 + offset);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.SuspendedCage.__eclids;
    }
}
