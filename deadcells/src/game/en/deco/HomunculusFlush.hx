// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.Emitter;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class HomunculusFlush extends en.Deco {
    public static var __eclids: Array<Int> = [10492, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.HomunculusFlush);

    public var emit: Emitter;
    public var front: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.isAlwaysUpdated = true;
        this.xr = 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "homonculusFlushBg", 0.5, cast 0, Const.DP_ROOM_BACK_DECO, true, 0.5, null);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainFrontWalls");
        var var61: Null<Float> = 0.5;
        var var63: Null<Float> = cast 0;
        if (var63 == null) {
            var63 = 0.0;
        }
        if (var61 == null) {
            var61 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "homonculusFlushFg", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var61, Float);
        pivot2.centerFactorY = cast(var63, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.front = hSprite;
        this._level.scroller.addChildAt(this.front, Const.DP_ROOM_FRONT);
        var fx2: Fx = this._level.fx;
        var emitter: Emitter = new Emitter("hflush" + this.__uid, 60);
        if (null != null) {
            emitter.x = cast(null, Float);
        }
        if (null != null) {
            emitter.y = cast(null, Float);
        }
        if (null != null) {
            emitter.tickS = cast(null, Float);
        }
        emitter.padding = 100;
        fx2.emitters.push(emitter);
        emitter.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx2.viewport;
        var x2: Float = emitter.x;
        var y2: Float = emitter.y;
        var padding2: Int = emitter.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var pivot2: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = emitter.wid;
            if (x2 + wid2 >= pivot2) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = emitter.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        this.emit = emitter;
        var emit2: Emitter = this.emit;
        var var88: Float = this.cx + this.xr;
        var var92: Float = this.cy + this.yr;
        var spr2: HSprite = this.spr;
        var var48: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var48 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var48.x = -Std.int(spr2.pivot.coordX + realX2);
                var48.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var48.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var48.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var48 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var48.x = -Std.int(spr2.pivot.coordX);
                var48.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var48.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var48.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var48.x;
        spr2.rawTile.dy = var48.y;
        emit2.x = var88 * 24.0;
        emit2.y = var92 * 24.0 + spr2.rawTile.height;
        if (null != null) {
            emit2.wid = cast(null, Float);
        }
        if (null != null) {
            emit2.hei = cast(null, Float);
        }
        if (null == null && null != null) {
            emit2.hei = cast(null, Float);
        }
        this.emit.onUpdate = function() {
        if (!this.emit.cd.fastCheck.exists(465567744)) {
            var emitCd2: Cooldown = this.emit.cd;
            var emitCd: Cooldown = this.emit.cd;
            emitCd2._setCd(465567744, (0.2 + Math.random() * 1.8) * emitCd.baseFps, null);
            this._level.fx.drips(this.emit.x + Math.random() * 10.0 * (Std.random(2) * 2 - 1), this.emit.y, 1 + Std.random(4), (Std.random(3) == 0 ? 13144360 : 6849710), null, null);
        }
    };
        this.emit.activeCond = function(): Bool {
        if (!this.isOutOfGame) {
            return this.cd.fastCheck.exists(721420288);
        }
        return false;
    };
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.front != null) {
            this.front.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this._level.fx.killEmitters("hflush" + this.__uid);
        this.emit = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var front2: HSprite = this.front;
        front2.posChanged = true;
        var var4: Float;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        front2.x = var4;
        front2.posChanged = true;
        var var15: Float;
        if (this.spr != null) {
            var15 = this.spr.y;
        } else {
            var15 = (this.cy + this.yr) * 24.0;
        }
        front2.y = var15;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            var var21: Bool;
            if (e.awake) {
                var var47: Int;
                if (e._level == null) {
                    var47 = -1;
                } else {
                    var var13: LevelMap;
                    if (e._level == null) {
                        var13 = null;
                    } else {
                        var13 = e._level.map;
                    }
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var var56: Int;
                    if (eCx >= 0 && eCx < var13.wid && eCy >= 0 && eCy < var13.hei) {
                        var56 = var13.cellToRoom[eCx + eCy * var13.wid];
                    } else {
                        var56 = -1;
                    }
                    var47 = var56;
                }
                var var61: Int;
                if (this._level == null) {
                    var61 = -1;
                } else {
                    var var63: LevelMap;
                    if (this._level == null) {
                        var63 = null;
                    } else {
                        var63 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var var75: Int;
                    if (cx2 >= 0 && cx2 < var63.wid && cy2 >= 0 && cy2 < var63.hei) {
                        var75 = var63.cellToRoom[cx2 + cy2 * var63.wid];
                    } else {
                        var75 = -1;
                    }
                    var61 = var75;
                }
                var21 = var47 == var61;
            } else {
                var21 = false;
            }
            if (var21) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(721420288, this.cd.baseFps, false);
                break;
            }
        }
        for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 17969) : Array<en.Homunculus>)) {
            var var110: Int;
            if (e1._level == null) {
                var110 = -1;
            } else {
                var var112: LevelMap;
                if (e1._level == null) {
                    var112 = null;
                } else {
                    var112 = e1._level.map;
                }
                var e1Cx: Int;
                e1Cx = e1.cx;
                var e1Cy: Int;
                e1Cy = e1.cy;
                var var125: Int;
                if (e1Cx >= 0 && e1Cx < var112.wid && e1Cy >= 0 && e1Cy < var112.hei) {
                    var125 = var112.cellToRoom[e1Cx + e1Cy * var112.wid];
                } else {
                    var125 = -1;
                }
                var110 = var125;
            }
            var var131: Int;
            if (this._level == null) {
                var131 = -1;
            } else {
                var var133: LevelMap;
                if (this._level == null) {
                    var133 = null;
                } else {
                    var133 = this._level.map;
                }
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var var146: Int;
                if (cx3 >= 0 && cx3 < var133.wid && cy3 >= 0 && cy3 < var133.hei) {
                    var146 = var133.cellToRoom[cx3 + cy3 * var133.wid];
                } else {
                    var146 = -1;
                }
                var131 = var146;
            }
            if (var110 == var131) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3._setF(721420288, this.cd.baseFps, false);
                break;
            }
        }
        if (this.cd.fastCheck.exists(721420288) && !this.cd._hasSetS(893386752, (1.0 + Math.random() * 3.0), false)) {
            var i: Int = 0;
            var var222: Int = 1 + Std.random(2);
            while (i < var222) {
                i++;
                var var223: pr.Level;
                var223 = this._level;
                var var227: Float;
                var227 = this.cx + this.xr;
                var var234: Float;
                var234 = -12.0 + Math.random() * 24.0;
                var var238: Float;
                var238 = this.cy + this.yr;
                var var243: Float;
                var243 = 1.0 + Math.random() * 7.0;
                var var34: Null<Int>;
                var34 = 3627049;
                if (var34 == null) {
                    var34 = 7278867;
                }
                var e2: en.BodyPart;
                e2 = new en.BodyPart(var223, var227 * 24.0 + var234, var238 * 24.0 + var243, ([] : Array<{ var k: String; var t: Float; }>), 5715735, var34, false, true, null, null);
                e2.init();
                var e2Cd: tool.Cooldown;
                e2Cd = e2.cd;
                var e2Cd2: tool.Cooldown;
                e2Cd2 = e2.cd;
                var var259: Float;
                var259 = 2.0 + Math.random() * 4.0;
                var baseFps2: Float;
                baseFps2 = e2Cd2.baseFps;
                var var264: Float;
                var264 = Math.ffloor(var259 * e2Cd2.baseFps * 1000.0);
                var var266: Float;
                var266 = var264 / 1000.0;
                var fastCheck2: haxe.ds.IntMap<Dynamic>;
                fastCheck2 = e2Cd.fastCheck;
                var get5: Dynamic;
                get5 = e2Cd.fastCheck.get(132120576);
                var var270: tool.Cooldown.CdInst;
                var270 = get5;
                if (var270 == null || !(var266 < var270.frames) || !false) {
                    if (var266 <= 0.0 && var270 != null) {
                        if (var270 != null) {
                            e2Cd.cdList.remove(var270);
                            var270.frames = 0.0;
                            e2Cd.fastCheck.remove(var270.k);
                        }
                    } else {
                        if (var270 != null) {
                            var270.frames = var266;
                        } else {
                            var cdInst4: tool.Cooldown.CdInst;
                            cdInst4 = new tool.Cooldown.CdInst(132120576, var266);
                            e2Cd.fastCheck.set(132120576, cdInst4);
                            e2Cd.cdList.push(cdInst4);
                        }
                    }
                }
                e2.isAlwaysUpdated = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.HomunculusFlush.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.HomunculusFlush.__clid;
    }
}
