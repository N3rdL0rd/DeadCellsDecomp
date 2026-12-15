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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.CliffCraneCage);
    public static var __eclids: Array<Int> = [56977, 23585, 56110, 38538];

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
        var var6: String;
        var dcName: String;
        var var48: LibGroup;
        var var60: Bool;
        var get2: LibGroup;
        this.sbChain = this._level.sbPendulum_ChainBack;
        if (this.cabled) {
            var6 = "chainBotCable";
            dcName = "chainBotCable";
        } else {
            var6 = "chainBot";
            dcName = "chainBot";
        }
        this.dc = null;
        var slib2: SpriteLib = this._level.slib;
        if (var6 == null || 0 < 0 || !slib2.groups.exists(var6) || (slib2.groups.get(var6) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + dcName;
        }
        if (var6 == null) {
            var48 = slib2.currentGroup;
        } else {
            var48 = slib2.groups.get(var6);
        }
        var dcFrame: Int = (null == null ? Std.random : null)(var48.frames.length);
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var60 = false;
        } else {
            var slib3: SpriteLib = this._level.slib;
            var var57: String = var6 + "_noblood";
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
            var hSprite: HSprite = new HSprite(this._level.slib, dcName + "_noblood", var28, null);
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
            var var74: Null<Int> = dcFrame;
            if (var74 == null) {
                var74 = 0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, dcName, var74, null);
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
        var var18: h2d.col.IPoint;
        var var89: h2d.col.IPoint;
        var var3: Float = y + this.heightPixel;
        var dc2: HSprite = this.dc;
        if (!dc2.destroyed && dc2.lib != null && dc2.groupName != null && dc2.frameData != null) {
            var frameData2: FrameData = dc2.frameData;
            dc2.rawTile.setPosition(frameData2.x, frameData2.y);
            dc2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var18 = new h2d.col.IPoint();
            if (!dc2.pivot.isUndefined && !dc2.pivot.usingFactor) {
                var18.x = -Std.int(dc2.pivot.coordX + realX2);
                var18.y = -Std.int(dc2.pivot.coordY + realY2);
            } else {
                if (!dc2.pivot.isUndefined && dc2.pivot.usingFactor) {
                    var18.x = -Std.int(realWid2 * dc2.pivot.centerFactorX + realX2);
                    var18.y = -Std.int(realHei2 * dc2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = dc2.rawTile.width;
            var rawTileHeight: Float = dc2.rawTile.height;
            var18 = new h2d.col.IPoint();
            if (!dc2.pivot.isUndefined && !dc2.pivot.usingFactor) {
                var18.x = -Std.int(dc2.pivot.coordX);
                var18.y = -Std.int(dc2.pivot.coordY);
            } else {
                if (!dc2.pivot.isUndefined && dc2.pivot.usingFactor) {
                    var18.x = -Std.int(rawTileWidth * dc2.pivot.centerFactorX);
                    var18.y = -Std.int(rawTileHeight * dc2.pivot.centerFactorY);
                }
            }
        }
        dc2.rawTile.dx = var18.x;
        dc2.rawTile.dy = var18.y;
        super.setPosPixel(x, var3 + Std.int(dc2.rawTile.height / 2.0));
        var dc3: HSprite = this.dc;
        if (!dc3.destroyed && dc3.lib != null && dc3.groupName != null && dc3.frameData != null) {
            var frameData3: FrameData = dc3.frameData;
            dc3.rawTile.setPosition(frameData3.x, frameData3.y);
            dc3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var89 = new h2d.col.IPoint();
            if (!dc3.pivot.isUndefined && !dc3.pivot.usingFactor) {
                var89.x = -Std.int(dc3.pivot.coordX + realX3);
                var89.y = -Std.int(dc3.pivot.coordY + realY3);
            } else {
                if (!dc3.pivot.isUndefined && dc3.pivot.usingFactor) {
                    var89.x = -Std.int(realWid3 * dc3.pivot.centerFactorX + realX3);
                    var89.y = -Std.int(realHei3 * dc3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = dc3.rawTile.width;
            var rawTileHeight2: Float = dc3.rawTile.height;
            var89 = new h2d.col.IPoint();
            if (!dc3.pivot.isUndefined && !dc3.pivot.usingFactor) {
                var89.x = -Std.int(dc3.pivot.coordX);
                var89.y = -Std.int(dc3.pivot.coordY);
            } else {
                if (!dc3.pivot.isUndefined && dc3.pivot.usingFactor) {
                    var89.x = -Std.int(rawTileWidth2 * dc3.pivot.centerFactorX);
                    var89.y = -Std.int(rawTileHeight2 * dc3.pivot.centerFactorY);
                }
            }
        }
        dc3.rawTile.dx = var89.x;
        dc3.rawTile.dy = var89.y;
        this.initChain(Std.int(dc3.rawTile.height / 2.0));
    }

    public override function initChain(offset: Int = 0): Void {
        var c: HSpriteBE;
        var slib2: SpriteLib;
        var sbChain2: HSpriteBatch;
        var idChain2: String;
        var var28: Null<Float>;
        var var29: Null<Float>;
        var hSpriteBE: HSpriteBE;
        var pivot2: SpritePivot;
        this.offsetY = offset;
        this.ceilX = (this.cx + this.xr) * 24.0;
        this.ceilY = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.heightPixel;
        this.distToCeil = Std.int((this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.ceilY);
        this.onScreenPadding = this.distToCeil;
        this.x = this.ceilX;
        this.y = this.ceilY + this.distToCeil;
        var cont2: h2d.Layers = this.cont;
        cont2.posChanged = true;
        cont2.x = this.x;
        cont2.posChanged = true;
        cont2.y = this.y;
        this.heiTileChain = this._level.slib.getTile(this.idChain, 0, (null : libs.heaps.slib.TileFlipMode)).height;
        if (this.chains != null) {
            var max: Int = Std.int(this.distToCeil / this.heiTileChain);
            for (i in 0...max) {
                c = this.chains[i];
                if (c == null) {
                    slib2 = this._level.slib;
                    sbChain2 = this.sbChain;
                    idChain2 = this.idChain;
                    var28 = 0.5;
                    var29 = cast 1;
                    if (var29 == null) {
                        var29 = 0.0;
                    }
                    if (var28 == null) {
                        var28 = 0.0;
                    }
                    if (sbChain2.tile.isDisposed() && slib2.pages.length == 1) {
                        sbChain2.tile.setTexture(slib2.pages[0].innerTex);
                    }
                    hSpriteBE = new HSpriteBE(sbChain2, slib2, idChain2, 0);
                    pivot2 = hSpriteBE.pivot;
                    pivot2.centerFactorX = cast(var28, Float);
                    pivot2.centerFactorY = cast(var29, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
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
        var var29: Float;
        var var68: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.initTingle(dir, fromHero);
        if (en.deco.CliffCraneCage.tingleSounds == null) {
            en.deco.CliffCraneCage.tingleSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/chain_cage4.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
        if (fromHero && !this.cd.fastCheck.exists(832569344)) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var var59: hxd.res.Sound = en.deco.CliffCraneCage.tingleSounds[Std.random(en.deco.CliffCraneCage.tingleSounds.length)];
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
        return en.deco.CliffCraneCage.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.CliffCraneCage.__eclids;
    }
}
