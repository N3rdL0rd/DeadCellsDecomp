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
            var var10: LevelMap = (this._level == null ? null : this._level.map);
            var var20: Int;
            var20 = this.cx + this.cWid;
            var cy2: Int;
            cy2 = this.cy;
            if (var10.hasColl(var20, cy2)) {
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
        var cWid2: Int = this.cWid;
        while (i < cWid2) {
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
            var var8: HSprite;
            var8 = this.arSpr[i];
            var var11: Float;
            var11 = (this.cx + i) * 24;
            var ftime2: Float;
            ftime2 = pr.Game.ME.ftime;
            var var15: Float;
            var15 = this.cy * 24;
            var var31: Float;
            var31 = Math.cos((Std.int(ftime2) + i * 10) / 20.0);
            var8.x = var11;
            var8.y = var15 + var31 * 5.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ScoringLimit.__eclids;
    }

}
