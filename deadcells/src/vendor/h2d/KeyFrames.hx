package h2d;

private enum __ClosureCtx_15792 {
    Ctx(arg0: { var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }, arg1: { var data: Array<Float>; var start_frame: Int; }, arg2: { var data: Array<Float>; var start_frame: Int; }, arg3: Float);
}

class KeyFrames extends h2d.Mask {
    public var layers: Array<{ var animations: Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>; var from: Int; var id: Int; var name: String; var spr: h2d.Object<Dynamic>; var tiles: Array<h2d.Tile>; var to: Int; }>;
    public var filePrefix: String;
    public var curFrame: Float;
    public var frameRate: Float;
    public var frameCount: Int;
    public var speed: Float;
    public var pause: Bool;
    public var loop: Bool;
    public var smooth: Bool;

    public function new(file: { var animation_frame_count: Int; var animation_groups: Array<Dynamic>; var canvas_size: Array<Int>; var features: Array<DynElem>; var formatVersion: String; var frame_rate: Float; var key: Int; var name: String; }, filePrefix: String, parent: h2d.Object<Dynamic>) {
        var tiles: Array<h2d.Tile>;
        var spr: h2d.Object<Dynamic>;
        var reg: EReg;
        var from: Null<Int>;
        var to: Null<Int>;
        var l: Int;
        var var26: Array<h2d.Tile>;
        var var88: Int;
        var bitmap: h2d.Bitmap;
        var var36: { var animations: Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>; var from: Int; var id: Int; var name: String; var spr: h2d.Object<Dynamic>; var tiles: Array<h2d.Tile>; var to: Int; };
        var var138: Int;
        var var141: Int;
        var key_valuesLength: Int;
        this.smooth = true;
        this.loop = false;
        this.pause = false;
        this.speed = 1.0;
        super(0, 0, parent);
        if (file.formatVersion == null) {
            throw "Invalid keyframe file";
        }
        var var45: String = file.formatVersion.split(".")[0];
        if (var45 != "1") {
            throw "Invalid format version " + file.formatVersion;
        }
        this.filePrefix = filePrefix;
        this.width = file.canvas_size[0];
        this.height = file.canvas_size[1];
        this.frameCount = file.animation_frame_count;
        this.frameRate = file.frame_rate;
        this.curFrame = 0.0;
        this.layers = ([] : Array<{ var animations: Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>; var from: Int; var id: Int; var name: String; var spr: h2d.Object<Dynamic>; var tiles: Array<h2d.Tile>; var to: Int; }>);
        for (f in file.features) {
            tiles = null;
            if (f.backed_image == null) {
                spr = new h2d.Object<Dynamic>(this);
            } else {
                reg = new EReg("(.*?)\\[([0-9]+)-([0-9]+)\\](.*)", "");
                if (reg.match(f.backed_image)) {
                    from = Std.parseInt(reg.matched(2));
                    to = Std.parseInt(reg.matched(3));
                    l = reg.matched(2).length;
                    var26 = ([] : Array<h2d.Tile>);
                    var88 = cast(to, Int) + 1;
                    for (i in cast(from, Int)...var88) {
                        var26.push(this.loadTile(reg.matched(1) + StringTools.lpad(Std.string(i), "0", l) + reg.matched(4)));
                    }
                    tiles = var26;
                } else {
                    tiles = [this.loadTile(f.backed_image)];
                }
                for (t in tiles) {
                    t.scaleToSize(f.size[0], f.size[1]);
                }
                bitmap = new h2d.Bitmap(tiles[0], this);
                bitmap.smooth = this.smooth;
                if (f.name.toLowerCase().indexOf("(add)", null) >= 0) {
                    bitmap.blendMode = h2d.BlendMode.Add;
                }
                spr = bitmap;
            }
            var36 = cast {};
            var36.id = f.feature_id;
            var36.name = f.name;
            if (f.from_frame == null) {
                var138 = 0;
            } else {
                var138 = cast(f.from_frame, Int);
            }
            var36.from = var138;
            if (f.to_frame == null) {
                var141 = file.animation_frame_count;
            } else {
                var141 = cast(f.to_frame, Int);
            }
            var36.to = var141;
            var36.tiles = tiles;
            var36.spr = spr;
            var36.animations = ([] : Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>);
            for (f1 in (cast f.feature_animations : Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>)) {
                key_valuesLength = f1.key_values.length;
                switch (key_valuesLength) {
                    case 0:
                    case 1:
                        this.apply(var36, f1);
                    default:
                        this.apply(var36, f1);
                        var36.animations.push(f1);
                }
            }
            this.layers.push(var36);
        }
    }

    public function set_smooth(v: Bool): Bool {
        var lSpr: h2d.Object<Dynamic>;
        var bmp: h2d.Bitmap;
        for (l in this.layers) {
            lSpr = l.spr;
            bmp = Std.downcast(lSpr, h2d.Bitmap);
            if (bmp != null) {
                bmp.smooth = v;
            }
        }
        this.smooth = v;
        return v;
    }

