// This file has been completely decompiled.
package en.inter;

import cine.ExitToAdele;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class ExitToDeathTrigger extends en.Interactive {
    public static var __eclids: Array<Int> = [16136, 47977, 38538];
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
        Assets.loadAtlas(DynamicLoadAtlas.FxDeath);
        this.sprites = ([] : Array<HSprite>);
        var var8: Null<Float> = 1.0;
        var var9: Null<Float> = 1.0;
        var dcNs1: Null<Bool> = null;
        var dcNp1: Null<h2d.Object> = null;
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var8 == null) {
            var8 = 0.0;
        }
        var exitLight: HSprite = new HSprite(this._level.slib, "transitionLight", 0, null);
        if (dcNp1 != null) {
            dcNp1.addChild(exitLight);
        }
        var exitLightPivot: SpritePivot = exitLight.pivot;
        exitLightPivot.centerFactorX = cast(var8, Float);
        exitLightPivot.centerFactorY = cast(var9, Float);
        exitLightPivot.usingFactor = true;
        exitLightPivot.isUndefined = false;
        if (dcNs1 != null) {
            exitLight.smooth = dcNs1;
        }
        var var66: Null<Float> = 0.0;
        var var23: Null<Float> = 1.0;
        var dcNs2: Null<Bool> = null;
        var dcNp2: Null<h2d.Object> = null;
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var66 == null) {
            var66 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "transitionColumnsRight", 0, null);
        if (dcNp2 != null) {
            dcNp2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var66, Float);
        pivot2.centerFactorY = cast(var23, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (dcNs2 != null) {
            hSprite.smooth = dcNs2;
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
        var var101: Float = this.r.x + this.r.w;
        var var45: h2d.col.IPoint;
        if (!rightColumns.destroyed && rightColumns.lib != null && rightColumns.groupName != null && rightColumns.frameData != null) {
            var frameData2: FrameData = hSprite.frameData;
            hSprite.rawTile.setPosition(frameData2.x, frameData2.y);
            hSprite.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var45 = new h2d.col.IPoint();
            if (hSprite.pivot.isUsingCoord()) {
                var45.x = -Std.int(hSprite.pivot.coordX + realX2);
                var45.y = -Std.int(hSprite.pivot.coordY + realY2);
            } else if (hSprite.pivot.isUsingFactor()) {
                var45.x = -Std.int(realWid2 * hSprite.pivot.centerFactorX + realX2);
                var45.y = -Std.int(realHei2 * hSprite.pivot.centerFactorY + realY2);
            }
        } else {
            var rawTileWidth: Float = hSprite.rawTile.width;
            var rawTileHeight: Float = hSprite.rawTile.height;
            var45 = new h2d.col.IPoint();
            if (hSprite.pivot.isUsingCoord()) {
                var45.x = -Std.int(hSprite.pivot.coordX);
                var45.y = -Std.int(hSprite.pivot.coordY);
            } else if (hSprite.pivot.isUsingFactor()) {
                var45.x = -Std.int(rawTileWidth * hSprite.pivot.centerFactorX);
                var45.y = -Std.int(rawTileHeight * hSprite.pivot.centerFactorY);
            }
        }
        rightColumns.rawTile.dx = var45.x;
        rightColumns.rawTile.dy = var45.y;
        var endPosX: Float = var101 - rightColumns.rawTile.width;
        var i: Int = 0;
        while (posX < endPosX) {
            var leftColumns: HSprite;
            if (i % 2 == 0) {
                var var178: Null<Float> = 0.0;
                var var52: Null<Float> = 1.0;
                var dcNs3: Null<Bool> = null;
                var dcNp3: Null<h2d.Object> = null;
                if (var52 == null) {
                    var52 = 0.0;
                }
                if (var178 == null) {
                    var178 = 0.0;
                }
                leftColumns = new HSprite(this._level.slib, "transitionColumnsLeft", 0, null);
                if (dcNp3 != null) {
                    dcNp3.addChild(leftColumns);
                }
                var leftColumnsPivot: SpritePivot = leftColumns.pivot;
                leftColumnsPivot.centerFactorX = cast(var178, Float);
                leftColumnsPivot.centerFactorY = cast(var52, Float);
                leftColumnsPivot.usingFactor = true;
                leftColumnsPivot.isUndefined = false;
                if (dcNs3 != null) {
                    leftColumns.smooth = dcNs3;
                }
            } else {
                var var194: Null<Float> = 0.0;
                var var196: Null<Float> = 1.0;
                var dcNs4: Null<Bool> = null;
                var dcNp4: Null<h2d.Object> = null;
                if (var196 == null) {
                    var196 = 0.0;
                }
                if (var194 == null) {
                    var194 = 0.0;
                }
                leftColumns = new HSprite(this._level.slib, "transitionColumnsLeftBis", 0, null);
                if (dcNp4 != null) {
                    dcNp4.addChild(leftColumns);
                }
                var leftColumnsPivot2: SpritePivot = leftColumns.pivot;
                leftColumnsPivot2.centerFactorX = cast(var194, Float);
                leftColumnsPivot2.centerFactorY = cast(var196, Float);
                leftColumnsPivot2.usingFactor = true;
                leftColumnsPivot2.isUndefined = false;
                if (dcNs4 != null) {
                    leftColumns.smooth = dcNs4;
                }
            }
            leftColumns.x = posX;
            leftColumns.y = posY;
            this._level.scroller.addChildAt(leftColumns, Const.DP_ROOM_BACK_DECO);
            this.sprites.push(leftColumns);
            var var238: h2d.col.IPoint;
            if (!leftColumns.destroyed && leftColumns.lib != null && leftColumns.groupName != null && leftColumns.frameData != null) {
                var leftColumnsFrameData: FrameData = leftColumns.frameData;
                leftColumns.rawTile.setPosition(leftColumnsFrameData.x, leftColumnsFrameData.y);
                leftColumns.rawTile.setSize(leftColumnsFrameData.wid, leftColumnsFrameData.hei);
                var realX3: Float = leftColumnsFrameData.realX;
                var realY3: Float = leftColumnsFrameData.realY;
                var realWid3: Float = leftColumnsFrameData.realWid;
                var realHei3: Float = leftColumnsFrameData.realHei;
                var238 = new h2d.col.IPoint();
                if (leftColumns.pivot.isUsingCoord()) {
                    var238.x = -Std.int(leftColumns.pivot.coordX + realX3);
                    var238.y = -Std.int(leftColumns.pivot.coordY + realY3);
                } else if (leftColumns.pivot.isUsingFactor()) {
                    var238.x = -Std.int(realWid3 * leftColumns.pivot.centerFactorX + realX3);
                    var238.y = -Std.int(realHei3 * leftColumns.pivot.centerFactorY + realY3);
                }
            } else {
                var rawTileWidth2: Float = leftColumns.rawTile.width;
                var rawTileHeight2: Float = leftColumns.rawTile.height;
                var238 = new h2d.col.IPoint();
                if (leftColumns.pivot.isUsingCoord()) {
                    var238.x = -Std.int(leftColumns.pivot.coordX);
                    var238.y = -Std.int(leftColumns.pivot.coordY);
                } else if (leftColumns.pivot.isUsingFactor()) {
                    var238.x = -Std.int(rawTileWidth2 * leftColumns.pivot.centerFactorX);
                    var238.y = -Std.int(rawTileHeight2 * leftColumns.pivot.centerFactorY);
                }
            }
            leftColumns.rawTile.dx = var238.x;
            leftColumns.rawTile.dy = var238.y;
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
            new ExitToAdele(this._level.game, this._level.game.hero, this, "DeathArena");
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
        return en.inter.ExitToDeathTrigger.__eclids;
    }

}
