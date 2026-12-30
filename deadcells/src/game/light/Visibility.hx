// This file has been completely decompiled.
package light;

import light.LightGraphics;
import light.LightGraphics.LightGraphicsContent;

class Visibility {
    public var walls: Array<Wall>;
    public var dynamicWalls: Array<Wall>;
    public var center: IPoint;
    public var range: Float;
    public var tmpPoint: IPoint;
    public var tmpPoint2: IPoint;
    public var tmpRay: h2d.col.Ray;

    public function new() {
        this.walls = ([] : Array<Wall>);
        this.dynamicWalls = ([] : Array<Wall>);
        this.center = new IPoint();
        this.tmpPoint = new IPoint();
        this.tmpPoint2 = new IPoint();
        this.tmpRay = new h2d.col.Ray(this.tmpPoint, this.tmpPoint);
    }

    public static function isSameDir(dBase: Int, d: Int): Bool {
        if (d != 0) {
            return dBase & 255 == d || dBase >> 8 & 255 == d;
        }
        return false;
    }

    public static function getEdgeDir(e: Edge): Int {
        return Visibility.getDir(e, e.wall) | Visibility.getDir(e, e.nextWall) << 8;
    }

    public static function getDir(p: h2d.col.Point, w: Wall): Int {
        if (w == null) {
            return 0;
        }
        if (w.dx == 0.0) {
            if (p.y == w.y) {
                return (w.dy > 0.0 ? 1 : 2);
            }
            if (p.y == w.y + w.dy) {
                return (w.dy > 0.0 ? 2 : 1);
            }
        } else {
            if (w.dy == 0.0) {
                if (p.x == w.x) {
                    return (w.dx > 0.0 ? 1 : 2);
                }
                if (p.x == w.x + w.dx) {
                    return (w.dx > 0.0 ? 2 : 1);
                }
            }
        }
        return 0;
    }

    public static function getAngleBetween(x1: Float, y1: Float, x2: Float, y2: Float): Float {
        var dot: Float = x1 * x2 + y1 * y2;
        var det: Float = x1 * y2 - y1 * x2;
        var angle: Float = Math.atan2(det, dot);
        if (angle < 0.0) {
            angle += Math.PI * 2.0;
        }
        return angle;
    }

    public static function compareEdge(a: Edge, b: Edge): Int {
        if (a.angle > b.angle) {
            return 1;
        }
        if (a.angle < b.angle) {
            return -1;
        }
        if (a.distSq < b.distSq) {
            return 1;
        }
        if (a.distSq > b.distSq) {
            return -1;
        }
        return 0;
    }

    public function addStaticWall(x1: Float, y1: Float, x2: Float, y2: Float, mask: Int = -1): Void {
        var w: Wall = new Wall(this.tmpPoint, this.tmpPoint);
        w.mask = mask;
        w.setValues(x1, y1, x2, y2);
        this.walls.push(w);
    }

    public function createDynamicWall(mask: Int = -1): Wall {
        var w: Wall = new Wall(this.tmpPoint, this.tmpPoint);
        w.mask = mask;
        this.walls.push(w);
        this.dynamicWalls.push(w);
        return w;
    }

    public function clear(): Void {
        this.walls = ([] : Array<Wall>);
        this.dynamicWalls = ([] : Array<Wall>);
    }

    public function releaseDynamicWall(w: Wall): Void {
        if (this.dynamicWalls.indexOf(w, null) < 0) {
            throw "this wall is not a a dynamic wall";
        }
        this.walls.remove(w);
        w.changed = true;
        w.deleted = true;
    }

    public function postUpdate(): Void {
        for (w in this.dynamicWalls) {
            if (w.deleted) {
                this.dynamicWalls.remove(w);
            } else {
                w.changed = false;
            }
        }
    }

