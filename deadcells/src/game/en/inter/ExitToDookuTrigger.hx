// This file has been completely decompiled.
package en.inter;

import cine.ExitLevelWalk;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class ExitToDookuTrigger extends en.Interactive {
    public static var __eclids: Array<Int> = [29064, 47977, 38538];
    @:s public var used: Bool;
    @:s public var r: { var h: Float; var w: Float; var x: Float; var y: Float; };
    public var sprites: Array<HSprite>;

    public function new(lvl: pr.Level, ox: Float, oy: Int, w: Int, h: Int, dir: Int) {
        super(lvl, 0, 0);
        var var20: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var20) {
            this.onDirChange(var20);
        }
        @:bypassAccessor this.dir = var20;
        super.setPosPixel((ox + w * 0.5) * 24.0, (oy + h) * 24 - 1);
        this.r = { x: ox * 24.0, y: oy * 24, w: w * 24, h: h * 24 };
        this.hei = h * 24;
        this.radius = w * 0.5 * 24.0;
        this.used = false;
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.sprites = ([] : Array<HSprite>);
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var var7: Null<Float> = 1.0;
        var var8: Null<Float> = 1.0;
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var7 == null) {
            var7 = 0.0;
        }
        var exitLight: HSprite = new HSprite(this._level.slib, "transitionLight", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(exitLight);
        }
        var exitLightPivot: SpritePivot = exitLight.pivot;
        exitLightPivot.centerFactorX = cast(var7, Float);
        exitLightPivot.centerFactorY = cast(var8, Float);
        exitLightPivot.usingFactor = true;
        exitLightPivot.isUndefined = false;
        if (__dcNs != null) {
            exitLight.smooth = __dcNs;
        }
        var var65: Null<Float> = 0.0;
        var var22: Null<Float> = 1.0;
        var __dcNp2: Null<h2d.Object> = null;
        var __dcNs2: Null<Bool> = null;
        if (var22 == null) {
            var22 = 0.0;
        }
        if (var65 == null) {
            var65 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "transitionColumnsRight", 0, null);
        if (__dcNp2 != null) {
            __dcNp2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var65, Float);
        pivot2.centerFactorY = cast(var22, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs2 != null) {
            hSprite.smooth = __dcNs2;
        }
        var rightColumns: HSprite = hSprite;
        this._level.scroller.addChildAt(exitLight, Const.DP_ROOM_BACK_DECO);
        this._level.scroller.addChildAt(rightColumns, Const.DP_ROOM_BACK_DECO);
        this.sprites.push(exitLight);
        this.sprites.push(rightColumns);
        var posX: Float = this.r.x;
        var posY: Float = this.r.y + this.r.h;
        exitLight.scaleX *= -1.0;
        exitLight.blendMode = h2d.BlendMode.Add;
        exitLight.x = posX;
        exitLight.y = posY;
        var var100: Float = this.r.x + this.r.w;
        var var44: h2d.col.IPoint;
        if (!rightColumns.destroyed && rightColumns.lib != null && rightColumns.groupName != null && rightColumns.frameData != null) {
            var frameData2: FrameData = hSprite.frameData;
            hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
            hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var44 = new h2d.col.IPoint();
            if (hSprite.pivot.isUsingCoord()) {
                var44.x = -Std.int(hSprite.pivot.coordX + realX2);
                var44.y = -Std.int(hSprite.pivot.coordY + realY2);
            } else {
                if (hSprite.pivot.isUsingFactor()) {
                    var44.x = -Std.int(realWid2 * hSprite.pivot.centerFactorX + realX2);
                    var44.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = hSprite.rawTile.width;
            var rawTileHeight: Float = hSprite.rawTile.height;
            var44 = new h2d.col.IPoint();
            if (hSprite.pivot.isUsingCoord()) {
                var44.x = -Std.int(hSprite.pivot.coordX);
                var44.y = -Std.int(hSprite.pivot.coordY);
            } else {
                if (hSprite.pivot.isUsingFactor()) {
                    var44.x = -Std.int(rawTileWidth * hSprite.pivot.centerFactorX);
                    var44.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                }
            }
        }
        rightColumns.rawTile.dx = var44.x;
        rightColumns.rawTile.dy = var44.y;
        var endPosX: Float = var100 - rightColumns.rawTile.width;
        var i: Int = 0;
        while (posX < endPosX) {
            var leftColumns: HSprite;
            if (i % 2 == 0) {
                var var177: Null<Float> = 0.0;
                var var51: Null<Float> = 1.0;
                var __dcNp3: Null<h2d.Object> = null;
                var __dcNs3: Null<Bool> = null;
                if (var51 == null) {
                    var51 = 0.0;
                }
                if (var177 == null) {
                    var177 = 0.0;
                }
                leftColumns = new HSprite(this._level.slib, "transitionColumnsLeft", 0, null);
                if (__dcNp3 != null) {
                    __dcNp3.addChild(leftColumns);
                }
                var leftColumnsPivot: SpritePivot = leftColumns.pivot;
                leftColumnsPivot.centerFactorX = cast(var177, Float);
                leftColumnsPivot.centerFactorY = cast(var51, Float);
                leftColumnsPivot.usingFactor = true;
                leftColumnsPivot.isUndefined = false;
                if (__dcNs3 != null) {
                    leftColumns.smooth = __dcNs3;
                }
            } else {
                var var193: Null<Float> = 0.0;
                var var195: Null<Float> = 1.0;
                var __dcNp4: Null<h2d.Object> = null;
                var __dcNs4: Null<Bool> = null;
                if (var195 == null) {
                    var195 = 0.0;
                }
                if (var193 == null) {
                    var193 = 0.0;
                }
                leftColumns = new HSprite(this._level.slib, "transitionColumnsLeftBis", 0, null);
                if (__dcNp4 != null) {
                    __dcNp4.addChild(leftColumns);
                }
                var leftColumnsPivot2: SpritePivot = leftColumns.pivot;
                leftColumnsPivot2.centerFactorX = cast(var193, Float);
                leftColumnsPivot2.centerFactorY = cast(var195, Float);
                leftColumnsPivot2.usingFactor = true;
                leftColumnsPivot2.isUndefined = false;
                if (__dcNs4 != null) {
                    leftColumns.smooth = __dcNs4;
                }
            }
            leftColumns.x = posX;
            leftColumns.y = posY;
            this._level.scroller.addChildAt(leftColumns, Const.DP_ROOM_BACK_DECO);
            this.sprites.push(leftColumns);
            var var237: h2d.col.IPoint;
            if (!leftColumns.destroyed && leftColumns.lib != null && leftColumns.groupName != null && leftColumns.frameData != null) {
                var leftColumnsFrameData: FrameData = leftColumns.frameData;
                leftColumns.rawTile.setPosition(leftColumnsFrameData.x, leftColumnsFrameData.y);
                leftColumns.rawTile.setSize(leftColumnsFrameData.wid, leftColumnsFrameData.hei);
                var realX3: Float = leftColumnsFrameData.realX;
                var realY3: Float = leftColumnsFrameData.realY;
                var realWid3: Float = leftColumnsFrameData.realWid;
                var realHei3: Float = leftColumnsFrameData.realHei;
                var237 = new h2d.col.IPoint();
                if (leftColumns.pivot.isUsingCoord()) {
                    var237.x = -Std.int(leftColumns.pivot.coordX + realX3);
                    var237.y = -Std.int(leftColumns.pivot.coordY + realY3);
                } else {
                    if (leftColumns.pivot.isUsingFactor()) {
                        var237.x = -Std.int(realWid3 * leftColumns.pivot.centerFactorX + realX3);
                        var237.y = -Std.int(realHei3 * leftColumns.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = leftColumns.rawTile.width;
                var rawTileHeight2: Float = leftColumns.rawTile.height;
                var237 = new h2d.col.IPoint();
                if (leftColumns.pivot.isUsingCoord()) {
                    var237.x = -Std.int(leftColumns.pivot.coordX);
                    var237.y = -Std.int(leftColumns.pivot.coordY);
                } else {
                    if (leftColumns.pivot.isUsingFactor()) {
                        var237.x = -Std.int(rawTileWidth2 * leftColumns.pivot.centerFactorX);
                        var237.y = -Std.int(rawTileHeight2 * leftColumns.pivot.centerFactorY);
                    }
                }
            }
            leftColumns.rawTile.dx = var237.x;
            leftColumns.rawTile.dy = var237.y;
            posX += leftColumns.rawTile.width;
            i++;
        }
        rightColumns.x = posX;
        rightColumns.y = posY;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "destroy") {
            this.destroy();
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function trigger(by: Entity): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        if (!this.used) {
            this.used = true;
            new ExitLevelWalk(this._level.game, this._level.game.hero, this, "DookuArena");
        }
    }

    public override function destroy(): Void {
        super.destroy();
        for (spr in this.sprites) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
            var sprites2: Array<HSprite>;
            sprites2 = cast this.sprites;
            var length2: Int;
            length2 = sprites2.length;
            sprites2.splice(0, sprites2.length);
        }
    }

    public override function outOfGameUpdate(): Void {
        super.outOfGameUpdate();
        for (e in this._team.members) {
            if ((e.cx + e.xr) * 24.0 >= this.r.x && (e.cx + e.xr) * 24.0 < this.r.x + this.r.w && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= this.r.y && (e.cy + e.yr) * 24.0 - e.hei * 0.5 <= this.r.y + this.r.h) {
                this.trigger(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in this._team.members) {
            if ((e.cx + e.xr) * 24.0 >= this.r.x && (e.cx + e.xr) * 24.0 < this.r.x + this.r.w && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= this.r.y && (e.cy + e.yr) * 24.0 - e.hei * 0.5 <= this.r.y + this.r.h) {
                this.trigger(e);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ExitToDookuTrigger.__eclids;
    }

}
