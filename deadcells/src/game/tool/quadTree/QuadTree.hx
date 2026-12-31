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
        this.boundary = boundary;
        var debug: Bool = false;
        var value: Float = Math.random() * 100.0;
        var value2: Null<Float> = cast 1;
        var value3: Null<Float> = cast 1;
        if (value3 == null) {
            value3 = 1.0;
        }
        if (value2 == null) {
            value2 = 1.0;
        }
        var value4: Null<Float> = value2;
        var value5: Null<Float> = value3;
        if (value3 == null) {
            value5 = 1.0;
        }
        if (value2 == null) {
            value4 = 1.0;
        }
        var info: { var h: Float; var l: Float; var s: Float; } = cast { h: value / 100.0, s: value4, l: value5 };
        var n: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        if (info.s == 0.0) {
            n = Math.round(info.l * 255.0);
            n2 = n;
            n3 = n;
            n4 = n;
        } else {
            var value6: Float = info.h * 6.0;
            n = Math.floor(value6);
            var value7: Float = info.l * (1.0 - info.s);
            var value8: Float = info.l * (1.0 - info.s * (value6 - n));
            var value9: Float = info.l * (1.0 - info.s * (1.0 - (value6 - n)));
            var value10: Float;
            var value11: Float;
            var value12: Float;
            if (n == 0 || n == 6) {
                value10 = info.l;
                value11 = value9;
                value12 = value7;
            } else if (n == 1) {
                value10 = value8;
                value11 = info.l;
                value12 = value7;
            } else if (n == 2) {
                value10 = value7;
                value11 = info.l;
                value12 = value9;
            } else if (n == 3) {
                value10 = value7;
                value11 = value8;
                value12 = info.l;
            } else if (n == 4) {
                value10 = value9;
                value11 = value7;
                value12 = info.l;
            } else {
                value10 = info.l;
                value11 = value7;
                value12 = value8;
            }
            n4 = Math.round(value10 * 255.0);
            n3 = Math.round(value11 * 255.0);
            n2 = Math.round(value12 * 255.0);
        }
        this.colorQuad = n4 << 16 | n3 << 8 | n2;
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
        var value: Float = w / 2.0;
        var ne: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(Math.ceil(x + value), y, Math.floor(w / 2.0), Math.ceil(h / 2.0));
        this.northEast = new tool.quadTree.QuadTree(ne, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var nw: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(x, y, Math.ceil(w / 2.0), Math.ceil(h / 2.0));
        this.northWest = new tool.quadTree.QuadTree(nw, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var x2: Int = Math.ceil(x + w / 2.0);
        var value2: Float = h / 2.0;
        var se: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(x2, Math.ceil(y + value2), Math.floor(w / 2.0), Math.floor(h / 2.0));
        this.southEast = new tool.quadTree.QuadTree(se, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var value3: Float = h / 2.0;
        var sw: tool.quadTree.QtRectangle = new tool.quadTree.QtRectangle(x, Math.ceil(y + value3), Math.ceil(w / 2.0), Math.floor(h / 2.0));
        this.southWest = new tool.quadTree.QuadTree(sw, this.capacity, this.minimumSquareSize, this.debugGraphic);
        var pointsLength: Int = this.points.length;
        for (i in 0...pointsLength) {
            this.northEast.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
            this.northWest.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
            this.southEast.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
            this.southWest.insert(this.points[i].cx, this.points[i].cy, this.entities[i]);
        }
        var points: Array<tool.quadTree.QtPoint> = cast this.points;
        points.splice(0, points.length);
        var entities: Array<Entity> = cast this.entities;
        entities.splice(0, entities.length);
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
        if ((this.entities.length < this.capacity || this.minimumSquareSize >= this.boundary.w / 2.0 || this.minimumSquareSize >= this.boundary.h / 2.0) && this.divided == false) {
            this.points.push(point);
            this.entities.push(entity);
            return true;
        } else {
            if (!this.divided && this.minimumSquareSize < this.boundary.w / 2.0 && this.minimumSquareSize < this.boundary.h / 2.0) {
                this.subdivide();
            }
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
