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
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
        var exitLight: HSprite = this._level.slib.h_get("transitionLight", 1.0, 1.0);
        var hSprite: HSprite = this._level.slib.h_get("transitionColumnsRight", 0.0, 1.0);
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
        var value: Float = this.r.x + this.r.w;
        var iPoint: h2d.col.IPoint;
        if (!rightColumns.destroyed && rightColumns.lib != null && rightColumns.groupName != null && rightColumns.frameData != null) {
            var frameData: FrameData = hSprite.frameData;
            hSprite.rawTile.setPosition(frameData.x, frameData.y);
            hSprite.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid2: Float = frameData.realWid;
            var realHei2: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            if (hSprite.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(hSprite.pivot.coordX + realX2);
                iPoint.y = -Std.int(hSprite.pivot.coordY + realY2);
            } else {
                if (hSprite.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid2 * hSprite.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = hSprite.rawTile.width;
            var rawTileHeight: Float = hSprite.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (hSprite.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(hSprite.pivot.coordX);
                iPoint.y = -Std.int(hSprite.pivot.coordY);
            } else {
                if (hSprite.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * hSprite.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
                }
            }
        }
        rightColumns.rawTile.dx = iPoint.x;
        rightColumns.rawTile.dy = iPoint.y;
        var endPosX: Float = value - rightColumns.rawTile.width;
        var i: Int = 0;
        while (posX < endPosX) {
            var leftColumns: HSprite;
            if (i % 2 == 0) {
                leftColumns = this._level.slib.h_get("transitionColumnsLeft", 0.0, 1.0);
            } else {
                leftColumns = this._level.slib.h_get("transitionColumnsLeftBis", 0.0, 1.0);
            }
            leftColumns.x = posX;
            leftColumns.y = posY;
            this._level.scroller.addChildAt(leftColumns, Const.DP_ROOM_BACK_DECO);
            this.sprites.push(leftColumns);
            var iPoint2: h2d.col.IPoint;
            if (!leftColumns.destroyed && leftColumns.lib != null && leftColumns.groupName != null && leftColumns.frameData != null) {
                var leftColumnsFrameData: FrameData = leftColumns.frameData;
                leftColumns.rawTile.setPosition(leftColumnsFrameData.x, leftColumnsFrameData.y);
                leftColumns.rawTile.setSize(leftColumnsFrameData.wid, leftColumnsFrameData.hei);
                var realX3: Float = leftColumnsFrameData.realX;
                var realY3: Float = leftColumnsFrameData.realY;
                var realWid3: Float = leftColumnsFrameData.realWid;
                var realHei3: Float = leftColumnsFrameData.realHei;
                iPoint2 = new h2d.col.IPoint();
                if (leftColumns.pivot.isUsingCoord()) {
                    iPoint2.x = -Std.int(leftColumns.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(leftColumns.pivot.coordY + realY3);
                } else {
                    if (leftColumns.pivot.isUsingFactor()) {
                        iPoint2.x = -Std.int(realWid3 * leftColumns.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * leftColumns.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float = leftColumns.rawTile.width;
                var rawTileHeight2: Float = leftColumns.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                if (leftColumns.pivot.isUsingCoord()) {
                    iPoint2.x = -Std.int(leftColumns.pivot.coordX);
                    iPoint2.y = -Std.int(leftColumns.pivot.coordY);
                } else {
                    if (leftColumns.pivot.isUsingFactor()) {
                        iPoint2.x = -Std.int(rawTileWidth2 * leftColumns.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * leftColumns.pivot.centerFactorY);
                    }
                }
            }
            leftColumns.rawTile.dx = iPoint2.x;
            leftColumns.rawTile.dy = iPoint2.y;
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
            var sprites: Array<HSprite>;
            sprites = cast this.sprites;
            var length: Int;
            length = sprites.length;
            sprites.splice(0, sprites.length);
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
