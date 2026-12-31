// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class ScoringLimit extends en.Interactive {
    public static var __eclids: Array<Int> = [63100, 47977, 38538];

    @:s public var cWid: Int;
    @:s public var cHei: Int;
    public var arSpr: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.radius = 12.0;
        this.cHei = 1;
        this.cWid = 1;
        while (true) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int;
            n = this.cx + this.cWid;
            var cy2: Int;
            cy2 = this.cy;
            if (levelMap.hasColl(n, cy2)) {
                break;
            }
            this.cWid++;
        }
        this.hei = 24.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.arSpr = ([] : Array<HSprite>);
        var i: Int = 0;
        var cWid: Int = this.cWid;
        while (i < cWid) {
            i++;
            var sp: HSprite = new HSprite(Assets.common, "startDailyRun", 0, null);
            if (null != null) {
                null.addChild(sp);
            }
            var spPivot: SpritePivot = sp.pivot;
            spPivot.centerFactorX = 0.0;
            spPivot.centerFactorY = 0.0;
            spPivot.usingFactor = true;
            spPivot.isUndefined = false;
            if (null != null) {
                sp.smooth = null;
            }
            sp.blendMode = h2d.BlendMode.Add;
            this._level.scroller.addChildAt(sp, this.curLayer);
            this.arSpr.push(sp);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.arSpr) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var arSprLength: Int = this.arSpr.length;
        for (i in 0...arSprLength) {
            var arSpr: HSprite;
            arSpr = this.arSpr[i];
            var x: Float;
            x = (this.cx + i) * 24;
            var ftime: Float;
            ftime = pr.Game.ME.ftime;
            var value: Float;
            value = this.cy * 24;
            var value2: Float;
            value2 = Math.cos((Std.int(ftime) + i * 10) / 20.0);
            arSpr.x = x;
            arSpr.y = value + value2 * 5.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ScoringLimit.__eclids;
    }
}
