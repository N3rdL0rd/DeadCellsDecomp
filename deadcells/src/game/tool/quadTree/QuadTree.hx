// This file has been completely decompiled.
package tool.quadTree;

class QuadTree {
    public var boundary: tool.quadTree.QtRectangle;
    public var capacity: Int;
    public var nbEntities: Int;
    public var colorQuad: Int;
    public var minimumSquareSize: Int;
    public var points: Array<tool.quadTree.QtPoint>;
    public var entities: Array<Entity>;
    public var northEast: tool.quadTree.QuadTree;
    public var northWest: tool.quadTree.QuadTree;
    public var southEast: tool.quadTree.QuadTree;
    public var southWest: tool.quadTree.QuadTree;
    public var divided: Bool;
    public var debugGraphic: h2d.Graphics;

    public function new(boundary: tool.quadTree.QtRectangle, capacity: Int, minimumSquareSize: Int, _debugGraphic: h2d.Graphics) {
        this.colorQuad = 0;
        this.nbEntities = 0;
        this.initBoundaries(boundary, capacity, minimumSquareSize, _debugGraphic);
    }

    public function initBoundaries(boundary: tool.quadTree.QtRectangle, capacity: Int, minimumSquareSize: Int, _debugGraphic: h2d.Graphics): Void {
        var var23: Int;
        var var55: Int;
        var var56: Int;
        var var57: Int;
        var var77: Float;
        var var78: Float;
        var var79: Float;
        this.boundary = boundary;
        var debug: Bool = false;
        var var39: Float = Math.random() * 100.0;
        var var10: Null<Float> = cast 1;
        var var11: Null<Float> = cast 1;
        if (var11 == null) {
            var11 = 1.0;
        }
        if (var10 == null) {
            var10 = 1.0;
        }
        var var46: Null<Float> = var10;
        var var13: Null<Float> = var11;
        if (var11 == null) {
            var13 = 1.0;
        }
        if (var10 == null) {
            var46 = 1.0;
        }
        var var17: { var h: Float; var l: Float; var s: Float; } = cast { h: var39 / 100.0, s: var46, l: var13 };
        var var21: Float = var17.s;
        if (var21 == 0.0) {
            var23 = Math.round(var17.l * 255.0);
            var55 = var23;
            var56 = var23;
            var57 = var23;
        } else {
            var21 = var17.h * 6.0;
            var23 = Math.floor(var21);
            var var61: Float = var17.l * (1.0 - var17.s);
            var var66: Float = var17.l * (1.0 - var17.s * (var21 - var23));
            var var74: Float = var17.l * (1.0 - var17.s * (1.0 - (var21 - var23)));
            if (var23 != 0 && var23 != 6) {
                switch (var23) {
                    case 1:
                        var77 = var66;
                        var78 = var17.l;
                        var79 = var61;
                    case 2:
                        var77 = var61;
                        var78 = var17.l;
                        var79 = var74;
                    case 3:
                        var77 = var61;
                        var78 = var66;
                        var79 = var17.l;
                    case 4:
                        var77 = var74;
                        var78 = var61;
                        var79 = var17.l;
                    default:
                        var77 = var17.l;
                        var78 = var61;
                        var79 = var66;
                }
            } else {
                var77 = var17.l;
                var78 = var74;
                var79 = var61;
            }
            var57 = Math.round(var77 * 255.0);
            var56 = Math.round(var78 * 255.0);
            var55 = Math.round(var79 * 255.0);
        }
        this.colorQuad = var57 << 16 | var56 << 8 | var55;
        if (debug) {
            this.debugGraphic = _debugGraphic;
            this.debugGraphic.lineStyle(cast 2, this.colorQuad);
            this.debugGraphic.drawRect(boundary.x * 24, boundary.y * 24, boundary.w * 24, boundary.h * 24);
            this.debugGraphic.lineStyle();
        }
        this.capacity = capacity;
        this.minimumSquareSize = minimumSquareSize;
        this.entities = new Array();
        this.points = new Array();
        this.divided = false;
    }