    public function play(speed: Float = 1.0, startFrame: Int = 0): Void {
        this.speed = speed;
        this.pause = false;
        this.set_currentFrame(startFrame);
    }

    public function apply(l: { var animations: Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>; var from: Int; var id: Int; var name: String; var spr: h2d.Object<Dynamic>; var tiles: Array<h2d.Tile>; var to: Int; }, f: { var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }): Void {
        var v: { var data: Array<Float>; var start_frame: Int; };
        var xVal: Float;
        var var84: Int;
        var var88: Int;
        var index: Int = 0;
        var key_valuesLength: Int = f.key_values.length;
        for (i in 0...key_valuesLength) {
            v = f.key_values[i];
            if (this.curFrame >= v.start_frame) {
                index = i;
            }
        }
        var cur: { var data: Array<Float>; var start_frame: Int; } = f.key_values[index];
        var next: { var data: Array<Float>; var start_frame: Int; } = f.key_values[index + 1];
        if (next == null) {
            next = cur;
            xVal = 0.0;
        } else {
            xVal = (this.curFrame - cur.start_frame) / (next.start_frame - cur.start_frame);
        }
        var calcValue: ((Int) -> Float) = (__anon_30520).bind(__ClosureCtx_15792.Ctx(f, cur, next, xVal), _);
        var fProperty: String = f.property;
        switch (fProperty) {
            case "ANCHOR_POINT":
                var lSpr: h2d.Object<Dynamic> = l.spr;
                var bmp: h2d.Bitmap = Std.downcast(lSpr, h2d.Bitmap);
                if (bmp != null) {
                    var84 = Std.int(calcValue(0));
                    bmp.tile.dx = -var84;
                    var88 = Std.int(calcValue(1));
                    bmp.tile.dy = -var88;
                }
            case "OPACITY":
                var var91: Float = calcValue(0);
                l.spr.alpha = var91 / 100.0;
            case "ROTATION":
                var lSpr2: h2d.Object<Dynamic> = l.spr;
                var var100: Float = calcValue(0) * Math.PI / 180.0;
                lSpr2.posChanged = true;
                lSpr2.rotation = var100;
            case "SCALE":
                var lSpr3: h2d.Object<Dynamic> = l.spr;
                var var106: Float = calcValue(0) / 100.0;
                lSpr3.posChanged = true;
                lSpr3.scaleX = var106;
                var lSpr4: h2d.Object<Dynamic> = l.spr;
                var var112: Float = calcValue(1) / 100.0;
                lSpr4.posChanged = true;
                lSpr4.scaleY = var112;
            case "X_POSITION":
                var lSpr5: h2d.Object<Dynamic> = l.spr;
                var var116: Float = calcValue(0);
                lSpr5.posChanged = true;
                lSpr5.x = var116;
            case "Y_POSITION":
                var lSpr6: h2d.Object<Dynamic> = l.spr;
                var var120: Float = calcValue(0);
                lSpr6.posChanged = true;
                lSpr6.y = var120;
        }
    }

    public function set_currentFrame(frame: Float): Float {
        var var2: Float;
        if (this.frameCount == 0) {
            var2 = 0.0;
        } else {
            var2 = frame % this.frameCount;
        }
        this.curFrame = var2;
        if (this.curFrame < 0.0) {
            this.curFrame += this.frameCount;
        }
        return this.curFrame;
    }

    public function loadTile(path: String): h2d.Tile {
        var var7: String;
        var loaderCurrentInstance: hxd.res.Loader = hxd.res.Loader.currentInstance;
        if (this.filePrefix == null) {
            var7 = path;
        } else {
            var7 = this.filePrefix + path;
        }
        return loaderCurrentInstance.load(var7).toTile();
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var bmp: h2d.Bitmap;
        var var62: Int;
        var tilesLength: Int;
        var curTile: Int;
        var newTile: h2d.Tile;
        super.sync(ctx);
        var prev: Float = this.curFrame;
        if (!this.pause) {
            this.curFrame += this.speed * this.frameRate * ctx.elapsedTime;
            var curFrame2: Float = this.curFrame;
            if (this.frameCount < curFrame2) {
                this.curFrame = this.frameCount;
            }
        }
        for (l in this.layers) {
            l.spr.set_visible(this.curFrame >= l.from && l.to >= this.curFrame);
            if (l.spr.visible && l.tiles != null && l.tiles.length > 1) {
                bmp = (cast l.spr : h2d.Bitmap);
                var62 = Std.int((this.curFrame - l.from) * l.tiles.length / ((l.to : Int) - (l.from : Int)));
                tilesLength = l.tiles.length;
                if (var62 < 0) {
                    curTile = 0;
                } else {
                    if (tilesLength < var62) {
                        curTile = tilesLength;
                    } else {
                        curTile = var62;
                    }
                }
                newTile = l.tiles[curTile];
                if (bmp.tile != newTile) {
                    newTile.dx = bmp.tile.dx;
                    newTile.dy = bmp.tile.dy;
                    bmp.tile = newTile;
                }
            }
            for (a in (cast l.animations : Array<{ var key_values: Array<{ var data: Array<Float>; var start_frame: Int; }>; var property: String; var timing_curves: Array<Array<Array<Float>>>; }>)) {
                this.apply(l, a);
            }
        }
        if (this.curFrame < this.frameCount) {
            return;
        }
        if (this.loop) {
            if (this.frameCount == 0) {
                this.curFrame = 0.0;
            } else {
                this.curFrame %= this.frameCount;
            }
            this.onAnimEnd();
        } else {
            var curFrame3: Float = this.curFrame;
            if (curFrame3 >= this.frameCount) {
                this.curFrame = this.frameCount;
                if (this.curFrame != prev) {
                    this.onAnimEnd();
                }
            }
        }
    }

