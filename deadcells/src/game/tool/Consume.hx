// This file has been completely decompiled.
package tool;

import libs.Rand;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import shader.Consume as Pkg_shader_Consume;
import libs.heaps.HParticle;
import libs.heaps.HParticle.HParticleList;
import libs.heaps.HParticle.ParticlePool;
class Consume {
    public var root: h2d.Object<Dynamic>;
    public var parts: ParticlePool;
    public var batch: HSpriteBatch;
    public var map: h3d.mat.Texture;
    public var wid: Int;
    public var hei: Int;

    public function new(spr: HSprite, glowingBorder: Bool) {
        this.wid = spr.frameData.wid;
        this.hei = spr.frameData.hei;
        this.map = new h3d.mat.Texture(this.wid, this.hei, [h3d.mat.TextureFlags.Target], null, null);
        this.map.set_filter(h3d.mat.Filter.Nearest);
        this.root = new h2d.Object<Dynamic>(spr.getScene());
        var bg: h2d.Graphics = new h2d.Graphics(this.root);
        bg.beginFill(-1);
        bg.drawRect(0.0, 0.0, this.wid, this.hei);
        bg.endFill();
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.batch = new HSpriteBatch(assetsFx.pages[0], this.root);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.parts = new ParticlePool(assetsFx2.pages[0], 32, 30);
        this.batch.blendMode = h2d.BlendMode.Multiply;
        this.batch.hasRotationScale = true;
        this.root.set_visible(false);
        var s: Pkg_shader_Consume = (cast spr.getShader(Pkg_shader_Consume) : Pkg_shader_Consume);
        if (s != null) {
            spr.removeShader(s);
        }
        (cast spr.addShader(new Pkg_shader_Consume(this.map, glowingBorder)) : Pkg_shader_Consume);
    }

    public static function genPoints(wid: Int, hei: Int, n: Int, dir: tool.ConsumeDir, rng: Rand): Array<h2d.col.Point> {
        var voronoi: h2d.col.Voronoi = new h2d.col.Voronoi(0.1);
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        bounds.xMin = 0.0;
        bounds.yMin = 0.0;
        bounds.xMax = wid;
        bounds.yMax = hei;
        var points = tool.VoronoiExt.genPoints(rng, 0.1, (bounds.xMax - bounds.xMin) * 0.1, (bounds.yMax - bounds.yMin) * 0.1, (bounds.xMax - bounds.xMin) * 0.9, (bounds.yMax - bounds.yMin) * 0.9, n);
        var diag: h2d.col.Voronoi.Diagram = voronoi.compute(points, bounds);
        diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(voronoi, diag, bounds);
        var ppts: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
        for (c in diag.cells) {
            ppts.push(tool.VoronoiExt.cellCentroid(c));
        }
        if (dir != tool.ConsumeDir.Left && dir != tool.ConsumeDir.Right) {
            if (dir == tool.ConsumeDir.Down) {
                var var61: ((Dynamic, Dynamic) -> Int);
                if (__anon_34832 == null) {
                    var61 = null;
                } else {
                    var61 = __anon_34832;
                }
                ppts.sort(var61);
            } else {
                var var63: ((Dynamic, Dynamic) -> Int);
                if (__anon_34833 == null) {
                    var63 = null;
                } else {
                    var63 = __anon_34833;
                }
                ppts.sort(var63);
            }
        } else {
            if (dir == tool.ConsumeDir.Right) {
                var var32: ((Dynamic, Dynamic) -> Int);
                if (__anon_34830 == null) {
                    var32 = null;
                } else {
                    var32 = __anon_34830;
                }
                ppts.sort(var32);
            } else {
                var var58: ((Dynamic, Dynamic) -> Int);
                if (__anon_34831 == null) {
                    var58 = null;
                } else {
                    var58 = __anon_34831;
                }
                ppts.sort(var58);
            }
        }
        return ppts;
    }