    public function subdivide(): Void {
        var x: Int = this.boundary.x;
        var y: Int = this.boundary.y;
        var w: Int = this.boundary.w;
        var h: Int = this.boundary.h;
        var var33: Float = w / 2.0;
        var ne: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(Math.ceil(x + var33), y, Math.floor(w / 2.0), Math.ceil(h / 2.0));
        this.northEast = new tool.quadTree.QuadTree(ne, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var nw: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(x, y, Math.ceil(w / 2.0), Math.ceil(h / 2.0));
        this.northWest = new tool.quadTree.QuadTree(nw, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var var59: Int = Math.ceil(x + w / 2.0);
        var var63: Float = h / 2.0;
        var se: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(var59, Math.ceil(y + var63), Math.floor(w / 2.0), Math.floor(h / 2.0));
        this.southEast = new tool.quadTree.QuadTree(se, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var var81: Float = h / 2.0;
        var sw: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(x, Math.ceil(y + var81), Math.ceil(w / 2.0), Math.floor(h / 2.0));
        this.southWest = new tool.quadTree.QuadTree(sw, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var pointsLength: Int = this.points.length;
        for (i in 0...pointsLength) {
            this.northEast.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
            this.northWest.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
            this.southEast.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
            this.southWest.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
        }
        var points2: Array<tool.quadTree.QtPoint> = cast this.points;
        points2.splice(0, points2.length);
        var entities2: Array<Entity> = cast this.entities;
        entities2.splice(0, entities2.length);
        this.divided = true;
    }

    public function countEntities(): Int {
        return this.nbEntities;
    }

    public function remove(cx: Int, cy: Int, entity: Entity): Bool {
        var point: tool.quadTree.QtPoint = new tool.quadTree.QtPoint(cx, cy);
        if (this.boundary != null && !this.boundary.contains(point)) {
            return false;
        }
        if (this.entities != null && this.entities.indexOf(entity, null) != -1) {
            this.doRemove(entity);
        } else {
            if (this.countEntities() == this.capacity && this.divided) {
                this.doRemove(entity);
                this.updateArea();
            } else {
                if (this.northEast == null) {
                    return false;
                }
                return this.northEast.remove(point.cx, point.cy, entity) || this.northWest.remove(point.cx, point.cy, entity) || this.southEast.remove(point.cx, point.cy, entity) || this.southWest.remove(point.cx, point.cy, entity);
            }
        }
        return false;
    }

    public function doRemove(entity: Entity): Void {
        this.points.splice(this.entities.indexOf(entity, null), 1);
        this.nbEntities--;
        this.entities.remove(entity);
    }

    public function updateArea(): Void {
        this.points.concat(cast this.northEast.points);
        this.points.concat(cast this.northWest.points);
        this.points.concat(cast this.southEast.points);
        this.points.concat(cast this.southWest.points);
        this.entities.concat(cast this.northEast.entities);
        this.entities.concat(cast this.northWest.entities);
        this.entities.concat(cast this.southEast.entities);
        this.entities.concat(cast this.southWest.entities);
        this.northEast = null;
        this.northWest = null;
        this.southEast = null;
        this.southWest = null;
        this.divided = false;
    }

    public function insert(cx: Int, cy: Int, entity: Entity): Bool {
        var point: tool.quadTree.QtPoint = new tool.quadTree.QtPoint(cx, cy);
        if (!this.boundary.contains(point)) {
            return false;
        }
        this.nbEntities++;
        if (this.entities.length >= this.capacity && !(this.minimumSquareSize >= this.boundary.w / 2.0) && !(this.minimumSquareSize >= this.boundary.h / 2.0) || this.divided != false) {
            if (!this.divided && this.minimumSquareSize < this.boundary.w / 2.0 && this.minimumSquareSize < this.boundary.h / 2.0) {
                this.subdivide();
            }
        } else {
            this.points.push(point);
            this.entities.push(entity);
            return true;
        }
        if (this.divided) {
            if (this.northEast.insert(point.cx, point.cy, entity)) {
                return true;
            }
            if (this.northWest.insert(point.cx, point.cy, entity)) {
                return true;
            }
            if (this.southEast.insert(point.cx, point.cy, entity)) {
                return true;
            }
            if (this.southWest.insert(point.cx, point.cy, entity)) {
                return true;
            }
        }
        return false;
    }

    public function tryInsert(cx: Int, cy: Int, entity: Entity): Bool {
        if (this.boundary != null) {
            return this.insert(cx, cy, entity);
        }
        return false;
    }

    public function query(range: tool.quadTree.QtRectangle, found: Array<Entity>): Array<Entity> {
        if (this.boundary == null) {
            return ([] : Array<Entity>);
        }
        if (found == null) {
            found = ([] : Array<Entity>);
        }
        if (!this.boundary.intersects(range)) {
            return found;
        }
        var pointsLength: Int = this.points.length;
        for (i in 0...pointsLength) {
            if (range.contains(this.points[i])) {
                found.push(this.entities[i]);
            }
        }
        if (this.divided) {
            this.northWest.query(range, found);
            this.northEast.query(range, found);
            this.southWest.query(range, found);
            this.southEast.query(range, found);
        }
        return found;
    }
}
