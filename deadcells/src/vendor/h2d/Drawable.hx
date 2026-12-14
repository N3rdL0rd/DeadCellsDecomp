package h2d;

class Drawable extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var color: h3d.Vector;
    public var smooth: Null<Bool>;
    public var tileWrap: Bool;
    public var shaders: hxsl.ShaderList;

    public function new(parent: h2d.Object<Dynamic>) {
        super(parent);
        this.color = new h3d.Vector(cast 1, cast 1, cast 1, cast 1);
    }

    public function set_colorAdd(c: h3d.Vector): h3d.Vector {
        var colorAdd: h3d.shader.ColorAdd;
        var addShader2: hxsl.Shader;
        var s1: h3d.shader.ColorAdd;
        var s: h3d.shader.ColorAdd = (cast this.getShader(h3d.shader.ColorAdd) : h3d.shader.ColorAdd);
        if (s == null) {
            if (c != null) {
                colorAdd = new h3d.shader.ColorAdd();
                addShader2 = this.addShader(colorAdd);
                s1 = (cast addShader2 : h3d.shader.ColorAdd);
                s1.color__ = c;
            }
        } else {
            if (c == null) {
                this.removeShader(s);
            } else {
                s.color__ = c;
            }
        }
        return c;
    }

    public function adjustColor(col: { @:optional var contrast: Null<Float>; @:optional var gain: { var alpha: Float; var color: Int; }; @:optional var hue: Null<Float>; @:optional var lightness: Null<Float>; @:optional var saturation: Null<Float>; }): Void {
        if (col == null) {
            this.set_colorMatrix(null);
        } else {
            var m: h3d.Matrix = this.get_colorMatrix();
            if (m == null) {
                m = new h3d.Matrix();
                this.set_colorMatrix(m);
            }
            m.identity();
            m.adjustColor(col);
        }
    }

    public function get_colorMatrix(): h3d.Matrix {
        var s: h3d.shader.ColorMatrix = (cast this.getShader(h3d.shader.ColorMatrix) : h3d.shader.ColorMatrix);
        if (s == null) {
            return null;
        }
        return s.matrix__;
    }

    public function set_colorMatrix(m: h3d.Matrix): h3d.Matrix {
        var colorMatrix: h3d.shader.ColorMatrix;
        var addShader2: hxsl.Shader;
        var s1: h3d.shader.ColorMatrix;
        var s: h3d.shader.ColorMatrix = (cast this.getShader(h3d.shader.ColorMatrix) : h3d.shader.ColorMatrix);
        if (s == null) {
            if (m != null) {
                colorMatrix = new h3d.shader.ColorMatrix(null);
                addShader2 = this.addShader(colorMatrix);
                s1 = (cast addShader2 : h3d.shader.ColorMatrix);
                s1.matrix__ = m;
            }
        } else {
            if (m == null) {
                this.removeShader(s);
            } else {
                s.matrix__ = m;
            }
        }
        return m;
    }

    public function getShader<T:hxsl.Shader>(stype: Class<T>): T {
        var s: hxsl.Shader;
        var next2: hxsl.ShaderList;
        var check: Bool;
        if (this.shaders != null) {
            var var8: hxsl.ShaderList = this.shaders;
            while (var8 != null) {
                s = var8.s;
                next2 = var8.next;
                var8 = var8.next;
                check = Std.is(s, stype);
                if (!check) {
                    s = null;
                }
                if (s != null) {
                    return (cast s : T);
                }
            }
        }
        return null;
    }

    public function addShader<T:hxsl.Shader>(s: T): T {
        if (s == null) {
            throw "Can't add null shader";
        }
        this.shaders = hxsl.ShaderList.addSort(s, this.shaders);
        return s;
    }

    public function removeShader(s: hxsl.Shader): Bool {
        var prev: { var next: hxsl.ShaderList; } = null;
        var cur: hxsl.ShaderList = this.shaders;
        while (cur != null) {
            if (cur.s == s) {
                if (prev == null) {
                    this.shaders = cur.next;
                } else {
                    prev.next = cur.next;
                }
                return true;
            }
            prev = cur;
            cur = cur.next;
        }
        return false;
    }

    public override function emitTile(ctx: h2d.RenderContext, tile: h2d.Tile): Void {
        if (tile == null) {
            tile = new h2d.Tile(null, 0, 0, 5, 5);
        }
        if (!ctx.drawTile(this, tile)) {
            return;
        }
    }
}
