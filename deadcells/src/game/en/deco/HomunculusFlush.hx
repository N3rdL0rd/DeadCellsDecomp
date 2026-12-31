// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.HParticle.Emitter;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class HomunculusFlush extends en.Deco {
    public static var __eclids: Array<Int> = [10492, 56110, 38538];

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
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 0;
        var rtSpriteSmooth: Null<Bool> = null;
        var rtSpriteParent: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "homonculusFlushFg", 0);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtSpriteSmooth != null) {
            hSprite.smooth = rtSpriteSmooth;
        }
        this.front = hSprite;
        this._level.scroller.addChildAt(this.front, Const.DP_ROOM_FRONT);
        var fx2: Fx = this._level.fx;
        var ex: Null<Float> = null;
        var ey: Null<Float> = null;
        var etick: Null<Float> = null;
        var e: Emitter = new Emitter("hflush" + this.__uid, 60);
        if (ex != null) {
            e.x = ex;
        }
        if (ey != null) {
            e.y = ey;
        }
        if (etick != null) {
            e.tickS = etick;
        }
        e.padding = 100;
        fx2.emitters.push(e);
        e.activeCond = () -> {
            var viewport: Viewport = fx2.viewport;
            var x2: Float = e.x;
            var y2: Float = e.y;
            var padding: Int = e.padding;
            if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) {
                return false;
            }
            if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) {
                return false;
            }
            return true;
        };
        this.emit = e;
        var emit: Emitter = this.emit;
        var x: Float = (this.cx + this.xr) * 24.0;
        var yPx: Float = (this.cy + this.yr) * 24.0;
        var spr: HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
            var frameData: FrameData = spr.frameData;
            spr.rawTile.setPosition(frameData.x, frameData.y);
            spr.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot: SpritePivot = spr.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(spr.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr.pivot.coordY + realY2);
            } else {
                var factorPivot: SpritePivot = spr.pivot;
                if (!factorPivot.isUndefined && factorPivot.usingFactor) {
                    iPoint.x = -Std.int(realWid * spr.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * spr.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr.rawTile.width;
            var rawTileHeight: Float = spr.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot: SpritePivot = spr.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                iPoint.x = -Std.int(spr.pivot.coordX);
                iPoint.y = -Std.int(spr.pivot.coordY);
            } else {
                var factorPivot: SpritePivot = spr.pivot;
                if (!factorPivot.isUndefined && factorPivot.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr.pivot.centerFactorY);
                }
            }
        }
        spr.rawTile.dx = iPoint.x;
        spr.rawTile.dy = iPoint.y;
        var ewid: Null<Float> = null;
        var ehei: Null<Float> = null;
        emit.x = x;
        emit.y = yPx + spr.rawTile.height;
        if (ewid != null) {
            emit.wid = ewid;
        }
        if (ehei != null) {
            emit.hei = ehei;
        }
        if (ehei == null && ewid != null) {
            emit.hei = ewid;
        }
        this.emit.onUpdate = function() {
        if (!this.emit.cd.has("drips")) {
            var emitCd2: Cooldown = this.emit.cd;
            var emitCd: Cooldown = this.emit.cd;
            emitCd2.setF("drips", (0.2 + Math.random() * 1.8) * emitCd.baseFps, true, null);
            this._level.fx.drips(this.emit.x + Math.random() * 10.0 * (Std.random(2) * 2 - 1), this.emit.y, 1 + Std.random(4), (Std.random(3) == 0 ? 13144360 : 6849710), null, null);
        }
    };
        this.emit.activeCond = function(): Bool {
        if (!this.isOutOfGame) {
            return this.cd.has("active");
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
        var front: HSprite = this.front;
        front.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        front.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
            var flag: Bool;
            if (e.awake) {
                var cellToRoom2: Int;
                if (e._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom: Int = (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei ? levelMap.cellToRoom[eCx + eCy * levelMap.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (this._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                flag = cellToRoom2 == cellToRoom;
            } else {
                flag = false;
            }
            if (flag) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2.setF("active", this.cd.baseFps, false);
                break;
            }
        }
        for (e in (cast this._level.entitiesByClass.get(17969) : Array<en.Homunculus>)) {
            var cellToRoom: Int;
            if (e._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap3: LevelMap = (e._level == null ? null : e._level.map);
                var e1Cx: Int;
                e1Cx = e.cx;
                var e1Cy: Int;
                e1Cy = e.cy;
                var cellToRoom3: Int = (e1Cx >= 0 && e1Cx < levelMap3.wid && e1Cy >= 0 && e1Cy < levelMap3.hei ? levelMap3.cellToRoom[e1Cx + e1Cy * levelMap3.wid] : -1);
                cellToRoom = cellToRoom3;
            }
            var cellToRoom2: Int;
            if (this._level == null) {
                cellToRoom2 = -1;
            } else {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var cellToRoom4: Int = (cx3 >= 0 && cx3 < levelMap4.wid && cy3 >= 0 && cy3 < levelMap4.hei ? levelMap4.cellToRoom[cx3 + cy3 * levelMap4.wid] : -1);
                cellToRoom2 = cellToRoom4;
            }
            if (cellToRoom == cellToRoom2) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3.setF("active", this.cd.baseFps, false);
                break;
            }
        }
        if (this.cd.has("active") && !this.cd.hasSetS("part", (1.0 + Math.random() * 3.0), false)) {
            var i: Int = 0;
            var rand: Int = 1 + Std.random(2);
            while (i < rand) {
                i++;
                var level2: pr.Level;
                level2 = this._level;
                var cellX: Float;
                cellX = this.cx + this.xr;
                var value2: Float;
                value2 = -12.0 + Math.random() * 24.0;
                var cellY: Float;
                cellY = this.cy + this.yr;
                var rand: Float;
                rand = 1.0 + Math.random() * 7.0;
                var bloodCol: Null<Int>;
                bloodCol = 3627049;
                if (bloodCol == null) {
                    bloodCol = 7278867;
                }
                var e: en.BodyPart;
                e = new en.BodyPart(level2, cellX * 24.0 + value2, cellY * 24.0 + rand, ([] : Array<{ var k: String; var t: Float; }>), 5715735, bloodCol, false, true, null, null);
                e.init();
                var e2Cd: tool.Cooldown;
                e2Cd = e.cd;
                var e2Cd2: tool.Cooldown;
                e2Cd2 = e.cd;
                var rand2: Float;
                rand2 = 2.0 + Math.random() * 4.0;
                var baseFps: Float;
                baseFps = e2Cd2.baseFps;
                var ffloor: Float;
                ffloor = Math.ffloor(rand2 * e2Cd2.baseFps * 1000.0);
                var frames: Float;
                frames = ffloor / 1000.0;
                var fastCheck: haxe.ds.IntMap<Dynamic>;
                fastCheck = e2Cd.fastCheck;
                var get5: Dynamic;
                get5 = e2Cd.fastCheck.get(e2Cd.key("alive"));
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = get5;
                if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                    if (frames <= 0.0 && toolCdInst != null) {
                        if (toolCdInst != null) {
                            e2Cd.cdList.remove(toolCdInst);
                            toolCdInst.frames = 0.0;
                            e2Cd.fastCheck.remove(toolCdInst.k);
                        }
                    } else {
                        if (toolCdInst != null) {
                            toolCdInst.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(132120576, frames);
                            e2Cd.fastCheck.set(e2Cd.key("alive"), cdInst);
                            e2Cd.cdList.push(cdInst);
                        }
                    }
                }
                e.isAlwaysUpdated = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.HomunculusFlush.__eclids;
    }
}
