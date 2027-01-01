// This file has been completely decompiled.
package level;

import libs.Rand;
import libs.misc.Lib;

typedef CollisionBox = {
    var height: Float;
    var width: Float;
    var x: Float;
    var y: Float;
}

class HoleGenerator {
    public var capacity: Int;
    public var size: Int;
    public var stride: Int;
    public var grid: Array<Bool>;

    public function new() {
        this.capacity = -1;
    }

    public function build(wid: Int, hei: Int, density: Float, nholes: Int, seed: Int, maskGrid: Array<Bool>): Array<Bool> {
        var c: h2d.col.Voronoi.Cell;
        var cb: CollisionBox;
        this.initGrid(wid, hei);
        var rnd: Rand = new Rand(seed);
        var voronoi: h2d.col.Voronoi = new h2d.col.Voronoi(Const.VORONOI_EPSILON);
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        bounds.xMin = 0.0;
        bounds.yMin = 0.0;
        bounds.xMax = wid;
        bounds.yMax = hei;
        var npoints: Int = Std.int(wid * hei * density);
        var points = tool.VoronoiExt.genPoints(rnd, Const.VORONOI_EPSILON, 0.0, 0.0, wid, hei, npoints);
        try {
            var diag: h2d.col.Voronoi.Diagram = voronoi.compute(points, bounds);
            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
            diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
            var candidates: Array<h2d.col.Voronoi.Cell> = ([] : Array<h2d.col.Voronoi.Cell>);
            var i: Int = 0;
            var diagCells: Array<h2d.col.Voronoi.Cell> = cast diag.cells;
            while (i < diagCells.length) {
                c = diagCells[i];
                i++;
                cb = c.getBbox();
                if (cb.x <= 0.0 || cb.x + cb.width >= wid || cb.y <= 0.0 || cb.y + cb.height >= hei) {
                    continue;
                }
                candidates.push(c);
            }
            Lib.shuffleArray((cast candidates : Array<Dynamic>), rnd.random);
            var n2: Int = wid * hei;
            var tmpGrid2: Array<Bool> = [];
            if (n2 > 0) {
                tmpGrid2[n2 - 1] = cast(null, Bool);
            }
            var tmpGrid: Array<Bool> = tmpGrid2;
            for (c in candidates) {
                for (i in 0...tmpGrid.length) {
                    tmpGrid[i] = false;
                }
                var valid: Bool = true;
                for (y in 0...hei) {
                    for (x in 0...wid) {
                        if (valid && c.pointIntersection(x + 0.5, y + 0.5) >= 0) {
                            if (!maskGrid[x + y * wid]) {
                                valid = false;
                                break;
                            }
                            tmpGrid[x + y * wid] = true;
                        }
                    }
                }
                if (valid) {
                    for (y in 0...hei) {
                        for (x in 0...wid) {
                            if (tmpGrid[x + y * wid]) {
                                this.grid[x + y * this.stride] = true;
                            }
                        }
                    }
                    nholes--;
                }
                if (nholes <= 0) {
                    break;
                }
            }
        } catch (var23:Dynamic) {
        }
        return this.grid;
    }

    public function initGrid(wid: Int, hei: Int): Void {
        this.size = wid * hei;
        if (this.capacity < this.size) {
            var n: Int = wid * hei;
            var grid: Array<Bool> = [];
            if (n > 0) {
                grid[n - 1] = cast(null, Bool);
            }
            this.grid = grid;
        }
        var size: Int = this.size;
        for (i in 0...size) {
            this.grid[i] = false;
        }
        this.stride = wid;
        this.capacity = this.size;
    }
}
