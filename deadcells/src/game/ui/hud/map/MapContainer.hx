// This file has been completely decompiled.
package ui.hud.map;

import shader.Macros.FowApply;
import ui.hud.map.MapFow;

class MapContainer extends CachedBitmap {
    public var fow: MapFow;
    public var shader: FowApply;

    public function new(fow: MapFow) {
        super(null);
        this.fow = fow;
        var tex: h3d.mat.Texture = fow.getTile().innerTex;
        this.shader = (cast super.addShader(new FowApply(tex)) : FowApply);
    }
}

class CachedBitmap extends h2d.Drawable {
    public static var CLEAR_COLOR_0: Null<Int> = 0;

    public var width: Int;
    public var height: Int;
    public var freezed: Bool;
    public var renderDone: Bool;
    public var tile: h2d.Tile;

    public function new(parent: h2d.Object<Dynamic>, width: Int = -1, height: Int = -1) {
        super(parent);
        this.set_width(width);
        this.set_height(height);
    }

    public function clean(): Void {
        if (this.tile != null) {
            this.tile.dispose();
            this.tile = null;
        }
    }

    public override function onRemove(): Void {
        this.clean();
        super.onRemove();
    }

    public function set_width(w: Int): Int {
        this.clean();
        this.width = w;
        return w;
    }

    public function set_height(h: Int): Int {
        this.clean();
        this.height = h;
        return h;
    }

    public function getTile(ctx: h2d.RenderContext): h2d.Tile {
        if (this.tile == null) {
            var scene: h2d.Scene;
            if (ctx == null) {
                scene = super.getScene();
            } else {
                scene = ctx.scene;
            }
            if (scene == null) {
                return null;
            }
            var tw: Int;
            if (this.width < 0) {
                tw = scene.width;
            } else {
                tw = this.width;
            }
            var th: Int;
            if (this.height < 0) {
                th = scene.height;
            } else {
                th = this.height;
            }
            if (tw != 0 && th != 0) {
                var tex: h3d.mat.Texture;
                tex = new h3d.mat.Texture(tw, th, [h3d.mat.TextureFlags.Target], null, null);
                this.renderDone = false;
                this.tile = h2d.Tile.fromTexture(tex);
            }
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
        if (this.tile != null) {
            super.emitTile(ctx, this.tile);
        }
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        var scene: h2d.Scene = ctx.scene;
        if (this.tile != null && (this.width < 0 && scene.width != this.tile.width || this.height < 0 && scene.height != this.tile.height)) {
            this.clean();
        }
        var tile: h2d.Tile = this.getTile(ctx);
        if ((!this.freezed || !this.renderDone) && tile != null) {
            var oldA: Float = this.matA;
            var oldB: Float = this.matB;
            var oldC: Float = this.matC;
            var oldD: Float = this.matD;
            var oldX: Float = this.absX;
            var oldY: Float = this.absY;
            this.matA = 1.0;
            this.matB = 0.0;
            this.matC = 0.0;
            this.matD = 1.0;
            this.absX = 0.0;
            this.absY = 0.0;
            var c: h2d.Object<Dynamic> = null;
            for (c_it in this.children) {
                c = c_it;
                this.syncPosRec(c);
            }
            ctx.pushTarget(tile.innerTex);
            ctx.engine.clear(CachedBitmap.CLEAR_COLOR_0, null, null);
            var old: Float = ctx.globalAlpha;
            ctx.globalAlpha = 1.0;
            for (c in this.children) {
                c.drawRec(ctx);
            }
            ctx.globalAlpha = old;
            ctx.popTarget();
            this.matA = oldA;
            this.matB = oldB;
            this.matC = oldC;
            this.matD = oldD;
            this.absX = oldX;
            this.absY = oldY;
            this.renderDone = true;
        }
        this.draw(ctx);
    }
}
