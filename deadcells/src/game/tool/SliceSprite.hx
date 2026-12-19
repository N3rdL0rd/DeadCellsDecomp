// This file has been completely decompiled.
package tool;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_6601 {
    Ctx(arg0: Float, arg1: Float);
}

class SliceSprite {
    public static function slice(e: Entity, sliceCount: Int = 1, depth: Null<Int>): Array<en.SlicePart> {
        if (e.spr == null) {
            return ([] : Array<en.SlicePart>);
        }
        var level_: pr.Level = pr.Game.ME.curLevel;
        var slicedPart: Array<en.SlicePart> = ([] : Array<en.SlicePart>);
        var var50: Int = en.SlicePart.SLICE_MASK_WID;
        var var51: Float = Math.random() * 0.4;
        var randConst: Float = var50 * (-0.1 + var51);
        var randXMul: Float = 0.4 + Math.random() * 0.6;
        var isUnderSliceLine: ((Int, Int) -> Bool) = (__lam0: Int, __lam1: Int) -> __anon_35079(__ClosureCtx_6601.Ctx(randConst, randXMul), __lam0, __lam1);
        var i: Int = 0;
        while (i < sliceCount) {
            i++;
            var sprX: Float = e.spr.x;
            var sprY: Float = e.spr.y;
            var eSpr: HSprite = e.spr;
            var var33: h2d.col.IPoint;
            if (!eSpr.destroyed && eSpr.lib != null && eSpr.groupName != null && eSpr.frameData != null) {
                var frameData2: FrameData = eSpr.frameData;
                eSpr.rawTile.setPosition(frameData2.x, frameData2.y);
                eSpr.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                var33 = new h2d.col.IPoint();
                var pivot2: SpritePivot = eSpr.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    var33.x = -Std.int(eSpr.pivot.coordX + realX2);
                    var33.y = -Std.int(eSpr.pivot.coordY + realY2);
                } else {
                    if (!eSpr.pivot.isUndefined && eSpr.pivot.usingFactor) {
                        var33.x = -Std.int(realWid2 * eSpr.pivot.centerFactorX + realX2);
                        var33.y = -Std.int(realHei2 * eSpr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = eSpr.rawTile.width;
                var rawTileHeight: Float = eSpr.rawTile.height;
                var33 = new h2d.col.IPoint();
                var pivot3: SpritePivot = eSpr.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    var33.x = -Std.int(eSpr.pivot.coordX);
                    var33.y = -Std.int(eSpr.pivot.coordY);
                } else {
                    if (!eSpr.pivot.isUndefined && eSpr.pivot.usingFactor) {
                        var33.x = -Std.int(rawTileWidth * eSpr.pivot.centerFactorX);
                        var33.y = -Std.int(rawTileHeight * eSpr.pivot.centerFactorY);
                    }
                }
            }
            var rawTile2: h2d.Tile = eSpr.rawTile;
            eSpr.rawTile.dx = var33.x;
            var rawTile3: h2d.Tile = eSpr.rawTile;
            eSpr.rawTile.dy = var33.y;
            var rawTile4: h2d.Tile = eSpr.rawTile;
            var rawTileHeight2: Float = eSpr.rawTile.height;
            var slicePart: en.SlicePart = new en.SlicePart(level_, sprX, sprY - rawTileHeight2 * 0.5, e, false, Const.DP_ROOM_MAIN_BACK, isUnderSliceLine);
            slicePart.init();
            slicedPart.push(slicePart);
            var slicePart2: en.SlicePart = new en.SlicePart(level_, e.spr.x, e.spr.y, e, true, Const.DP_ROOM_MAIN, isUnderSliceLine);
            slicePart2.init();
            slicedPart.push(slicePart2);
        }
        return slicedPart;
    }

    public static function __anon_35079(randConst: __ClosureCtx_6601, randXMul: Int, y: Int): Bool {
        var var6: Float = (switch (randConst) { case __ClosureCtx_6601.Ctx(_, __param): __param; });
        var var7: Float = y * var6;
        var var8: Float = (switch (randConst) { case __ClosureCtx_6601.Ctx(__param, _): __param; });
        return randXMul <= var7 + var8;
    }
}
