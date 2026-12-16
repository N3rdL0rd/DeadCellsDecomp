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
        var var35: h2d.col.IPoint;
        var var167: h2d.col.IPoint;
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
            if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                var bodySprFrameData: FrameData = bodySpr.frameData;
                bodySpr.rawTile.setPosition(bodySprFrameData.x, bodySprFrameData.y);
                bodySpr.rawTile.setSize(bodySprFrameData.wid, bodySprFrameData.hei);
                var realX2: Float = bodySprFrameData.realX;
                var realY2: Float = bodySprFrameData.realY;
                var realWid2: Float = bodySprFrameData.realWid;
                var realHei2: Float = bodySprFrameData.realHei;
                var35 = new h2d.col.IPoint();
                if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                    var35.x = -Std.int(bodySpr.pivot.coordX + realX2);
                    var35.y = -Std.int(bodySpr.pivot.coordY + realY2);
                } else {
                    if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                        var35.x = -Std.int(realWid2 * bodySpr.pivot.centerFactorX + realX2);
                        var35.y = -Std.int(realHei2 * bodySpr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bodySpr.rawTile.width;
                var rawTileHeight: Float = bodySpr.rawTile.height;
                var35 = new h2d.col.IPoint();
                if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                    var35.x = -Std.int(bodySpr.pivot.coordX);
                    var35.y = -Std.int(bodySpr.pivot.coordY);
                } else {
                    if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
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
        if (!tailSpr.destroyed && tailSpr.lib != null && tailSpr.groupName != null && tailSpr.frameData != null) {
            var tailSprFrameData: FrameData = tailSpr.frameData;
            tailSpr.rawTile.setPosition(tailSprFrameData.x, tailSprFrameData.y);
            tailSpr.rawTile.setSize(tailSprFrameData.wid, tailSprFrameData.hei);
            var realX3: Float = tailSprFrameData.realX;
            var realY3: Float = tailSprFrameData.realY;
            var realWid3: Float = tailSprFrameData.realWid;
            var realHei3: Float = tailSprFrameData.realHei;
            var167 = new h2d.col.IPoint();
            if (!tailSpr.pivot.isUndefined && !tailSpr.pivot.usingFactor) {
                var167.x = -Std.int(tailSpr.pivot.coordX + realX3);
                var167.y = -Std.int(tailSpr.pivot.coordY + realY3);
            } else {
                if (!tailSpr.pivot.isUndefined && tailSpr.pivot.usingFactor) {
                    var167.x = -Std.int(realWid3 * tailSpr.pivot.centerFactorX + realX3);
                    var167.y = -Std.int(realHei3 * tailSpr.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = tailSpr.rawTile.width;
            var rawTileHeight2: Float = tailSpr.rawTile.height;
            var167 = new h2d.col.IPoint();
            if (!tailSpr.pivot.isUndefined && !tailSpr.pivot.usingFactor) {
                var167.x = -Std.int(tailSpr.pivot.coordX);
                var167.y = -Std.int(tailSpr.pivot.coordY);
            } else {
                if (!tailSpr.pivot.isUndefined && tailSpr.pivot.usingFactor) {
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
        var var13: Bool;
        var var36: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var52: Bool;
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var var26: Float = gameHero.cy + gameHero.yr - (this.cy + this.yr);
        if ((var26 < 0.0 ? -var26 : var26) < 23.0) {
            var cd2: tool.Cooldown = this.cd;
            var var32: Float = 4.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(851443712)) {
                var13 = true;
            } else {
                var36 = Math.ffloor(var32 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(851443712);
                if (get2 == null || !(var36 < get2.frames) || !false) {
                    if (var36 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var36;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(851443712, var36);
                            cd2.fastCheck.set(851443712, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var52 = !var13;
        } else {
            var52 = false;
        }
        if (var52) {
            this._level.viewport.shakeS(1.5, 2.4, 5.5);
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var bodySprFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid3: Float;
        var realHei2: Float;
        var var27: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var dNorm: Float;
        var dirX: Float;
        var dirY: Float;
        var var153: Float;
        var posX: Float;
        var var163: Float;
        var posY: Float;
        var sBatch: HSpriteBatch;
        var bodySprFrameData2: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid2: Float;
        var realHei3: Float;
        var var190: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight2: Float;
        var leftX: Float;
        var bodySprFrameData3: FrameData;
        var realX4: Float;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var279: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight3: Float;
        var leftY: Float;
        var bodySprFrameData4: FrameData;
        var realX5: Float;
        var realY5: Float;
        var realWid5: Float;
        var realHei5: Float;
        var var373: h2d.col.IPoint;
        var rawTileWidth4: Float;
        var rawTileHeight4: Float;
        var rightX: Float;
        var bodySprFrameData5: FrameData;
        var realX6: Float;
        var realY6: Float;
        var realWid6: Float;
        var realHei6: Float;
        var var464: h2d.col.IPoint;
        var rawTileWidth5: Float;
        var rawTileHeight5: Float;
        var rightY: Float;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var47: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(283115520)) {
            var9 = true;
        } else {
            var var50: Float = Math.ffloor(var47 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(283115520);
            if (get2 == null || !(var50 < get2.frames) || !false) {
                if (var50 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var50;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(283115520, var50);
                        cd2.fastCheck.set(283115520, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var bodyHeight: Int = 0;
            for (bodySpr in this.bodySprites) {
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    bodySprFrameData = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData.x, bodySprFrameData.y);
                    bodySpr.rawTile.setSize(bodySprFrameData.wid, bodySprFrameData.hei);
                    realX2 = bodySprFrameData.realX;
                    realY2 = bodySprFrameData.realY;
                    realWid3 = bodySprFrameData.realWid;
                    realHei2 = bodySprFrameData.realHei;
                    var27 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var27.x = -Std.int(bodySpr.pivot.coordX + realX2);
                        var27.y = -Std.int(bodySpr.pivot.coordY + realY2);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var27.x = -Std.int(realWid3 * bodySpr.pivot.centerFactorX + realX2);
                            var27.y = -Std.int(realHei2 * bodySpr.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    rawTileWidth = bodySpr.rawTile.width;
                    rawTileHeight = bodySpr.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var27.x = -Std.int(bodySpr.pivot.coordX);
                        var27.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var27.x = -Std.int(rawTileWidth * bodySpr.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var27.x;
                bodySpr.rawTile.dy = var27.y;
                bodyHeight += bodySpr.rawTile.height;
                dNorm = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
                dirX = this.dx / dNorm;
                dirY = this.dy / dNorm;
                if (this.spr != null) {
                    var153 = this.spr.x;
                } else {
                    var153 = (this.cx + this.xr) * 24.0;
                }
                posX = var153 - dirX * bodyHeight;
                if (this.spr != null) {
                    var163 = this.spr.y;
                } else {
                    var163 = (this.cy + this.yr) * 24.0;
                }
                posY = var163 - dirY * bodyHeight;
                if (this.dy > 0.0) {
                    sBatch = this._level.fx.midAddSb;
                } else {
                    sBatch = this.fxBgBatch;
                }
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    bodySprFrameData2 = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData2.x, bodySprFrameData2.y);
                    bodySpr.rawTile.setSize(bodySprFrameData2.wid, bodySprFrameData2.hei);
                    realX3 = bodySprFrameData2.realX;
                    realY3 = bodySprFrameData2.realY;
                    realWid2 = bodySprFrameData2.realWid;
                    realHei3 = bodySprFrameData2.realHei;
                    var190 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var190.x = -Std.int(bodySpr.pivot.coordX + realX3);
                        var190.y = -Std.int(bodySpr.pivot.coordY + realY3);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var190.x = -Std.int(realWid2 * bodySpr.pivot.centerFactorX + realX3);
                            var190.y = -Std.int(realHei3 * bodySpr.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    rawTileWidth2 = bodySpr.rawTile.width;
                    rawTileHeight2 = bodySpr.rawTile.height;
                    var190 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var190.x = -Std.int(bodySpr.pivot.coordX);
                        var190.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var190.x = -Std.int(rawTileWidth2 * bodySpr.pivot.centerFactorX);
                            var190.y = -Std.int(rawTileHeight2 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var190.x;
                bodySpr.rawTile.dy = var190.y;
                leftX = posX - dirY * bodySpr.rawTile.width / 2.0;
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    bodySprFrameData3 = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData3.x, bodySprFrameData3.y);
                    bodySpr.rawTile.setSize(bodySprFrameData3.wid, bodySprFrameData3.hei);
                    realX4 = bodySprFrameData3.realX;
                    realY4 = bodySprFrameData3.realY;
                    realWid4 = bodySprFrameData3.realWid;
                    realHei4 = bodySprFrameData3.realHei;
                    var279 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var279.x = -Std.int(bodySpr.pivot.coordX + realX4);
                        var279.y = -Std.int(bodySpr.pivot.coordY + realY4);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var279.x = -Std.int(realWid4 * bodySpr.pivot.centerFactorX + realX4);
                            var279.y = -Std.int(realHei4 * bodySpr.pivot.centerFactorY + realY4);
                        }
                    }
                } else {
                    rawTileWidth3 = bodySpr.rawTile.width;
                    rawTileHeight3 = bodySpr.rawTile.height;
                    var279 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var279.x = -Std.int(bodySpr.pivot.coordX);
                        var279.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var279.x = -Std.int(rawTileWidth3 * bodySpr.pivot.centerFactorX);
                            var279.y = -Std.int(rawTileHeight3 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var279.x;
                bodySpr.rawTile.dy = var279.y;
                leftY = posY + dirX * bodySpr.rawTile.width / 2.0;
                this._level.fx.riskOfRainMagmaWorm(leftX, leftY, dirX, dirY, true, sBatch);
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    bodySprFrameData4 = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData4.x, bodySprFrameData4.y);
                    bodySpr.rawTile.setSize(bodySprFrameData4.wid, bodySprFrameData4.hei);
                    realX5 = bodySprFrameData4.realX;
                    realY5 = bodySprFrameData4.realY;
                    realWid5 = bodySprFrameData4.realWid;
                    realHei5 = bodySprFrameData4.realHei;
                    var373 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var373.x = -Std.int(bodySpr.pivot.coordX + realX5);
                        var373.y = -Std.int(bodySpr.pivot.coordY + realY5);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var373.x = -Std.int(realWid5 * bodySpr.pivot.centerFactorX + realX5);
                            var373.y = -Std.int(realHei5 * bodySpr.pivot.centerFactorY + realY5);
                        }
                    }
                } else {
                    rawTileWidth4 = bodySpr.rawTile.width;
                    rawTileHeight4 = bodySpr.rawTile.height;
                    var373 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var373.x = -Std.int(bodySpr.pivot.coordX);
                        var373.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var373.x = -Std.int(rawTileWidth4 * bodySpr.pivot.centerFactorX);
                            var373.y = -Std.int(rawTileHeight4 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var373.x;
                bodySpr.rawTile.dy = var373.y;
                rightX = posX + dirY * bodySpr.rawTile.width / 2.0;
                if (!bodySpr.destroyed && bodySpr.lib != null && bodySpr.groupName != null && bodySpr.frameData != null) {
                    bodySprFrameData5 = bodySpr.frameData;
                    bodySpr.rawTile.setPosition(bodySprFrameData5.x, bodySprFrameData5.y);
                    bodySpr.rawTile.setSize(bodySprFrameData5.wid, bodySprFrameData5.hei);
                    realX6 = bodySprFrameData5.realX;
                    realY6 = bodySprFrameData5.realY;
                    realWid6 = bodySprFrameData5.realWid;
                    realHei6 = bodySprFrameData5.realHei;
                    var464 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var464.x = -Std.int(bodySpr.pivot.coordX + realX6);
                        var464.y = -Std.int(bodySpr.pivot.coordY + realY6);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var464.x = -Std.int(realWid6 * bodySpr.pivot.centerFactorX + realX6);
                            var464.y = -Std.int(realHei6 * bodySpr.pivot.centerFactorY + realY6);
                        }
                    }
                } else {
                    rawTileWidth5 = bodySpr.rawTile.width;
                    rawTileHeight5 = bodySpr.rawTile.height;
                    var464 = new h2d.col.IPoint();
                    if (!bodySpr.pivot.isUndefined && !bodySpr.pivot.usingFactor) {
                        var464.x = -Std.int(bodySpr.pivot.coordX);
                        var464.y = -Std.int(bodySpr.pivot.coordY);
                    } else {
                        if (!bodySpr.pivot.isUndefined && bodySpr.pivot.usingFactor) {
                            var464.x = -Std.int(rawTileWidth5 * bodySpr.pivot.centerFactorX);
                            var464.y = -Std.int(rawTileHeight5 * bodySpr.pivot.centerFactorY);
                        }
                    }
                }
                bodySpr.rawTile.dx = var464.x;
                bodySpr.rawTile.dy = var464.y;
                rightY = posY - dirX * bodySpr.rawTile.width / 2.0;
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
