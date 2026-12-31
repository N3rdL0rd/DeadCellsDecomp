// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;

class CliffCraneCage extends en.deco.Pendulum {
    public static var tingleSounds: Array<hxd.res.Sound>;
    @:generated public static var __eclids: Array<Int> = [56977, 23585, 56110, 38538];

    public var dc: HSprite;
    public var cabled: Bool;
    public var heightPixel: Float;

    public function new(lvl: pr.Level, posX: Float, posY: Float, cabled: Bool, heightPixel: Float) {
        this.cabled = cabled;
        this.heightPixel = heightPixel;
        super(lvl, (cabled ? "chainTileCable" : "chainTile"), posX, posY);
        this.depth = Const.DP_ROOM_BACK_DECO;
        this.weightMult = 1.5;
    }

    public override function initGfx(): Void {
        this.sbChain = this._level.sbPendulum_ChainBack;
        var str: String;
        var dcName: String;
        if (this.cabled) {
            str = "chainBotCable";
            dcName = "chainBotCable";
        } else {
            str = "chainBot";
            dcName = "chainBot";
        }
        this.dc = null;
        var slib2: SpriteLib = this._level.slib;
        var rnd: ((Int) -> Int) = null;
        var zero: Int = 0;
        if (str == null || zero < 0 || !slib2.groups.exists(str) || (slib2.groups.get(str) : LibGroup).frames.length <= zero) {
            throw "Unknown group " + dcName;
        }
        var currentGroup: LibGroup = (str == null ? slib2.currentGroup : slib2.groups.get(str));
        var dcFrame: Int = (rnd == null ? Std.random : rnd)(currentGroup.frames.length);
        var flag: Bool;
        if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
            var slib3: SpriteLib = this._level.slib;
            var str2: String = str + "_noblood";
            if (!(str2 != null && dcFrame >= 0 && slib3.groups.exists(str2))) {
                flag = false;
            } else {
                var get2: LibGroup;
                get2 = slib3.groups.get(str2);
                flag = dcFrame < get2.frames.length && get2.frames[dcFrame] != null;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var __dcNp: h2d.Object = null;
            var __dcNs: Null<Bool> = null;
            var dcFrame2: Null<Int> = dcFrame;
            if (dcFrame2 == null) {
                dcFrame2 = 0;
            }
            var hSprite: HSprite = new HSprite(this._level.slib, dcName + "_noblood", dcFrame2);
            if (__dcNp != null) {
                __dcNp.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (__dcNs != null) {
                hSprite.smooth = __dcNs;
            }
            this.dc = hSprite;
        } else {
            var __dcNp: h2d.Object = null;
            var __dcNs: Null<Bool> = null;
            var dcFrame3: Null<Int> = dcFrame;
            if (dcFrame3 == null) {
                dcFrame3 = 0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, dcName, dcFrame3);
            if (__dcNp != null) {
                __dcNp.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (__dcNs != null) {
                hSprite2.smooth = __dcNs;
            }
            this.dc = hSprite2;
        }
        super.initGfx();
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

    public override function setPosition(x: Float, y: Float): Void {
        var value: Float = y + this.heightPixel;
        var dc2: HSprite = this.dc;
        var iPoint: h2d.col.IPoint;
        if (!dc2.destroyed && dc2.lib != null && dc2.groupName != null && dc2.frameData != null) {
            var frameData2: FrameData = dc2.frameData;
            dc2.rawTile.setPosition(frameData2.x, frameData2.y);
            dc2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            if (dc2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(dc2.pivot.coordX + realX2);
                iPoint.y = -Std.int(dc2.pivot.coordY + realY2);
            } else {
                if (dc2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid2 * dc2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * dc2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = dc2.rawTile.width;
            var rawTileHeight: Float = dc2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (dc2.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(dc2.pivot.coordX);
                iPoint.y = -Std.int(dc2.pivot.coordY);
            } else {
                if (dc2.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * dc2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * dc2.pivot.centerFactorY);
                }
            }
        }
        dc2.rawTile.dx = iPoint.x;
        dc2.rawTile.dy = iPoint.y;
        super.setPosPixel(x, value + Std.int(dc2.rawTile.height / 2.0));
        var dc3: HSprite = this.dc;
        var iPoint2: h2d.col.IPoint;
        if (!dc3.destroyed && dc3.lib != null && dc3.groupName != null && dc3.frameData != null) {
            var frameData3: FrameData = dc3.frameData;
            dc3.rawTile.setPosition(frameData3.x, frameData3.y);
            dc3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            if (dc3.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(dc3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(dc3.pivot.coordY + realY3);
            } else {
                if (dc3.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(realWid3 * dc3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * dc3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = dc3.rawTile.width;
            var rawTileHeight2: Float = dc3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            if (dc3.pivot.isUsingCoord()) {
                iPoint2.x = -Std.int(dc3.pivot.coordX);
                iPoint2.y = -Std.int(dc3.pivot.coordY);
            } else {
                if (dc3.pivot.isUsingFactor()) {
                    iPoint2.x = -Std.int(rawTileWidth2 * dc3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * dc3.pivot.centerFactorY);
                }
            }
        }
        dc3.rawTile.dx = iPoint2.x;
        dc3.rawTile.dy = iPoint2.y;
        this.initChain(Std.int(dc3.rawTile.height / 2.0));
    }

    public override function initChain(offset: Int = 0): Void {
        this.offsetY = offset;
        this.ceilX = (this.cx + this.xr) * 24.0;
        this.ceilY = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.heightPixel;
        this.distToCeil = Std.int((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.ceilY);
        this.onScreenPadding = this.distToCeil;
        this.x = this.ceilX;
        this.y = this.ceilY + this.distToCeil;
        var cont: h2d.Layers = this.cont;
        cont.x = this.x;
        cont.y = this.y;
        this.heiTileChain = this._level.slib.getTile(this.idChain).height;
        if (this.chains != null) {
            var max: Int = Std.int(this.distToCeil / this.heiTileChain);
            for (i in 0...max) {
                var c: HSpriteBE;
                c = this.chains[i];
                if (c == null) {
                    var slib: SpriteLib;
                    slib = this._level.slib;
                    var sbChain: HSpriteBatch;
                    sbChain = this.sbChain;
                    var idChain: String;
                    idChain = this.idChain;
                    var centerFactorX: Null<Float>;
                    centerFactorX = 0.5;
                    var centerFactorY: Null<Float>;
                    centerFactorY = cast 1;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    if (sbChain.tile.isDisposed() && slib.pages.length == 1) {
                        sbChain.tile.setTexture(slib.pages[0].innerTex);
                    }
                    var hSpriteBE: HSpriteBE;
                    hSpriteBE = new HSpriteBE(sbChain, slib, idChain, 0);
                    var pivot: SpritePivot;
                    pivot = hSpriteBE.pivot;
                    pivot.centerFactorX = cast(centerFactorX, Float);
                    pivot.centerFactorY = cast(centerFactorY, Float);
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                    hSpriteBE.updateTile();
                    c = hSpriteBE;
                    this.chains.push(c);
                }
                c.x = this.ceilX;
                c.y = this.distToCeil - this.offsetY - i * this.heiTileChain + this.ceilY;
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.dc != null) {
            this.dc.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function initTingle(dir: Int, fromHero: Bool): Void {
        super.initTingle(dir, fromHero);
        if (en.deco.CliffCraneCage.tingleSounds == null) {
            en.deco.CliffCraneCage.tingleSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            this._level.lAudio.playEventAt(en.deco.CliffCraneCage.tingleSounds[Std.random(en.deco.CliffCraneCage.tingleSounds.length)], this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
            this.cd._setF(832569344, 0.2 * this.cd.baseFps, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CliffCraneCage.__eclids;
    }
}
