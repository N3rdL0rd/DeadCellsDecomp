// This file has been completely decompiled.
package parallax;

import level.LevelDisp;
import libs.Process;
import parallax.ScrollingDir;

class ScrollingParallax extends Process {
    public var enabled: Bool;
    public var scrollingParallaxes: Array<ScrollingParallaxData>;
    public var lDisp: LevelDisp;
    public var dir: ScrollingDir;
    public var parralaxHeight: Int;
    public var replaceYLimit: Float;
    public var lastParallax: ScrollingParallaxData;
    public var lvl: pr.Level;

    public function new(lvl: pr.Level, dir: ScrollingDir, p: Parallax, inf: Rows.LevelParallaxRow, replaceYLimit: Float, repeatCount: Int = 1) {
        this.replaceYLimit = 0.0;
        this.parralaxHeight = 0;
        @:bypassAccessor this.dir = ScrollingDir.BottomToTop;
        this.enabled = true;
        super(lvl);
        this.scrollingParallaxes = ([] : Array<ScrollingParallaxData>);
        this.lvl = lvl;
        this.lDisp = lvl.lDisp;
        this.replaceYLimit = replaceYLimit;
        @:bypassAccessor this.dir = dir;
        this.lastParallax = new ScrollingParallaxData(p, inf, cast(inf.props.scrollY, Float));
        this.scrollingParallaxes.push(this.lastParallax);
        if (p.children[0] != null) {
            if ((cast p.children[0] : h2d.Bitmap) != null) {
                this.parralaxHeight = (cast p.children[0] : h2d.Bitmap).tile.height;
                this.generateParallaxes(repeatCount);
                return;
            }
        }
        this.enabled = false;
    }

    public function generateParallaxes(repeatCount: Int): Void {
        var nextRepeatCount: Int = repeatCount + 1;
        for (i in 1...nextRepeatCount) {
            var dir: ScrollingDir;
            dir = this.dir;
            var p: Parallax;
            p = this.lDisp.generateParallax(this.lastParallax.inf);
            p.y = this.lastParallax.p.y - this.parralaxHeight * i;
            var lastParallaxInf2: Rows.LevelParallaxRow;
            lastParallaxInf2 = this.lastParallax.inf;
            var lastParallaxInf: Rows.LevelParallaxRow;
            lastParallaxInf = this.lastParallax.inf;
            var props: Rows.LevelParallaxRowProps;
            props = lastParallaxInf.props;
            var newPar: ScrollingParallaxData;
            newPar = new ScrollingParallaxData(p, lastParallaxInf2, cast(lastParallaxInf.props.scrollY, Float));
            this.scrollingParallaxes.push(newPar);
        }
    }

    public function rePosParallax(scrollingObj: ScrollingParallaxData): Void {
        var bounds: h2d.col.Bounds = this.lDisp.getParallaxBounds(scrollingObj.inf);
        var positionBounds: h2d.col.Bounds = (bounds != null ? bounds : this.lvl.map.bounds);
        var dir: ScrollingDir = this.dir;
        var scrollingObjP: Parallax = scrollingObj.p;
        scrollingObjP.x = (positionBounds.xMax - positionBounds.xMin) * scrollingObj.inf.position.levelX + cast(scrollingObj.inf.position.offsetX, Int);
        scrollingObjP.y = this.lastParallax.p.y + this.parralaxHeight;
        this.lastParallax = scrollingObj;
    }

    public override function update(): Void {
        if (!this.enabled) {
            return;
        }
        for (toScroll in this.scrollingParallaxes) {
            var dir: ScrollingDir;
            dir = this.dir;
            if (toScroll.p.y < this.replaceYLimit) {
                this.rePosParallax(toScroll);
            }
            var toScrollP: Parallax;
            toScrollP = toScroll.p;
            toScrollP.posChanged = true;
            var y2: Float;
            y2 = toScrollP.y;
            @:bypassAccessor toScrollP.y += this.tmod * toScroll.speed;
        }
    }
}

class ScrollingParallaxData {
    public var p: Parallax;
    public var inf: Rows.LevelParallaxRow;
    public var speed: Float;

    public function new(p: Parallax, inf: Rows.LevelParallaxRow, speed: Float) {
        this.p = p;
        this.inf = inf;
        this.speed = speed;
    }
}
