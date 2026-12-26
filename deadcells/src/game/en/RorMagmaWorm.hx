// This file has been completely decompiled.
package en;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
class RorMagmaWorm extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.RorMagmaWorm);
    public static var __eclids: Array<Int> = [27546, 38538];

    public var bodySprites: Array<HSprite>;
    public var fxBgBatch: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x - 8, y + 35);
        super.disableAllPhysics();
        this.frict = 1.0;
        this.isAlwaysUpdated = true;
        this.onScreenPadding = 1000;
    }

    public override function get_targetSprPosX(): Float {
        return (this.cx + this.xr) * 24.0 + Math.cos(pr.Game.ME.ftime * 0.4) * this.dy * 6.0;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 + Math.cos(pr.Game.ME.ftime * 0.4) * this.dx * 6.0;
    }

    public override function init(): Void {
        super.init();
        this.delayer.addS(null, this.comeDown, 4.0);
        this.dx = 0.03;
        this.dy = -0.7;
        var spr2: HSprite = this.spr;
        var var20: Float = Math.atan2(this.dx, -this.dy);
        spr2.posChanged = true;
        spr2.rotation = var20;
        this.fxBgBatch = this._level.fx.createExternalBatch();
        this.fxBgBatch.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.fxBgBatch, Const.DP_ROOM_WALLS_FX);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var glowPower: Float = 0.5;
        var friendsAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
        super.initSprite(friendsAtlas, "magmaWorm_head", 0.5, 0.5, Const.DP_ROOM_WALLS, true, null, null);
        this.sprScaleX = -1.0;
        super.setGlowColor(16769576, null, glowPower, this.spr);
        this.bodySprites = ([] : Array<HSprite>);
        var bodyHeight: Int = 0;
        var i: Int = 0;
        while (i < 10) {
            i++;
            var bodySpr: HSprite = new HSprite(friendsAtlas, "magmaWorm_body", 0, null);
            var bodySprPivot: SpritePivot = bodySpr.pivot;
            bodySprPivot.centerFactorX = 0.5;
            bodySprPivot.centerFactorY = 0.5;
            bodySprPivot.usingFactor = true;
            bodySprPivot.isUndefined = false;
            this.spr.addChild(bodySpr);
            var var35: h2d.col.IPoint;
            if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                var bodySprFrameData: FrameData = bodySpr.frameData;
                bodySpr.rawTile.setPosition(bodySprFrameData.x, bodySprFrameData.y);
                bodySpr.rawTile.setSize(bodySprFrameData.wid, bodySprFrameData.hei);
                var realX2: Float = bodySprFrameData.realX;
                var realY2: Float = bodySprFrameData.realY;
                var realWid2: Float = bodySprFrameData.realWid;
                var realHei2: Float = bodySprFrameData.realHei;
                var35 = new h2d.col.IPoint();
                if (bodySpr.pivot.isUsingCoord()) {
                    var35.x = -Std.int(bodySpr.pivot.coordX + realX2);
                    var35.y = -Std.int(bodySpr.pivot.coordY + realY2);
                } else {
                    if (bodySpr.pivot.isUsingFactor()) {
                        var35.x = -Std.int(realWid2 * bodySpr.pivot.centerFactorX + realX2);
                        var35.y = -Std.int(realHei2 * bodySpr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bodySpr.rawTile.width;
                var rawTileHeight: Float = bodySpr.rawTile.height;
                var35 = new h2d.col.IPoint();
                if (bodySpr.pivot.isUsingCoord()) {
                    var35.x = -Std.int(bodySpr.pivot.coordX);
                    var35.y = -Std.int(bodySpr.pivot.coordY);
                } else {
                    if (bodySpr.pivot.isUsingFactor()) {
                        var35.x = -Std.int(rawTileWidth * bodySpr.pivot.centerFactorX);
                        var35.y = -Std.int(rawTileHeight * bodySpr.pivot.centerFactorY);
                    }
                }
            }
            var bodySprRawTile: h2d.Tile = bodySpr.rawTile;
            bodySpr.rawTile.dx = var35.x;
            var bodySprRawTile2: h2d.Tile = bodySpr.rawTile;
            bodySpr.rawTile.dy = var35.y;
            var bodySprRawTile3: h2d.Tile = bodySpr.rawTile;
            var var133: Int = bodyHeight + bodySpr.rawTile.height;
            bodyHeight = var133;
            bodySpr.posChanged = true;
            bodySpr.y = var133;
            super.setGlowColor(16769576, null, glowPower, bodySpr);
            this.bodySprites.push(bodySpr);
        }
        var tailSpr: HSprite = new HSprite(friendsAtlas, "magmaWorm_tail", 0, null);
        var tailSprPivot: SpritePivot = tailSpr.pivot;
        tailSprPivot.centerFactorX = 0.5;
        tailSprPivot.centerFactorY = 0.5;
        tailSprPivot.usingFactor = true;
        tailSprPivot.isUndefined = false;
        this.spr.addChild(tailSpr);
        var var167: h2d.col.IPoint;
        if (!tailSpr.destroyed && tailSpr.lib != null && tailSpr.groupName != null && tailSpr.frameData != null) {
            var tailSprFrameData: FrameData = tailSpr.frameData;
            tailSpr.rawTile.setPosition(tailSprFrameData.x, tailSprFrameData.y);
            tailSpr.rawTile.setSize(tailSprFrameData.wid, tailSprFrameData.hei);
            var realX3: Float = tailSprFrameData.realX;
            var realY3: Float = tailSprFrameData.realY;
            var realWid3: Float = tailSprFrameData.realWid;
            var realHei3: Float = tailSprFrameData.realHei;
            var167 = new h2d.col.IPoint();
            if (tailSpr.pivot.isUsingCoord()) {
                var167.x = -Std.int(tailSpr.pivot.coordX + realX3);
                var167.y = -Std.int(tailSpr.pivot.coordY + realY3);
            } else {
                if (tailSpr.pivot.isUsingFactor()) {
                    var167.x = -Std.int(realWid3 * tailSpr.pivot.centerFactorX + realX3);
                    var167.y = -Std.int(realHei3 * tailSpr.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = tailSpr.rawTile.width;
            var rawTileHeight2: Float = tailSpr.rawTile.height;
            var167 = new h2d.col.IPoint();
            if (tailSpr.pivot.isUsingCoord()) {
                var167.x = -Std.int(tailSpr.pivot.coordX);
                var167.y = -Std.int(tailSpr.pivot.coordY);
            } else {
                if (tailSpr.pivot.isUsingFactor()) {
                    var167.x = -Std.int(rawTileWidth2 * tailSpr.pivot.centerFactorX);
                    var167.y = -Std.int(rawTileHeight2 * tailSpr.pivot.centerFactorY);
                }
            }
        }
        tailSpr.rawTile.dx = var167.x;
        tailSpr.rawTile.dy = var167.y;
        tailSpr.posChanged = true;
        tailSpr.y = bodyHeight + tailSpr.rawTile.height;
        super.setGlowColor(16769576, null, glowPower, tailSpr);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/loreroom_ror.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public function comeDown(): Void {
        var spr2: HSprite = this.spr;
        if (spr2 != null && spr2.parent != null) {
            spr2.parent.removeChild(spr2);
        }
        this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_FRONT);
        super.setPosCase(this.cx + 7, this.cy, null, null);
        var dy2: Float = this.dy;
        this.dy = -dy2;
        var spr3: HSprite = this.spr;
        var var26: Float = Math.atan2(this.dx, -this.dy);
        spr3.posChanged = true;
        spr3.rotation = var26;
        this.delayer.addS(null, this.destroy, 5.0);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var var26: Float = gameHero.cy + gameHero.yr - (this.cy + this.yr);
        if ((var26 < 0.0 ? -var26 : var26) < 23.0 && !this.cd._hasSetF(851443712, 4.0 * this.cd.baseFps, false)) {
            this._level.viewport.shakeS(1.5, 2.4, 5.5);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(283115520, 0.1 * this.cd.baseFps, false)) {
            var bodyHeight:Int = 0;
            var var27:h2d.col.IPoint;
            for (bodySpr in this.bodySprites) {
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    var bodySprFrameData:FrameData = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData.x, bodySprFrameData.y);
                    bodySpr.rawTile.setSize(bodySprFrameData.wid, bodySprFrameData.hei);
                    var realX:Float = bodySprFrameData.realX;
                    var realY:Float = bodySprFrameData.realY;
                    var realWid:Float = bodySprFrameData.realWid;
                    var realHei:Float = bodySprFrameData.realHei;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX + realX);
                        var27.y = -Std.int(bodySpr.pivot.coordY + realY);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(realWid * bodySpr.pivot.centerFactorX + realX);
                            var27.y = -Std.int(realHei * bodySpr.pivot.centerFactorY + realY);
                        }
                    }
                } else {
                    var rawTileWidth:Float = bodySpr.rawTile.width;
                    var rawTileHeight:Float = bodySpr.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX);
                        var27.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(rawTileWidth * bodySpr.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var27.x;
                bodySpr.rawTile.dy = var27.y;
                bodyHeight += bodySpr.rawTile.height;
                var dNorm:Float = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
                var dirX:Float = this.dx / dNorm;
                var dirY:Float = this.dy / dNorm;
                var posX:Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) - dirX * bodyHeight;
                var posY:Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - dirY * bodyHeight;
                var sBatch:HSpriteBatch = this.dy > 0.0 ? this._level.fx.midAddSb : this.fxBgBatch;
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    var bodySprFrameData2:FrameData = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData2.x, bodySprFrameData2.y);
                    bodySpr.rawTile.setSize(bodySprFrameData2.wid, bodySprFrameData2.hei);
                    var realX2:Float = bodySprFrameData2.realX;
                    var realY2:Float = bodySprFrameData2.realY;
                    var realWid2:Float = bodySprFrameData2.realWid;
                    var realHei2:Float = bodySprFrameData2.realHei;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX + realX2);
                        var27.y = -Std.int(bodySpr.pivot.coordY + realY2);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(realWid2 * bodySpr.pivot.centerFactorX + realX2);
                            var27.y = -Std.int(realHei2 * bodySpr.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth2:Float = bodySpr.rawTile.width;
                    var rawTileHeight2:Float = bodySpr.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX);
                        var27.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(rawTileWidth2 * bodySpr.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight2 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var27.x;
                bodySpr.rawTile.dy = var27.y;
                var leftX:Float = posX - dirY * bodySpr.rawTile.width / 2.0;
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    var bodySprFrameData3:FrameData = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData3.x, bodySprFrameData3.y);
                    bodySpr.rawTile.setSize(bodySprFrameData3.wid, bodySprFrameData3.hei);
                    var realX3:Float = bodySprFrameData3.realX;
                    var realY3:Float = bodySprFrameData3.realY;
                    var realWid3:Float = bodySprFrameData3.realWid;
                    var realHei3:Float = bodySprFrameData3.realHei;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX + realX3);
                        var27.y = -Std.int(bodySpr.pivot.coordY + realY3);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(realWid3 * bodySpr.pivot.centerFactorX + realX3);
                            var27.y = -Std.int(realHei3 * bodySpr.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    var rawTileWidth3:Float = bodySpr.rawTile.width;
                    var rawTileHeight3:Float = bodySpr.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX);
                        var27.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(rawTileWidth3 * bodySpr.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight3 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var27.x;
                bodySpr.rawTile.dy = var27.y;
                var leftY:Float = posY + dirX * bodySpr.rawTile.width / 2.0;
                this._level.fx.riskOfRainMagmaWorm(leftX, leftY, dirX, dirY, true, sBatch);
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    var bodySprFrameData4:FrameData = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData4.x, bodySprFrameData4.y);
                    bodySpr.rawTile.setSize(bodySprFrameData4.wid, bodySprFrameData4.hei);
                    var realX4:Float = bodySprFrameData4.realX;
                    var realY4:Float = bodySprFrameData4.realY;
                    var realWid4:Float = bodySprFrameData4.realWid;
                    var realHei4:Float = bodySprFrameData4.realHei;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX + realX4);
                        var27.y = -Std.int(bodySpr.pivot.coordY + realY4);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(realWid4 * bodySpr.pivot.centerFactorX + realX4);
                            var27.y = -Std.int(realHei4 * bodySpr.pivot.centerFactorY + realY4);
                        }
                    }
                } else {
                    var rawTileWidth4:Float = bodySpr.rawTile.width;
                    var rawTileHeight4:Float = bodySpr.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX);
                        var27.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(rawTileWidth4 * bodySpr.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight4 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var27.x;
                bodySpr.rawTile.dy = var27.y;
                var rightX:Float = posX + dirY * bodySpr.rawTile.width / 2.0;
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    var bodySprFrameData5:FrameData = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData5.x, bodySprFrameData5.y);
                    bodySpr.rawTile.setSize(bodySprFrameData5.wid, bodySprFrameData5.hei);
                    var realX5:Float = bodySprFrameData5.realX;
                    var realY5:Float = bodySprFrameData5.realY;
                    var realWid5:Float = bodySprFrameData5.realWid;
                    var realHei5:Float = bodySprFrameData5.realHei;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX + realX5);
                        var27.y = -Std.int(bodySpr.pivot.coordY + realY5);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(realWid5 * bodySpr.pivot.centerFactorX + realX5);
                            var27.y = -Std.int(realHei5 * bodySpr.pivot.centerFactorY + realY5);
                        }
                    }
                } else {
                    var rawTileWidth5:Float = bodySpr.rawTile.width;
                    var rawTileHeight5:Float = bodySpr.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (bodySpr.pivot.isUsingCoord()) {
                        var27.x = -Std.int(bodySpr.pivot.coordX);
                        var27.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (bodySpr.pivot.isUsingFactor()) {
                            var27.x = -Std.int(rawTileWidth5 * bodySpr.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight5 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var27.x;
                bodySpr.rawTile.dy = var27.y;
                var rightY:Float = posY - dirX * bodySpr.rawTile.width / 2.0;
                this._level.fx.riskOfRainMagmaWorm(rightX, rightY, dirX, dirY, false, sBatch);
            }
        }
    }

    public override function onLeaveMap(): Void {
    }

    public override function getCLID(): Int {
        return en.RorMagmaWorm.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.RorMagmaWorm.__eclids;
    }
}
