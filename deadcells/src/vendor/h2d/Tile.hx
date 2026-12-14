package h2d;

class Tile {
    public var innerTex: h3d.mat.Texture;
    public var u: Float;
    public var v: Float;
    public var u2: Float;
    public var v2: Float;
    public var dx: Int;
    public var dy: Int;
    public var x: Int;
    public var y: Int;
    public var width: Int;
    public var height: Int;
    public var isFlipX: Bool;
    public var isFlipY: Bool;

    public function new(tex: h3d.mat.Texture, x: Int, y: Int, w: Int, h: Int, dx: Int = 0, dy: Int = 0) {
        this.innerTex = tex;
        this.x = x;
        this.y = y;
        this.width = w;
        this.height = h;
        this.dx = dx;
        this.dy = dy;
        this.isFlipX = false;
        this.isFlipY = false;
        if (tex != null) {
            this.setTexture(tex);
        }
    }

    public static function fromTexture(t: h3d.mat.Texture): h2d.Tile {
        return new h2d.Tile(t, 0, 0, t.width, t.height);
    }

    public static function fromColor(color: Int, width: Null<Int> = 1, height: Null<Int> = 1, alpha: Null<Float> = 1.0, allocPos: { var __alloc: Int; }): h2d.Tile {
        var t: h2d.Tile = new h2d.Tile(h3d.mat.Texture.fromColor(color, alpha, allocPos), 0, 0, 1, 1);
        t.width = cast(width, Int);
        t.height = cast(height, Int);
        return t;
    }

    public function isDisposed(): Bool {
        if (this.innerTex != null) {
            var innerTex2: h3d.mat.Texture = this.innerTex;
            return innerTex2.t == null && innerTex2.realloc == null;
        }
        return true;
    }

    public function setTexture(tex: h3d.mat.Texture): Void {
        this.innerTex = tex;
        if (tex != null) {
            this.u = this.x / tex.width;
            this.v = this.y / tex.height;
            this.u2 = (this.x + this.width) / tex.width;
            this.v2 = (this.y + this.height) / tex.height;
        }
    }

    public function sub(x: Int, y: Int, w: Int, h: Int, dx: Int = 0, dy: Int = 0): h2d.Tile {
        return new h2d.Tile(this.innerTex, this.x + x, this.y + y, w, h, dx, dy);
    }

    public function center(): h2d.Tile {
        return this.sub(0, 0, this.width, this.height, -(this.width >> 1), -(this.height >> 1));
    }

    public function flipX(): Void {
        var tmp: Float = this.u;
        this.u = this.u2;
        this.u2 = tmp;
        this.dx = -this.dx - this.width;
        var isFlipX2: Bool = this.isFlipX;
        this.isFlipX = !isFlipX2;
    }

    public function flipY(): Void {
        var tmp: Float = this.v;
        this.v = this.v2;
        this.v2 = tmp;
        this.dy = -this.dy - this.height;
        var isFlipY2: Bool = this.isFlipY;
        this.isFlipY = !isFlipY2;
    }

    public function setPosition(x: Int, y: Int): Void {
        this.x = x;
        this.y = y;
        var tex: h3d.mat.Texture = this.innerTex;
        if (tex != null) {
            this.u = x / tex.width;
            this.v = y / tex.height;
            this.u2 = (x + this.width) / tex.width;
            this.v2 = (y + this.height) / tex.height;
        }
    }

    public function setSize(w: Int, h: Int): Void {
        this.width = w;
        this.height = h;
        var tex: h3d.mat.Texture = this.innerTex;
        if (tex != null) {
            this.u2 = (this.x + w) / tex.width;
            this.v2 = (this.y + h) / tex.height;
        }
    }

    public function scaleToSize(w: Int, h: Int): Void {
        this.width = w;
        this.height = h;
    }

    public function dispose(): Void {
        if (this.innerTex != null) {
            this.innerTex.dispose();
        }
        this.innerTex = null;
    }

    public function clone(): h2d.Tile {
        var t: h2d.Tile = new h2d.Tile(null, this.x, this.y, this.width, this.height, this.dx, this.dy);
        t.innerTex = this.innerTex;
        t.u = this.u;
        t.u2 = this.u2;
        t.v = this.v;
        t.v2 = this.v2;
        return t;
    }
}
