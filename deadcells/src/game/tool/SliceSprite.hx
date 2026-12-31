// This file has been completely decompiled.
package tool;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class SliceSprite {
    public static function slice(e: Entity, sliceCount: Int = 1, depth: Null<Int>): Array<en.SlicePart> {
        if (e.spr == null) {
            return ([] : Array<en.SlicePart>);
        }
        var level_: pr.Level = pr.Game.ME.curLevel;
        var slicedPart: Array<en.SlicePart> = ([] : Array<en.SlicePart>);
        var randConst: Float = en.SlicePart.SLICE_MASK_WID * (-0.1 + (Math.random() * 0.4 : Float));
        var randXMul: Float = 0.4 + Math.random() * 0.6;
        var isUnderSliceLine: ((Int, Int) -> Bool) = function(n: Int, __lam1: Int): Bool {
            return n <= (__lam1 * (randXMul : Float) : Float) + (randConst : Float);
        };
        for (i in 0...sliceCount) {
            var sprX: Float = e.spr.x;
            var sprY: Float = e.spr.y;
            var eSpr: HSprite = e.spr;
            var iPoint: h2d.col.IPoint;
            if (!eSpr.destroyed && eSpr.lib != null && eSpr.groupName != null && eSpr.frameData != null) {
                var frameData: FrameData = eSpr.frameData;
                eSpr.rawTile.setPosition(frameData.x, frameData.y);
                eSpr.rawTile.setSize(frameData.wid, frameData.hei);
                var realX2: Float = frameData.realX;
                var realY2: Float = frameData.realY;
                var realWid: Float = frameData.realWid;
                var realHei: Float = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                var pivot2: SpritePivot = eSpr.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    iPoint.x = -Std.int(eSpr.pivot.coordX + realX2);
                    iPoint.y = -Std.int(eSpr.pivot.coordY + realY2);
                } else {
                    var owner = eSpr.pivot;
                    if (!owner.isUndefined && owner.usingFactor) {
                        iPoint.x = -Std.int(realWid * eSpr.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * eSpr.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = eSpr.rawTile.width;
                var rawTileHeight: Float = eSpr.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var pivot3: SpritePivot = eSpr.pivot;
                if (!pivot3.isUndefined && !pivot3.usingFactor) {
                    iPoint.x = -Std.int(eSpr.pivot.coordX);
                    iPoint.y = -Std.int(eSpr.pivot.coordY);
                } else {
                    var pivot4: SpritePivot = eSpr.pivot;
                    if (!pivot4.isUndefined && pivot4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * eSpr.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * eSpr.pivot.centerFactorY);
                    }
                }
            }
            eSpr.rawTile.dx = iPoint.x;
            eSpr.rawTile.dy = iPoint.y;
            var slicePart: en.SlicePart = new en.SlicePart(level_, sprX, sprY - eSpr.rawTile.height * 0.5, e, false, Const.DP_ROOM_MAIN_BACK, isUnderSliceLine);
            slicePart.init();
            slicedPart.push(slicePart);
            var slicePart2: en.SlicePart = new en.SlicePart(level_, e.spr.x, e.spr.y, e, true, Const.DP_ROOM_MAIN, isUnderSliceLine);
            slicePart2.init();
            slicedPart.push(slicePart2);
        }
        return slicedPart;
    }
}
