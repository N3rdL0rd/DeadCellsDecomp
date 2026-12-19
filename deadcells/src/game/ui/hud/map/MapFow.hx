// This file has been completely decompiled.
package ui.hud.map;

import format.png.Chunk;
import format.png.Color;
import format.png.Reader;
import format.png.Tools;
import shader.Macros.FowAdd;

class MapFow extends h2d.Drawable {
    public static var TARGET_NAME: String = "mapTmp";

    public var width: Int;
    public var height: Int;
    public var tile: h2d.Tile;
    public var wrapper: h2d.Object<Dynamic>;
    public var circle: h2d.Graphics;
    public var shader: FowAdd;
    public var png: haxe.io.Bytes;

    public function new(width: Int, height: Int, scale: Float, png: haxe.io.Bytes) {
        super(null);
        this.width = width;
        this.height = height;
        this.png = png;
        this.wrapper = new h2d.Object<Dynamic>(this);
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        wrapper2.posChanged = true;
        wrapper2.scaleX *= scale;
        wrapper2.posChanged = true;
        wrapper2.scaleY *= scale;
        this.shader = new FowAdd();
        this.circle = this.createGraphics();
    }

    public function createGraphics(useShader: Bool = true): h2d.Graphics {
        var g: h2d.Graphics = new h2d.Graphics(this.wrapper);
        g.blendMode = h2d.BlendMode.None;
        if (useShader) {
            (cast g.addShader(this.shader) : FowAdd);
        }
        return g;
    }

    public function clean(): Void {
        if (this.tile != null) {
            this.tile.dispose();
            this.tile = null;
        }
    }

    public function getTile(): h2d.Tile {
        if (this.tile == null) {
            var tex: h3d.mat.Texture = new h3d.mat.Texture(this.width, this.height, [h3d.mat.TextureFlags.Target], null, null);
            tex.realloc = null;
            if (this.png == null) {
                tex.clear(0, cast 1, null);
            } else {
                var pngData: haxe.ds.List<Chunk>;
                pngData = (new Reader(new haxe.io.BytesInput(this.png, null, null))).read();
                var h: { var colbits: Int; var color: Color; var height: Int; var interlaced: Bool; var width: Int; };
                h = Tools.getHeader(pngData);
                var px: hxd.Pixels;
                px = hxd.Pixels.alloc(h.width, h.height, hxd.PixelFormat.BGRA);
                Tools.extract32(pngData, px.bytes, null);
                tex.uploadPixels(px);
                px.dispose();
                this.png = null;
            }
            this.tile = h2d.Tile.fromTexture(tex);
        }
        return this.tile;
    }

    public function syncPosRec(s: h2d.Object<Dynamic>): Void {
        s.calcAbsPos();
        s.posChanged = true;
        for (c in s.children) {
            this.syncPosRec(c);
        }
    }

    public override function draw(ctx: h2d.RenderContext): Void {
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        var tile: h2d.Tile = this.getTile();
        var c: h2d.Object<Dynamic> = null;
        for (c_it in this.children) {
            c = c_it;
            this.syncPosRec(c);
        }
        var tgt: h3d.mat.Texture = ctx.textures.allocTarget(MapFow.TARGET_NAME, this.width, this.height, false, null, null);
        h3d.pass.Copy.run(tile.innerTex, tgt, h2d.BlendMode.None, null);
        this.shader.texture__ = tgt;
        ctx.pushTarget(tile.innerTex);
        for (c in this.children) {
            c.drawRec(ctx);
        }
        ctx.popTarget();
    }
}