    public function drawPolygon(g: LightGraphics, x: Float, y: Float, range: Float, absolute: Bool = false, group: Int = -1): Void {
        this.range = range;
        var center2: IPoint = this.center;
        center2.x = x;
        center2.y = y;
        this.center.index = -1;
        var closeWalls: Wall = null;
        var edges: Edge = null;
        var rangeSq: Float = range * range;
        for (w in this.walls) {
            if (group & w.mask == 0) {
                continue;
            }
            var center5=this.center;
            var var60=center5.x-w.x;
            var var62=center5.y-w.y;
            var wDx: Float = w.dx;
            var var63: Float = var60 * wDx;
            var wDy: Float = w.dy;
            var var65: Float = var63 + var62 * wDy;
            var var69: Float;
            if (var65 < 0.0) {
                var69 = var60 * var60 + var62 * var62;
            } else {
                if (w.lenSq < var65) {
                    var wDx2: Float = w.dx;
                    var var74: Float = center5.x - (w.x + wDx2);
                    var wDy2: Float = w.dy;
                    var var78: Float = center5.y - (w.y + wDy2);
                    var69 = var74 * var74 + var78 * var78;
                } else {
                    var wInvLenSq: Float = w.invLenSq;
                    var var83: Float = var65 * wInvLenSq;
                    var wDx3: Float = w.dx;
                    var var87: Float = w.x + var83 * wDx3;
                    var x2: Float = center5.x;
                    var var89: Float = var87 - x2;
                    var wDy3: Float = w.dy;
                    var var92: Float = w.y + var83 * wDy3;
                    var y2: Float = center5.y;
                    var var94: Float = var92 - y2;
                    var69 = var89 * var89 + var94 * var94;
                }
            }
            if(var69>=rangeSq) continue; if(!w.updateEdges(this.center,range)){
                continue;
            }
            var wE2: Edge = w.e2;
            wE2.next = edges;
            var wE1: Edge = w.e1;
            wE1.next = w.e2;
            var wE12: Edge = w.e1;
            edges = wE12;
            w.next = closeWalls;
            closeWalls = w;
        }
        edges = this.sortAndRemoveDuplicateEdges(edges);
        edges = this.projectAndRemoveOccludedEdges(edges, closeWalls);
        var e: Edge = edges;
        if (edges == null) {
            if(absolute){var count = 32; g.content.reset();
                var buf = g.content; var col = g.col;
                var positions=buf.tmp; var need=buf.pos+8;
                if (positions.length<need) positions[need-1] = 0.0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = x;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = y;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.x;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.y;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.z;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.w;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var first=x+range;
                var buf = g.content; var col = g.col;
                var positions=buf.tmp; var need=buf.pos+8;
                if (positions.length<need) positions[need-1] = 0.0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = first;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = y;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.x;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.y;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.z;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.w;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var last=(buf.pos>>3)-1; for(i in 0...count) {var a=g.content;a.index[a.ipos++]=0; var b=g.content;b.index[b.ipos++]=last;
                    var px=x+Math.cos(6.283*(i+1)/count)*range; var py=y+Math.sin(6.283*(i+1)/count)*range;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    last=(buf.pos>>3)-1; var c=g.content;c.index[c.ipos++]=last;}
            }else{var count = 32; g.content.reset();
                var buf = g.content; var col = g.col;
                var positions=buf.tmp; var need=buf.pos+8;
                if (positions.length<need) positions[need-1] = 0.0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.x;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.y;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.z;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.w;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var buf = g.content; var col = g.col;
                var positions=buf.tmp; var need=buf.pos+8;
                if (positions.length<need) positions[need-1] = 0.0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = range;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.x;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.y;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.z;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.w;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var last=(buf.pos>>3)-1; for(i in 0...count) {var a=g.content;a.index[a.ipos++]=0; var b=g.content;b.index[b.ipos++]=last;
                    var px=Math.cos(6.283*(i+1)/count)*range; var py=Math.sin(6.283*(i+1)/count)*range;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    last=(buf.pos>>3)-1; var c=g.content;c.index[c.ipos++]=last;}
            }
            return;
        }
        var pe: Edge = e;
        while (pe.next != null) {
            pe = pe.next;
        }
        g.content.reset();
        while (e != null) {
            var pOnCircle: Bool = !pe.hasProj && pe.onCircle || pe.hasProj && !pe.begin && pe.proj.wall == null;
            var onCircle: Bool = !e.hasProj && e.onCircle || e.hasProj && e.begin && e.proj.wall == null;
            if (!pOnCircle || !onCircle || pe.begin || !this.drawPie(g, pe, e, absolute)) {
                if (pe.hasProj && !pe.begin && e.hasProj && e.begin) {
                    {                 var center6: IPoint = this.center;
                        {
                            if (center6.index<0) {
                                var px = absolute ? center6.x : center6.x - (this:Visibility).center.x;
                                var py = absolute ? center6.y : center6.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                center6.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = center6.index;
                        }
                        {
                            if (pe.index<0) {
                                var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                pe.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = pe.index;
                        }
                        {
                            if (e.index<0) {
                                var px = absolute ? e.x : e.x - (this:Visibility).center.x;
                                var py = absolute ? e.y : e.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                e.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = e.index;
                        } }
                    {                 var peProj2: IPoint = pe.proj;
                        var eProj: IPoint = e.proj;
                        {
                            if (pe.index<0) {
                                var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                pe.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = pe.index;
                        }
                        {
                            if (peProj2.index<0) {
                                var px = absolute ? peProj2.x : peProj2.x - (this:Visibility).center.x;
                                var py = absolute ? peProj2.y : peProj2.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                peProj2.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = peProj2.index;
                        }
                        {
                            if (eProj.index<0) {
                                var px = absolute ? eProj.x : eProj.x - (this:Visibility).center.x;
                                var py = absolute ? eProj.y : eProj.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                eProj.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = eProj.index;
                        } }
                    {                 var eProj2: IPoint = e.proj;
                        {
                            if (pe.index<0) {
                                var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                pe.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = pe.index;
                        }
                        {
                            if (eProj2.index<0) {
                                var px = absolute ? eProj2.x : eProj2.x - (this:Visibility).center.x;
                                var py = absolute ? eProj2.y : eProj2.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                eProj2.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = eProj2.index;
                        }
                        {
                            if (e.index<0) {
                                var px = absolute ? e.x : e.x - (this:Visibility).center.x;
                                var py = absolute ? e.y : e.y - (this:Visibility).center.y;
                                var buf = g.content; var col = g.col;
                                var positions=buf.tmp; var need=buf.pos+8;
                                if (positions.length<need) positions[need-1] = 0.0;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.x;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.y;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.z;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                var data=buf.tmp; var idx=buf.pos++;
                                var component:Single = col.w;
                                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                e.index=(buf.pos>>3)-1;
                            }
                            var buf = g.content;
                            buf.index[buf.ipos++] = e.index;
                        } }
                } else {
                    if (pe.hasProj && !pe.begin) {
                        {                     var center23: IPoint = this.center;
                            {
                                if (center23.index<0) {
                                    var px = absolute ? center23.x : center23.x - (this:Visibility).center.x;
                                    var py = absolute ? center23.y : center23.y - (this:Visibility).center.y;
                                    var buf = g.content; var col = g.col;
                                    var positions=buf.tmp; var need=buf.pos+8;
                                    if (positions.length<need) positions[need-1] = 0.0;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.x;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.y;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.z;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.w;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    center23.index=(buf.pos>>3)-1;
                                }
                                var buf = g.content;
                                buf.index[buf.ipos++] = center23.index;
                            }
                            {
                                if (pe.index<0) {
                                    var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                    var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                    var buf = g.content; var col = g.col;
                                    var positions=buf.tmp; var need=buf.pos+8;
                                    if (positions.length<need) positions[need-1] = 0.0;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.x;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.y;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.z;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.w;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    pe.index=(buf.pos>>3)-1;
                                }
                                var buf = g.content;
                                buf.index[buf.ipos++] = pe.index;
                            }
                            {
                                if (e.index<0) {
                                    var px = absolute ? e.x : e.x - (this:Visibility).center.x;
                                    var py = absolute ? e.y : e.y - (this:Visibility).center.y;
                                    var buf = g.content; var col = g.col;
                                    var positions=buf.tmp; var need=buf.pos+8;
                                    if (positions.length<need) positions[need-1] = 0.0;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.x;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.y;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.z;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.w;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    e.index=(buf.pos>>3)-1;
                                }
                                var buf = g.content;
                                buf.index[buf.ipos++] = e.index;
                            } }
                        {                     var peProj3: IPoint = pe.proj;
                            {
                                if (pe.index<0) {
                                    var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                    var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                    var buf = g.content; var col = g.col;
                                    var positions=buf.tmp; var need=buf.pos+8;
                                    if (positions.length<need) positions[need-1] = 0.0;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.x;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.y;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.z;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.w;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    pe.index=(buf.pos>>3)-1;
                                }
                                var buf = g.content;
                                buf.index[buf.ipos++] = pe.index;
                            }
                            {
                                if (peProj3.index<0) {
                                    var px = absolute ? peProj3.x : peProj3.x - (this:Visibility).center.x;
                                    var py = absolute ? peProj3.y : peProj3.y - (this:Visibility).center.y;
                                    var buf = g.content; var col = g.col;
                                    var positions=buf.tmp; var need=buf.pos+8;
                                    if (positions.length<need) positions[need-1] = 0.0;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.x;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.y;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.z;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.w;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    peProj3.index=(buf.pos>>3)-1;
                                }
                                var buf = g.content;
                                buf.index[buf.ipos++] = peProj3.index;
                            }
                            {
                                if (e.index<0) {
                                    var px = absolute ? e.x : e.x - (this:Visibility).center.x;
                                    var py = absolute ? e.y : e.y - (this:Visibility).center.y;
                                    var buf = g.content; var col = g.col;
                                    var positions=buf.tmp; var need=buf.pos+8;
                                    if (positions.length<need) positions[need-1] = 0.0;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.x;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.y;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.z;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    var data=buf.tmp; var idx=buf.pos++;
                                    var component:Single = col.w;
                                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                    e.index=(buf.pos>>3)-1;
                                }
                                var buf = g.content;
                                buf.index[buf.ipos++] = e.index;
                            } }
                    } else {
                        if (e.hasProj && e.begin) {
                            {                         var center36: IPoint = this.center;
                                {
                                    if (center36.index<0) {
                                        var px = absolute ? center36.x : center36.x - (this:Visibility).center.x;
                                        var py = absolute ? center36.y : center36.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        center36.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = center36.index;
                                }
                                {
                                    if (pe.index<0) {
                                        var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                        var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        pe.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = pe.index;
                                }
                                {
                                    if (e.index<0) {
                                        var px = absolute ? e.x : e.x - (this:Visibility).center.x;
                                        var py = absolute ? e.y : e.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        e.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = e.index;
                                } }
                            {                         var eProj3: IPoint = e.proj;
                                {
                                    if (pe.index<0) {
                                        var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                        var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        pe.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = pe.index;
                                }
                                {
                                    if (eProj3.index<0) {
                                        var px = absolute ? eProj3.x : eProj3.x - (this:Visibility).center.x;
                                        var py = absolute ? eProj3.y : eProj3.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        eProj3.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = eProj3.index;
                                }
                                {
                                    if (e.index<0) {
                                        var px = absolute ? e.x : e.x - (this:Visibility).center.x;
                                        var py = absolute ? e.y : e.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        e.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = e.index;
                                } }
                        } else {
                            {                         var center49: IPoint = this.center;
                                {
                                    if (center49.index<0) {
                                        var px = absolute ? center49.x : center49.x - (this:Visibility).center.x;
                                        var py = absolute ? center49.y : center49.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        center49.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = center49.index;
                                }
                                {
                                    if (pe.index<0) {
                                        var px = absolute ? pe.x : pe.x - (this:Visibility).center.x;
                                        var py = absolute ? pe.y : pe.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        pe.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = pe.index;
                                }
                                {
                                    if (e.index<0) {
                                        var px = absolute ? e.x : e.x - (this:Visibility).center.x;
                                        var py = absolute ? e.y : e.y - (this:Visibility).center.y;
                                        var buf = g.content; var col = g.col;
                                        var positions=buf.tmp; var need=buf.pos+8;
                                        if (positions.length<need) positions[need-1] = 0.0;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.x;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.y;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.z;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        var data=buf.tmp; var idx=buf.pos++;
                                        var component:Single = col.w;
                                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                                        e.index=(buf.pos>>3)-1;
                                    }
                                    var buf = g.content;
                                    buf.index[buf.ipos++] = e.index;
                                } }
                        }
                    }
                }
            }
            pe = e;
            e = e.next;
        }
    }

    public function drawPie(g: LightGraphics, from: Edge, to: Edge, absolute: Bool): Bool {
        var startAngle: Float = from.angle;
        var endAngle: Float = to.angle;
        if (endAngle < startAngle) {
            startAngle -= Math.PI * 2.0;
        }
        var angleLen: Float = endAngle - startAngle;
        var var12: Int = Math.ceil(this.range * angleLen / 24.0);
        var npoints: Int = (var12 > 2 ? var12 : 2);
        if (npoints <= 2) {
            return false;
        }
        var angle: Float = angleLen / (npoints - 1);
        var tmpPoint3: IPoint = this.tmpPoint;
        tmpPoint3.x = from.x;
        tmpPoint3.y = from.y;
        this.tmpPoint.index = from.index;
        for (i in 1...(npoints-1)) {
            var a: Float = i * angle + startAngle;
            var tmpPoint23: IPoint = this.tmpPoint2;
            var center2: IPoint = this.center;
            var centerX: Float = center2.x;
            var var22: Float = Math.cos(a);
            var range2: Float = this.range;
            var var54: Float = centerX + var22 * range2;
            var center4: IPoint = this.center;
            var centerY: Float = center4.y;
            var var57: Float = Math.sin(a);
            var range3: Float = this.range;
            var var59: Float = centerY + var57 * range3;
            tmpPoint23.x = var54;
            tmpPoint23.y = var59;
            var tmpPoint24: IPoint = this.tmpPoint2;
            tmpPoint24.index = -1;
            var center5: IPoint = this.center;
            var tmpPoint4: IPoint = this.tmpPoint;
            var tmpPoint22: IPoint = this.tmpPoint2;
            {
                if (center5.index<0) {
                    var px = absolute ? center5.x : center5.x - (this:Visibility).center.x;
                    var py = absolute ? center5.y : center5.y - (this:Visibility).center.y;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    center5.index=(buf.pos>>3)-1;
                }
                var buf = g.content;
                buf.index[buf.ipos++] = center5.index;
            }
            {
                if (tmpPoint4.index<0) {
                    var px = absolute ? tmpPoint4.x : tmpPoint4.x - (this:Visibility).center.x;
                    var py = absolute ? tmpPoint4.y : tmpPoint4.y - (this:Visibility).center.y;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    tmpPoint4.index=(buf.pos>>3)-1;
                }
                var buf = g.content;
                buf.index[buf.ipos++] = tmpPoint4.index;
            }
            {
                if (tmpPoint22.index<0) {
                    var px = absolute ? tmpPoint22.x : tmpPoint22.x - (this:Visibility).center.x;
                    var py = absolute ? tmpPoint22.y : tmpPoint22.y - (this:Visibility).center.y;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    tmpPoint22.index=(buf.pos>>3)-1;
                }
                var buf = g.content;
                buf.index[buf.ipos++] = tmpPoint22.index;
            }
            if (i == 1 && from.hasProj) {
                var fromProj: Proj = from.proj;
                var tmpPoint25: IPoint = this.tmpPoint2;
                {
                    if (from.index<0) {
                        var px = absolute ? from.x : from.x - (this:Visibility).center.x;
                        var py = absolute ? from.y : from.y - (this:Visibility).center.y;
                        var buf = g.content; var col = g.col;
                        var positions=buf.tmp; var need=buf.pos+8;
                        if (positions.length<need) positions[need-1] = 0.0;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.x;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.y;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.z;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.w;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        from.index=(buf.pos>>3)-1;
                    }
                    var buf = g.content;
                    buf.index[buf.ipos++] = from.index;
                }
                {
                    if (fromProj.index<0) {
                        var px = absolute ? fromProj.x : fromProj.x - (this:Visibility).center.x;
                        var py = absolute ? fromProj.y : fromProj.y - (this:Visibility).center.y;
                        var buf = g.content; var col = g.col;
                        var positions=buf.tmp; var need=buf.pos+8;
                        if (positions.length<need) positions[need-1] = 0.0;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.x;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.y;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.z;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.w;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        fromProj.index=(buf.pos>>3)-1;
                    }
                    var buf = g.content;
                    buf.index[buf.ipos++] = fromProj.index;
                }
                {
                    if (tmpPoint25.index<0) {
                        var px = absolute ? tmpPoint25.x : tmpPoint25.x - (this:Visibility).center.x;
                        var py = absolute ? tmpPoint25.y : tmpPoint25.y - (this:Visibility).center.y;
                        var buf = g.content; var col = g.col;
                        var positions=buf.tmp; var need=buf.pos+8;
                        if (positions.length<need) positions[need-1] = 0.0;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                        var data=buf.tmp; var idx=buf.pos++;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.x;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.y;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.z;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        var data=buf.tmp; var idx=buf.pos++;
                        var component:Single = col.w;
                        @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                        tmpPoint25.index=(buf.pos>>3)-1;
                    }
                    var buf = g.content;
                    buf.index[buf.ipos++] = tmpPoint25.index;
                }
            }
            var tmpPoint5: IPoint = this.tmpPoint;
            var tmpPoint26: IPoint = this.tmpPoint2;
            tmpPoint5.x = tmpPoint26.x;
            var tmpPoint27: IPoint = this.tmpPoint2;
            tmpPoint5.y = tmpPoint27.y;
            var tmpPoint6: IPoint = this.tmpPoint;
            var tmpPoint28: IPoint = this.tmpPoint2;
            tmpPoint6.index = tmpPoint28.index;
        }
        var center17: IPoint = this.center;
        var tmpPoint7: IPoint = this.tmpPoint;
        {
            if (center17.index<0) {
                var px = absolute ? center17.x : center17.x - (this:Visibility).center.x;
                var py = absolute ? center17.y : center17.y - (this:Visibility).center.y;
                var buf = g.content; var col = g.col;
                var positions=buf.tmp; var need=buf.pos+8;
                if (positions.length<need) positions[need-1] = 0.0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.x;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.y;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.z;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.w;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                center17.index=(buf.pos>>3)-1;
            }
            var buf = g.content;
            buf.index[buf.ipos++] = center17.index;
        }
        {
            if (tmpPoint7.index<0) {
                var px = absolute ? tmpPoint7.x : tmpPoint7.x - (this:Visibility).center.x;
                var py = absolute ? tmpPoint7.y : tmpPoint7.y - (this:Visibility).center.y;
                var buf = g.content; var col = g.col;
                var positions=buf.tmp; var need=buf.pos+8;
                if (positions.length<need) positions[need-1] = 0.0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.x;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.y;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.z;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.w;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                tmpPoint7.index=(buf.pos>>3)-1;
            }
            var buf = g.content;
            buf.index[buf.ipos++] = tmpPoint7.index;
        }
        {
            if (to.index<0) {
                var px = absolute ? to.x : to.x - (this:Visibility).center.x;
                var py = absolute ? to.y : to.y - (this:Visibility).center.y;
                var buf = g.content; var col = g.col;
                var positions=buf.tmp; var need=buf.pos+8;
                if (positions.length<need) positions[need-1] = 0.0;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.x;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.y;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.z;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                var data=buf.tmp; var idx=buf.pos++;
                var component:Single = col.w;
                @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                to.index=(buf.pos>>3)-1;
            }
            var buf = g.content;
            buf.index[buf.ipos++] = to.index;
        }
        if (to.hasProj) {
            var tmpPoint8: IPoint = this.tmpPoint;
            var toProj: Proj = to.proj;
            {
                if (to.index<0) {
                    var px = absolute ? to.x : to.x - (this:Visibility).center.x;
                    var py = absolute ? to.y : to.y - (this:Visibility).center.y;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    to.index=(buf.pos>>3)-1;
                }
                var buf = g.content;
                buf.index[buf.ipos++] = to.index;
            }
            {
                if (tmpPoint8.index<0) {
                    var px = absolute ? tmpPoint8.x : tmpPoint8.x - (this:Visibility).center.x;
                    var py = absolute ? tmpPoint8.y : tmpPoint8.y - (this:Visibility).center.y;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    tmpPoint8.index=(buf.pos>>3)-1;
                }
                var buf = g.content;
                buf.index[buf.ipos++] = tmpPoint8.index;
            }
            {
                if (toProj.index<0) {
                    var px = absolute ? toProj.x : toProj.x - (this:Visibility).center.x;
                    var py = absolute ? toProj.y : toProj.y - (this:Visibility).center.y;
                    var buf = g.content; var col = g.col;
                    var positions=buf.tmp; var need=buf.pos+8;
                    if (positions.length<need) positions[need-1] = 0.0;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = px;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = py;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = 1;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.x;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.y;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.z;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    var data=buf.tmp; var idx=buf.pos++;
                    var component:Single = col.w;
                    @:privateAccess (cast data : hl.types.ArrayBytes<Single>).bytes[idx] = component;
                    toProj.index=(buf.pos>>3)-1;
                }
                var buf = g.content;
                buf.index[buf.ipos++] = toProj.index;
            }
        }
        return true;
    }

    public function sortAndRemoveDuplicateEdges(edges: Edge): Edge {
        var head: Edge = edges;
        var cmp: (Edge, Edge) -> Int = Visibility.compareEdge;
        if (edges == null) {
            edges = null;
        } else {
            var width: Int = 1;
            var left: Int;
            var right: Int;
            while (true) {
                var cur: Edge = head;
                head = null;
                var tail: Edge = null;
                var count: Int = 0;
                while (cur != null) {
                    count++;
                    var rightNode: Edge = cur;
                    left = 0;
                    var i: Int = 0;
                    while (i < width) {
                        i++;
                        left++;
                        rightNode = rightNode.next;
                        if (rightNode == null) {
                            break;
                        }
                    }
                    right = width;
                    while (left > 0 || right > 0 && rightNode != null) {
                        var pick: Edge;
                        if (left == 0) {
                            pick = rightNode;
                            rightNode = rightNode.next;
                            right--;
                        } else {
                            if (right != 0 && rightNode != null && cmp(cur, rightNode) > 0) {
                                pick = rightNode;
                                rightNode = rightNode.next;
                                right--;
                            } else {
                                pick = cur;
                                cur = cur.next;
                                left--;
                            }
                        }
                        if (tail != null) {
                            tail.next = pick;
                        } else {
                            head = pick;
                        }
                        tail = pick;
                    }
                    cur = rightNode;
                }
                tail.next = null;
                if (count <= 1) {
                    break;
                }
                width *= 2;
            }
            edges = head;
        }
        var e: Edge = edges;
        while (e != null) {
            var amin: Float = Math.POSITIVE_INFINITY;
            var amax: Float = 0.0;
            var eX: Float = e.x;
            var ldx: Float = e.x - this.center.x;
            var eY: Float = e.y;
            var ldy: Float = e.y - this.center.y;
            var next: Edge = e.next;
            e.next = null;
            e.nextWall = null;
            e.hasProj = true;
            e.index = -1;
            var eProj: Proj = e.proj;
            e.proj.index = -1;
            var overlaps: Bool = false;
            var other: Edge;
            var angle: Float;
            while (next != null) {
                if (next.x != e.x || next.y != e.y) {
                    break;
                }
                if (next.wall.e1 == next) {
                    other = next.wall.e2;
                } else {
                    other = next.wall.e1;
                }
                angle = Visibility.getAngleBetween(ldx, ldy, e.x - other.x, e.y - other.y);
                if (angle < amin) {
                    amin = angle;
                    e.nextWall = next.wall;
                }
                if (amax < angle) {
                    amax = angle;
                    e.nextWall = next.wall;
                }
                var var70: Bool = e.begin || next.begin;
                e.begin = var70;
                var nextNext: Edge = next.next;
                next = next.next;
                overlaps = true;
            }
            if (e.onCircle) {
                e.hasProj = false;
            } else {
                if (overlaps) {
                    if (e.wall.e1 == e) {
                        other = e.wall.e2;
                    } else {
                        other = e.wall.e1;
                    }
                    angle = Visibility.getAngleBetween(ldx, ldy, e.x - other.x, e.y - other.y);
                    var min2: Float;
                    min2 = Math.min(amin, angle);
                    amin = min2;
                    var max2: Float;
                    max2 = Math.max(amax, angle);
                    amax = max2;
                    if (amin < Math.PI && Math.PI < amax) {
                        e.hasProj = false;
                    }
                }
            }
            e.next = next;
            e = next;
        }
        return edges;
    }

    public function projectAndRemoveOccludedEdges(edges: Edge, walls: Wall): Edge {
        var rangeSq: Float = this.range * this.range;
        var e: Edge = edges;
        var last: Edge = null;
        edges = null;
        while (e != null) {
            var tmpRay2: h2d.col.Ray = this.tmpRay;
            var center2: IPoint = this.center;
            tmpRay2.x = center2.x;
            tmpRay2.y = center2.y;
            tmpRay2.dx = e.x - tmpRay2.x;
            tmpRay2.dy = e.y - tmpRay2.y;
            var skip: Bool;
            skip = false;
            var projFound: Bool = false;
            var closestInterDsq: Float = Math.POSITIVE_INFINITY;
            var eDir: Int = Visibility.getEdgeDir(e);
            var w: Wall = walls;
            while (w != null) {
                if (((w == null ? false : e.wall == w || e.nextWall == w))) {
                    w = w.next;
                } else {
                    var tmpRay3: h2d.col.Ray = this.tmpRay;
                    var tmpPoint2: IPoint = this.tmpPoint;
                    var var11: h2d.col.Point = tmpPoint2;
                    var inter: h2d.col.Point;
                    if ((tmpRay3.dx * (w.y - tmpRay3.y) - tmpRay3.dy * (w.x - tmpRay3.x)) * (tmpRay3.dx * (w.y + w.dy - tmpRay3.y) - tmpRay3.dy * (w.x + w.dx - tmpRay3.x)) > 0.0) {
                        inter = null;
                    } else {
                        var var87: Float;
                        var87 = (tmpRay3.dx * (w.y - tmpRay3.y) - tmpRay3.dy * (w.x - tmpRay3.x)) / (tmpRay3.dy * w.dx - tmpRay3.dx * w.dy);
                        if (!(!(var87 < 0.0) && !(1.0 < var87))) {
                            inter = null;
                        } else {
                            if (tmpPoint2 == null) {
                                var11 = new h2d.col.Point();
                            }
                            var11.x = w.x + var87 * w.dx;
                            var11.y = w.y + var87 * w.dy;
                            inter = var11;
                        }
                    }
                    if (!(inter != null && !((inter.x - this.tmpRay.x) * this.tmpRay.dx < 0.0) && !((inter.y - this.tmpRay.y) * this.tmpRay.dy < 0.0))) {
                        w = w.next;
                    } else {
                        var center3: IPoint;
                        center3 = this.center;
                        var var119: Float;
                        var119 = inter.x - center3.x;
                        var var122: Float;
                        var122 = inter.y - center3.y;
                        var interDsq: Float;
                        interDsq = var119 * var119 + var122 * var122;
                        if (interDsq < e.distSq) {
                            skip = true;
                            break;
                        }
                        if (e.hasProj) {
                            if (eDir != 0 && Visibility.isSameDir(eDir, Visibility.getDir(inter, w))) {
                                w = w.next;
                                continue;
                            }
                            var onCircle: Bool;
                            onCircle = false;
                            if (rangeSq < interDsq) {
                                inter.x = inter.x - this.center.x;
                                inter.y = inter.y - this.center.y;
                                inter.normalize();
                                var range2: Float;
                                range2 = this.range;
                                inter.x *= range2;
                                inter.y *= range2;
                                inter.x = inter.x + this.center.x;
                                inter.y = inter.y + this.center.y;
                                interDsq = rangeSq;
                                onCircle = true;
                            }
                            if (interDsq < closestInterDsq) {
                                closestInterDsq = interDsq;
                                var eProj: Proj;
                                eProj = e.proj;
                                eProj.x = inter.x;
                                eProj.y = inter.y;
                                e.proj.wall = (onCircle ? null : w);
                                projFound = true;
                            }
                        }
                        w = w.next;
                    }
                }
            }
            if (skip) {
                e = e.next;
            } else {
                if (e.hasProj && !projFound) {
                    e.proj.wall = null;
                    var eProj2: Proj;
                    eProj2 = e.proj;
                    eProj2.x = e.x - this.center.x;
                    eProj2.y = e.y - this.center.y;
                    e.proj.normalize();
                    var eProj3: Proj;
                    eProj3 = e.proj;
                    var range3: Float;
                    range3 = this.range;
                    eProj3.x *= range3;
                    eProj3.y *= range3;
                    var eProj4: Proj;
                    eProj4 = e.proj;
                    eProj4.x = e.proj.x + this.center.x;
                    eProj4.y = e.proj.y + this.center.y;
                }
                var next: Edge = e.next;
                e.next = null;
                if (last == null) {
                    edges = e;
                } else {
                    last.next = e;
                }
                last = e;
                e = next;
            }
        }
        return edges;
    }
}

@:native("light._Visibility.IPoint")
class IPoint extends h2d.col.Point {
    public var index: Int;

    public function new(x: Float = 0.0, y: Float = 0.0) {
        super(x, y);
    }
}

@:native("light._Visibility.Proj")
class Proj extends IPoint {
    public var wall: Wall;

    public function new(x: Float = 0.0, y: Float = 0.0) {
        super(x, y);
    }
}

@:native("light._Visibility.Edge")
class Edge extends IPoint {
    public var next: Edge;
    public var wall: Wall;
    public var nextWall: Wall;
    public var angle: Float;
    public var onCircle: Bool;
    public var distSq: Float;
    public var proj: Proj;
    public var hasProj: Bool;
    public var begin: Bool;

    public function new(w: Wall) {
        this.angle = 0.0;
        super();
        this.wall = w;
        this.proj = new Proj();
    }
}

class Wall extends h2d.col.Segment {
    public static var ID: Int = 0;

    public var mask: Int;
    public var id: Int;
    public var e1: Edge;
    public var e2: Edge;
    public var changed: Bool;
    public var deleted: Bool;
    public var next: Wall;

    public function new(p1: h2d.col.Point, p2: h2d.col.Point) {
        super(p1, p2);
        this.e1 = new Edge(this);
        this.e2 = new Edge(this);
        this.id = Wall.ID++;
        this.mask = -1;
        this.changed = true;
    }

    public static function clampInCircle(center: h2d.col.Point, radius: Float, p1: Edge, p2: Edge): Void {
        var dx: Float = p2.x - p1.x;
        var dy: Float = p2.y - p1.y;
        var A: Float = dx * dx + dy * dy;
        var B: Float = 2.0 * (dx * (p1.x - center.x) + dy * (p1.y - center.y));
        var C: Float = (p1.x - center.x) * (p1.x - center.x) + (p1.y - center.y) * (p1.y - center.y) - radius * radius;
        var det: Float = B * B - 4.0 * A * C;
        if (A < 1e-07 || det <= 0.0) {
            return;
        }
        var sqrtDet: Float = Math.sqrt(det);
        var rsqr: Float = radius * radius;
        var x: Float = p1.x;
        var y: Float = p1.y;
        p1.onCircle = p2.onCircle = false;
        var var53: Float = p1.x - center.x;
        var var55: Float = p1.y - center.y;
        var t: Float;
        if (rsqr < var53 * var53 + var55 * var55) {
            t = (-B - sqrtDet) / (2.0 * A);
            p1.x = x + t * dx;
            p1.y = y + t * dy;
            p1.onCircle = true;
        }
        var var68: Float = p2.x - center.x;
        var var71: Float = p2.y - center.y;
        if (rsqr < var68 * var68 + var71 * var71) {
            t = (-B + sqrtDet) / (2.0 * A);
            p2.x = x + t * dx;
            p2.y = y + t * dy;
            p2.onCircle = true;
        }
    }

    public function setValues(x1: Float, y1: Float, x2: Float, y2: Float): Void {
        this.x = x1;
        this.y = y1;
        this.dx = x2 - x1;
        this.dy = y2 - y1;
        this.lenSq = this.dx * this.dx + this.dy * this.dy;
        this.invLenSq = 1.0 / this.lenSq;
        this.changed = true;
    }

    public function updateEdges(center: h2d.col.Point, range: Float): Bool {
        var e12: Edge = this.e1;
        e12.x = this.x;
        e12.y = this.y;
        var e22: Edge = this.e2;
        e22.x = this.x + this.dx;
        e22.y = this.y + this.dy;
        Wall.clampInCircle(center, range, this.e1, this.e2);
        this.e1.angle = Math.atan2(this.e1.y - center.y, this.e1.x - center.x);
        this.e2.angle = Math.atan2(this.e2.y - center.y, this.e2.x - center.x);
        var e13: Edge = this.e1;
        var var48: Float = e13.x - center.x;
        var var51: Float = e13.y - center.y;
        this.e1.distSq = var48 * var48 + var51 * var51;
        var e23: Edge = this.e2;
        var var58: Float = e23.x - center.x;
        var var60: Float = e23.y - center.y;
        this.e2.distSq = var58 * var58 + var60 * var60;
        var dAngle: Float = this.e2.angle - this.e1.angle;
        if (-Math.PI >= dAngle) {
            dAngle += 2.0 * Math.PI;
        }
        if (Math.PI < dAngle) {
            dAngle -= 2.0 * Math.PI;
        }
        this.e1.begin = dAngle > 0.0;
        var e24: Edge = this.e2;
        var e1Begin: Bool = this.e1.begin;
        e24.begin = !e1Begin;
        return this.e1.angle != this.e2.angle;
    }
}
