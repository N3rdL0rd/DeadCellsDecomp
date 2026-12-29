// This file has been completely decompiled.
package en.mob.boss.death;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DeathArenaWall extends en.inter.ForceField {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.death.DeathArenaWall);
    public static var __eclids: Array<Int> = [58788, 47407, 47977, 38538];

    public var wallSprites: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int, startClosed: Bool) {
        super(lvl, x, y, startClosed);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.wallSprites = ([] : Array<HSprite>);
    }

    public override function fixedUpdate(): Void {
    }

    public override function open(): Void {
        if (!this.closed) {
            return;
        }
        this.closed = false;
        super.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        this.hide();
        if (this._level.game.isScoring()) {
            var var9: Room;
            if (this._level == null) {
                var9 = null;
            } else {
                var var10: LevelMap = (this._level == null ? null : this._level.map);
                var9 = var10.getRoomAt(this.cx, this.cy);
            }
            if (var9.rType == "ScoreDoor") {
                HUD.ME.minimap.stopTracking(this);
            }
        }
    }

    public override function close(feedbacks: Null<Bool> = true): Void {
        if (this.closed) {
            return;
        }
        this.closed = true;
        super.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        if (cast(feedbacks, Bool)) {
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_mamatick_side_charge.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        this.show();
    }

    public function show(): Void {
        var gameHero: en.Hero = this._level.game.hero;
        var dirToHero: Int = (gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1));
        var posX: Int = (dirToHero == 1 ? this.cx * 24 : (this.cx + 1) * 24);
        var curY: Float = (this.cy + 0.5) * 24.0;
        var endY: Float = curY - this.cHei * 24;
        var lastFrame: Int = -1;
        var rndFunc: ((Int) -> Int) = function(n: Int): Int {
        var rnd: Int = Std.random(n);
        while (rnd == lastFrame) {
            rnd = Std.random(n);
        }
        return rnd;
    };
        while (endY < curY) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var rtSpriteParent25: h2d.Object<Dynamic> = null;
            var spriteFrame: Int = 0;
            if (spriteFrame < 0 || !assetsGameElements.groups.exists("WallCorps") || (assetsGameElements.groups.get("WallCorps") : LibGroup).frames.length <= spriteFrame) {
                throw "Unknown group " + "WallCorps";
            }
            var var29: Null<Int> = (rndFunc == null ? Std.random : rndFunc)((assetsGameElements.groups.get("WallCorps") : LibGroup).frames.length);
            var rtSpriteSmooth25: Null<Bool> = null;
            if (var29 == null) {
                var29 = 0;
            }
            var spr: HSprite = new HSprite(assetsGameElements, "WallCorps", var29, null);
            if (rtSpriteParent25 != null) {
                rtSpriteParent25.addChild(spr);
            }
            var sprPivot: SpritePivot = spr.pivot;
            sprPivot.centerFactorX = 0.0;
            sprPivot.centerFactorY = 0.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            if (rtSpriteSmooth25 != null) {
                spr.smooth = rtSpriteSmooth25;
            }
            lastFrame = spr.frame;
            var sprPivot2: SpritePivot = spr.pivot;
            sprPivot2.centerFactorX = 0.5;
            sprPivot2.centerFactorY = 0.5;
            sprPivot2.usingFactor = true;
            sprPivot2.isUndefined = false;
            spr.posChanged = true;
            spr.rotation += Math.PI / 2.0;
            spr.posChanged = true;
            spr.scaleY = dirToHero;
            spr.posChanged = true;
            spr.x = posX;
            var var44: h2d.col.IPoint;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
                var sprFrameData: FrameData = spr.frameData;
                spr.rawTile.setPosition(sprFrameData.x, sprFrameData.y);
                spr.rawTile.setSize(sprFrameData.wid, sprFrameData.hei);
                var realX2: Float = sprFrameData.realX;
                var realY2: Float = sprFrameData.realY;
                var realWid2: Float = sprFrameData.realWid;
                var realHei2: Float = sprFrameData.realHei;
                var44 = new h2d.col.IPoint();
                var owner2836 = spr.pivot;
                if (!owner2836.isUndefined && !owner2836.usingFactor) {
                    var44.x = -Std.int(spr.pivot.coordX + realX2);
                    var44.y = -Std.int(spr.pivot.coordY + realY2);
                } else {
                    var owner3324 = spr.pivot;
                    if (!owner3324.isUndefined && owner3324.usingFactor) {
                        var44.x = -Std.int(realWid2 * spr.pivot.centerFactorX + realX2);
                        var44.y = -Std.int(realHei2 * spr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = spr.rawTile.width;
                var rawTileHeight: Float = spr.rawTile.height;
                var44 = new h2d.col.IPoint();
                var owner3902 = spr.pivot;
                if (!owner3902.isUndefined && !owner3902.usingFactor) {
                        var44.x = -Std.int(spr.pivot.coordX);
                    var44.y = -Std.int(spr.pivot.coordY);
                } else {
                    var owner4209 = spr.pivot;
                    if (!owner4209.isUndefined && owner4209.usingFactor) {
                        var44.x = -Std.int(rawTileWidth * spr.pivot.centerFactorX);
                        var44.y = -Std.int(rawTileHeight * spr.pivot.centerFactorY);
                    }
                }
            }
            spr.rawTile.dx = var44.x;
            spr.rawTile.dy = var44.y;
            spr.posChanged = true;
            spr.y = curY - spr.rawTile.width * 0.5;
            this._level.scroller.addChildAt(spr, Const.DP_ROOM_MAIN_BACK);
            var var215: h2d.col.IPoint;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null && spr.frameData != null) {
                var sprFrameData2: FrameData = spr.frameData;
                spr.rawTile.setPosition(sprFrameData2.x, sprFrameData2.y);
                spr.rawTile.setSize(sprFrameData2.wid, sprFrameData2.hei);
                var realX3: Float = sprFrameData2.realX;
                var realY3: Float = sprFrameData2.realY;
                var realWid3: Float = sprFrameData2.realWid;
                var realHei3: Float = sprFrameData2.realHei;
                var215 = new h2d.col.IPoint();
                var owner5477 = spr.pivot;
                if (!owner5477.isUndefined && !owner5477.usingFactor) {
                    var215.x = -Std.int(spr.pivot.coordX + realX3);
                    var215.y = -Std.int(spr.pivot.coordY + realY3);
                } else {
                    { var pv2 = spr.pivot;
                if (!pv2.isUndefined && pv2.usingFactor) {
                        var215.x = -Std.int(realWid3 * spr.pivot.centerFactorX + realX3);
                        var215.y = -Std.int(realHei3 * spr.pivot.centerFactorY + realY3);
                    } }
                }
            } else {
                var rawTileWidth2: Float = spr.rawTile.width;
                var rawTileHeight2: Float = spr.rawTile.height;
                var215 = new h2d.col.IPoint();
                var pv1 = spr.pivot;
                if (!pv1.isUndefined && !pv1.usingFactor) {
                    var215.x = -Std.int(spr.pivot.coordX);
                    var215.y = -Std.int(spr.pivot.coordY);
                } else {
                    { var pv3 = spr.pivot;
                if (!pv3.isUndefined && pv3.usingFactor) {
                        var215.x = -Std.int(rawTileWidth2 * spr.pivot.centerFactorX);
                        var215.y = -Std.int(rawTileHeight2 * spr.pivot.centerFactorY);
                    } }
                }
            }
            spr.rawTile.dx = var215.x;
            spr.rawTile.dy = var215.y;
            curY -= spr.rawTile.width;
            this.wallSprites.push(spr);
        }
        var rtSpriteSmooth126: Null<Bool> = null;
        var rtSpriteParent126: h2d.Object<Dynamic> = null;
        var spr1: HSprite = new HSprite(Assets.gameElements, "WallHands", 0, null);
        if (rtSpriteParent126 != null) {
            rtSpriteParent126.addChild(spr1);
        }
        var spr1Pivot: SpritePivot = spr1.pivot;
        spr1Pivot.centerFactorX = 0.0;
        spr1Pivot.centerFactorY = 0.0;
        spr1Pivot.usingFactor = true;
        spr1Pivot.isUndefined = false;
        if (rtSpriteSmooth126 != null) {
            spr1.smooth = rtSpriteSmooth126;
        }
        var spr1Pivot2: SpritePivot = spr1.pivot;
        spr1Pivot2.centerFactorX = 0.0;
        spr1Pivot2.centerFactorY = 0.5;
        spr1Pivot2.usingFactor = true;
        spr1Pivot2.isUndefined = false;
        spr1.posChanged = true;
        spr1.rotation += Math.PI / 2.0;
        spr1.posChanged = true;
        spr1.scaleY = dirToHero;
        spr1.posChanged = true;
        spr1.x = posX;
        spr1.posChanged = true;
        spr1.y = (this.cy + 0.5) * 24.0;
        this._level.scroller.addChildAt(spr1, Const.DP_ROOM_MAIN_BACK);
        this.wallSprites.push(spr1);
        var pixelOffset: Int = 0;
        for (spr1 in this.wallSprites) {
            var destY: Float;
            destY = spr1.y;
            spr1.posChanged = true;
            spr1.y -= 480 - pixelOffset;
            var tw2: Tweenie;
            tw2 = this.tw;
            

            
            

            

            var _tween: Tween;
            _tween = tw2.create_(function(): Dynamic { return spr1.y; }, function(_setV: Dynamic): Void {
                spr1.posChanged = true;
                spr1.y = cast(_setV, Float);
            }, null, destY, TType.TLinear, 800.0);
            pixelOffset += 4;
            super.setGlowColor(2442752, null, null, spr1);
        }
    }

    public function hide(): Void {
        for (spr in this.wallSprites) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
        }
        var wallSprites2: Array<HSprite> = cast this.wallSprites;
        wallSprites2.splice(0, wallSprites2.length);
    }

    public override function getCLID(): Int {
        return en.mob.boss.death.DeathArenaWall.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.death.DeathArenaWall.__eclids;
    }

    public static function __anon_30232(spr: HSprite, _setV: Dynamic): Void {
        spr.posChanged = true;
        spr.y = cast(_setV, Float);
    }
}