    public function update(tmod: Float): Void {
        this.root.set_visible(true);
        this.parts.update(tmod * 0.5, null);
        this.root.drawTo(this.map);
        this.root.set_visible(false);
    }

    public function dispose(): Void {
        this.map.dispose();
        this.parts.dispose();
        var root2: h2d.Object<Dynamic> = this.root;
        if (root2 != null && root2.parent != null) {
            root2.parent.removeChild(root2);
        }
        this.map = null;
        this.parts = null;
        this.root = null;
    }

    public function consume(dir: tool.ConsumeDir, nparts: Int, spreadDuration: Float, totalDuration: Float): Void {
        var rng: Rand = new Rand(0);
        var pts: Array<h2d.col.Point> = Consume.genPoints(this.wid, this.hei, nparts, tool.ConsumeDir.Left, rng);
        var animDurationS: Float = (Assets.fx.groups.get("consumePart") : LibGroup).anim.length / 30.0;
        var animationSpeed: Float = 1.0 / ((totalDuration - spreadDuration) / animDurationS);
        var parts2: ParticlePool = this.parts;
        var busyList_DontKillEarly2: HParticleList = parts2.busyList_DontKillEarly;
        var p: HParticle;
        while (!busyList_DontKillEarly2.isEmpty()) {
            var p2: HParticle = busyList_DontKillEarly2.first().p;
            if (p2.onKill != null) {
                p2.onKill();
            }
            p2.reset(null, null);
            p2.visible = false;
            parts2.free(p2);
        }
        var busyList_Killable2: HParticleList = parts2.busyList_Killable;
        while (!busyList_Killable2.isEmpty()) {
            var p3: HParticle = busyList_Killable2.first().p;
            if (p3.onKill != null) {
                p3.onKill();
            }
            p3.reset(null, null);
            p3.visible = false;
            parts2.free(p3);
        }
        var ptsLength: Int = pts.length;
        for (i in 0...ptsLength) {
            var pt: h2d.col.Point;
            pt = pts[i];
            p = this.parts.alloc(this.batch, new tool.FxTileCache.FxTile(null, Assets.fx.getTile("consumePart", 0, (null : libs.heaps.slib.TileFlipMode))), Std.int(pt.x), Std.int(pt.y), false, null, null);
            p.playAnimAndStop(Assets.fx, "consumePart", animationSpeed);
            var pT: h2d.Tile;
            pT = p.t;
            var width2: Int;
            width2 = pT.width;
            pT.dx = -Std.int(0.5 * pT.width);
            var height2: Int;
            height2 = pT.height;
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            p.set_lifeS(999.0);
            var var108: Float;
            var108 = (i + 1) / pts.length;
            var pFps: Int;
            pFps = p.fps;
            var pFps2: Float;
            pFps2 = p.fps;
            var var112: Float;
            var112 = var108 * spreadDuration * pFps2;
            var var114: Float;
            var114 = (var108 * spreadDuration * pFps2 < 0.0 ? 0.0 : var112);
            p.visible = !p.killed && var114 <= 0.0;
            p.delayF = var114;
        }
    }

    public static function __anon_34830(a: h2d.col.Point, b: h2d.col.Point): Int {
        if (a.x < b.x) {
            return -1;
        }
        return (b.x < a.x ? 1 : 0);
    }

    public static function __anon_34831(a: h2d.col.Point, b: h2d.col.Point): Int {
        if (b.x < a.x) {
            return -1;
        }
        return (a.x < b.x ? 1 : 0);
    }

    public static function __anon_34832(a: h2d.col.Point, b: h2d.col.Point): Int {
        if (a.y < b.y) {
            return -1;
        }
        return (b.y < a.y ? 1 : 0);
    }

    public static function __anon_34833(a: h2d.col.Point, b: h2d.col.Point): Int {
        if (b.y < a.y) {
            return -1;
        }
        return (a.y < b.y ? 1 : 0);
    }
}