    public dynamic function onAnimEnd(): Void {
    }

    public static function __anon_30520(f: __ClosureCtx_15792, cur: Int): Float {
        var x: Float;
        var xfactor: Float;
        var v0: Float = (switch (f) { case __ClosureCtx_15792.Ctx(_, __param, _, _): __param; }).data[cur];
        if ((switch (f) { case __ClosureCtx_15792.Ctx(_, _, _, __param): __param; }) <= 0.0) {
            return v0;
        }
        var minT: Float = 0.0;
        var maxT: Float = 1.0;
        var maxDelta: Float = 1.0 / ((switch (f) { case __ClosureCtx_15792.Ctx(_, _, __param, _): __param; }).start_frame - (switch (f) { case __ClosureCtx_15792.Ctx(_, __param, _, _): __param; }).start_frame);
        var curves: Array<Array<Float>> = (switch (f) { case __ClosureCtx_15792.Ctx(__param, _, _, _): __param; }).timing_curves[0];
        var c1x: Float = curves[0][0];
        var c2x: Float = curves[1][0];
        var c1y: Float = curves[0][1];
        var c2y: Float = curves[1][1];
        if (c1y > 1.0) {
            c1x /= c1y;
            c1y = 1.0;
        } else {
            if (c1y < 0.0) {
                c1y = 0.0;
            }
        }
        if (c2y > 1.0) {
            c2x /= c2y;
            c2y = 1.0;
        } else {
            if (c2y < 0.0) {
                c2y = 0.0;
            }
        }
        var count: Int = 0;
        while (maxDelta < maxT - minT) {
            var t: Float = (maxT + minT) * 0.5;
            x = (1.0 - t) * (1.0 - t) * (1.0 - t) * 0.0 + c1x * 3.0 * t * (1.0 - t) * (1.0 - t) + c2x * 3.0 * t * t * (1.0 - t) + t * t * t;
            if ((switch (f) { case __ClosureCtx_15792.Ctx(_, _, _, __param): __param; }) < x) {
                maxT = t;
            } else {
                minT = t;
            }
            count++;
        }
        var x0: Float = (1.0 - minT) * (1.0 - minT) * (1.0 - minT) * 0.0 + c1x * 3.0 * minT * (1.0 - minT) * (1.0 - minT) + c2x * 3.0 * minT * minT * (1.0 - minT) + minT * minT * minT;
        var x1: Float = (1.0 - maxT) * (1.0 - maxT) * (1.0 - maxT) * 0.0 + c1x * 3.0 * maxT * (1.0 - maxT) * (1.0 - maxT) + c2x * 3.0 * maxT * maxT * (1.0 - maxT) + maxT * maxT * maxT;
        var dx: Float = x1 - x0;
        if (dx == 0.0) {
            xfactor = 0.5;
        } else {
            xfactor = ((switch (f) { case __ClosureCtx_15792.Ctx(_, _, _, __param): __param; }) - x0) / dx;
        }
        var y0: Float = (1.0 - minT) * (1.0 - minT) * (1.0 - minT) * 0.0 + c1y * 3.0 * minT * (1.0 - minT) * (1.0 - minT) + c2y * 3.0 * minT * minT * (1.0 - minT) + minT * minT * minT;
        var y1: Float = (1.0 - maxT) * (1.0 - maxT) * (1.0 - maxT) * 0.0 + c1y * 3.0 * maxT * (1.0 - maxT) * (1.0 - maxT) + c2y * 3.0 * maxT * maxT * (1.0 - maxT) + maxT * maxT * maxT;
        var y: Float = y0 + (y1 - y0) * xfactor;
        var v1: Float = (switch (f) { case __ClosureCtx_15792.Ctx(_, _, __param, _): __param; }).data[cur];
        return v0 + (v1 - v0) * y;
    }
}
