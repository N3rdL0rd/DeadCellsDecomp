// This file has been completely decompiled.
package tool;

class DebugScrollingGraph extends h2d.Drawable {
    public static var enabled: Bool = false;
    public static var fpsGraph: tool.DebugScrollingGraph;
    public static var fxGraph: tool.DebugScrollingGraph;

    public var histogramX: Int;
    public var highThreshold: Float;
    public var mainLoopEvent: haxe.MainLoop.MainEvent;
    public var tile: h2d.Tile;
    public var fbuf: Array<Single>;
    public var buffer: h3d.Buffer;
    public var nQuads: Int;

    public function new(parent: h2d.Object<Dynamic>, nHistoryEntries: Int) {
        this.highThreshold = 1000.0;
        super(parent);
        this.histogramX = nHistoryEntries - 1;
        this.posChanged = true;
        this.scaleX = 2.0;
        this.nQuads = nHistoryEntries;
        this.tile = h2d.Tile.fromColor(16777215, null, null, null, null);
        var var40: Int = 32 * this.nQuads;
        var arrayBytes_Single: Array<Single> = new Array<Single>();
        if (var40 > 0 && arrayBytes_Single.length < var40) {
            var var16: Single = 0.0;
            arrayBytes_Single[var40 - 1] = var16;
        }
        this.fbuf = arrayBytes_Single;
        for (i in 0...this.nQuads) {
            this.setQuad(i, i, 0.0, 1.0, 0.0, 0.0, 1.0, 1.0);
        }
        this.buffer = h3d.Buffer.ofFloats(this.fbuf, 8, [h3d.BufferFlag.Dynamic, h3d.BufferFlag.Quads, h3d.BufferFlag.RawFormat], null);
        this.buffer.uploadVector(this.fbuf, 0, 4 * this.nQuads, 0);
        Boot.ME.s2d.addChild(this);
        this.mainLoopEvent = haxe.MainLoop.add(this.afterPresent, 16777215);
    }

    public static function toggle(): Void {
        if (!tool.DebugScrollingGraph.enabled) {
            tool.DebugScrollingGraph.fpsGraph = new tool.DebugScrollingGraph.FrameProfilerRealTime(null, 450);
            tool.DebugScrollingGraph.fxGraph = new tool.DebugScrollingGraph.ParticleProfilerRealTime(null, 450);
            var debugScrollingGraphFxGraph: tool.DebugScrollingGraph = tool.DebugScrollingGraph.fxGraph;
            debugScrollingGraphFxGraph.posChanged = true;
            debugScrollingGraphFxGraph.y = 360.0;
        } else {
            tool.DebugScrollingGraph.fpsGraph.shutdown();
            tool.DebugScrollingGraph.fxGraph.shutdown();
            tool.DebugScrollingGraph.fpsGraph = null;
            tool.DebugScrollingGraph.fxGraph = null;
        }
        var debugScrollingGraphEnabled: Bool = tool.DebugScrollingGraph.enabled;
        tool.DebugScrollingGraph.enabled = !debugScrollingGraphEnabled;
    }

    public function shutdown(): Void {
        if (this.parent != null) {
            this.parent.removeChild(this);
        }
        this.mainLoopEvent.stop();
        this.mainLoopEvent = null;
    }

    public function getValueNow(): Float {
        return 0.0;
    }

    public function afterPresent(): Void {
        this.histogramX++;
        this.posChanged = true;
        this.x = (-this.histogramX + this.nQuads - 1) * this.scaleX;
        var qi: Int = (this.histogramX : Int) % (this.nQuads : Int);
        var v: Float = this.getValueNow();
        var r: Float = 1.0;
        var g: Float = 1.0;
        var b: Float = 1.0;
        if (v >= this.highThreshold) {
            r = 1.0;
            g = 0.7;
            b = 0.2;
        }
        this.setQuad(qi, this.histogramX, 0.0, 1.0, v, r, g, b);
        this.buffer.uploadVector(this.fbuf, 0, 4 * this.nQuads, 0);
    }

    public function setVertex(vertexNumber: Int, x: Float, y: Float, r: Float, g: Float, b: Float, a: Float): Void {
        var i: Int = vertexNumber * 8;
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = x;
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = y;
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = (0 : Single);
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = (0 : Single);
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = r;
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = g;
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = b;
        @:privateAccess (cast this.fbuf : hl.types.ArrayBytes<Single>).bytes[i++] = a;
    }

    public function setQuad(quadNumber: Int, x: Float, y: Float, w: Float, h: Float, r: Float, g: Float, b: Float): Void {
        var j: Int = quadNumber * 4;
        var var15: Int = j;
        j++;
        this.setVertex(var15, x, y, r, g, b, 0.3);
        var var16: Int = j;
        j++;
        this.setVertex(var16, x + w, y, r, g, b, 0.3);
        var var18: Int = j;
        j++;
        this.setVertex(var18, x, y + h, r, g, b, 0.8);
        var var20: Int = j;
        j++;
        this.setVertex(var20, x + w, y + h, r, g, b, 0.8);
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (this.buffer != null && !this.buffer.isDisposed() && this.nQuads > 0) {
            if (!ctx.beginDrawObject(this, this.tile.innerTex)) {
                return;
            }
            var ctxEngine: h3d.Engine = ctx.engine;
            ctxEngine.renderBuffer(this.buffer, ctxEngine.mem.quadIndexes, 2, 0, this.nQuads * 2);
            return;
        }
    }
}

class FrameProfilerRealTime extends tool.DebugScrollingGraph {
    public var last: Float;

    public function new(parent: h2d.Object<Dynamic>, nHistoryEntries: Int) {
        this.last = 1.0;
        super(parent, nHistoryEntries);
        this.highThreshold = 0.017241379310344827;
        this.posChanged = true;
        this.scaleY = 5000.0;
    }

    public override function getValueNow(): Float {
        var now: Float = Sys.time();
        var frameDuration: Float = now - this.last;
        this.last = now;
        return frameDuration;
    }
}

class ParticleProfilerRealTime extends tool.DebugScrollingGraph {
    public function new(parent: h2d.Object<Dynamic>, nHistoryEntries: Int) {
        super(parent, nHistoryEntries);
        this.highThreshold = 1700.0;
        this.posChanged = true;
        this.scaleY = 0.17578125;
    }

    public override function getValueNow(): Float {
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            return pr.Game.ME.curLevel.fx.pool.nalloc;
        }
        return 0.0;
    }
}
