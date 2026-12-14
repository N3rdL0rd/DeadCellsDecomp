package h2d.col;

class Voronoi {
    public var epsilon: Float;
    public var beachline: RBTree_h2d_col__Voronoi_Beachsection;
    public var vertices: Array<h2d.col.Point>;
    public var edges: Array<h2d.col.Voronoi.Edge>;
    public var cells: Array<h2d.col.Voronoi.Cell>;
    public var beachsectionJunkyard: Array<Beachsection>;
    public var circleEventJunkyard: Array<CircleEvent>;
    public var circleEvents: RBTree_h2d_col__Voronoi_CircleEvent;
    public var firstCircleEvent: CircleEvent;
    public var pointCell: haxe.ds.ObjectMap<Dynamic,h2d.col.Voronoi.Cell>;

    public function new(epsilon: Float = 1e-09) {
        this.epsilon = epsilon;
        this.vertices = null;
        this.edges = null;
        this.cells = null;
        this.beachsectionJunkyard = ([] : Array<Beachsection>);
        this.circleEventJunkyard = ([] : Array<CircleEvent>);
    }

    public static function sortByXY(a: h2d.col.Point, b: h2d.col.Point): Int {
        var r: Float = b.y - a.y;
        if (r < 0.0) {
            return -1;
        }
        if (r > 0.0) {
            return 1;
        }
        if (a.x < b.x) {
            return 1;
        }
        return (b.x < a.x ? -1 : 0);
    }

    public function reset(): Void {
        var beachsectionRbNext: RBNode;
        if (this.beachline == null) {
            this.beachline = new RBTree_h2d_col__Voronoi_Beachsection();
        }
        if (this.beachline.root != null) {
            var beachsection: Beachsection = this.beachline.getFirst(this.beachline.root);
            while (beachsection != null) {
                this.beachsectionJunkyard.push(beachsection);
                beachsectionRbNext = beachsection.rbNext;
                beachsection = (cast beachsection.rbNext : Beachsection);
            }
        }
        this.beachline.root = null;
        if (this.circleEvents == null) {
            this.circleEvents = new RBTree_h2d_col__Voronoi_CircleEvent();
        }
        this.pointCell = new haxe.ds.ObjectMap<Dynamic,h2d.col.Voronoi.Cell>();
        this.circleEvents.root = this.firstCircleEvent = null;
        this.vertices = ([] : Array<h2d.col.Point>);
        this.edges = ([] : Array<h2d.col.Voronoi.Edge>);
        this.cells = ([] : Array<h2d.col.Voronoi.Cell>);
    }

    public function createVertex(x: Float, y: Float): h2d.col.Point {
        var v: h2d.col.Point = new h2d.col.Point(x, y);
        this.vertices.push(v);
        return v;
    }

    public function createEdge(lPoint: h2d.col.Point, rPoint: h2d.col.Point, va: h2d.col.Point, vb: h2d.col.Point): h2d.col.Voronoi.Edge {
        var edge: h2d.col.Voronoi.Edge = new h2d.col.Voronoi.Edge(lPoint, rPoint);
        this.edges.push(edge);
        if (va != null) {
            this.setEdgeStartpoint(edge, lPoint, rPoint, va);
        }
        if (vb != null) {
            this.setEdgeEndpoint(edge, lPoint, rPoint, vb);
        }
        (this.pointCell.get(lPoint) : h2d.col.Voronoi.Cell).halfedges.push(new h2d.col.Voronoi.Halfedge(edge, lPoint, rPoint));
        (this.pointCell.get(rPoint) : h2d.col.Voronoi.Cell).halfedges.push(new h2d.col.Voronoi.Halfedge(edge, rPoint, lPoint));
        return edge;
    }

    public function createBorderEdge(lPoint: h2d.col.Point, va: h2d.col.Point, vb: h2d.col.Point): h2d.col.Voronoi.Edge {
        var edge: h2d.col.Voronoi.Edge = new h2d.col.Voronoi.Edge(lPoint, null);
        edge.va = va;
        edge.vb = vb;
        this.edges.push(edge);
        return edge;
    }

    public function setEdgeStartpoint(edge: h2d.col.Voronoi.Edge, lPoint: h2d.col.Point, rPoint: h2d.col.Point, vertex: h2d.col.Point): Void {
        if (edge.va == null && edge.vb == null) {
            edge.va = vertex;
            edge.lPoint = lPoint;
            edge.rPoint = rPoint;
        } else {
            if (edge.lPoint == rPoint) {
                edge.vb = vertex;
            } else {
                edge.va = vertex;
            }
        }
    }

    public function setEdgeEndpoint(edge: h2d.col.Voronoi.Edge, lPoint: h2d.col.Point, rPoint: h2d.col.Point, vertex: h2d.col.Point): Void {
        this.setEdgeStartpoint(edge, rPoint, lPoint, vertex);
    }

    public function createBeachsection(point: h2d.col.Point): Beachsection {
        var beachsection: Beachsection = this.beachsectionJunkyard.pop();
        if (beachsection == null) {
            beachsection = new Beachsection();
        }
        beachsection.point = point;
        return beachsection;
    }

    public function leftBreakPoint(arc: Beachsection, directrix: Float): Float {
        var point: h2d.col.Point = arc.point;
        var rfocx: Float = point.x;
        var rfocy: Float = point.y;
        var pby2: Float = rfocy - directrix;
        if (pby2 == 0.0) {
            return rfocx;
        }
        var lArc: Beachsection = (cast arc.rbPrevious : Beachsection);
        if (lArc == null) {
            return Math.NEGATIVE_INFINITY;
        }
        point = lArc.point;
        var lfocx: Float = point.x;
        var lfocy: Float = point.y;
        var plby2: Float = lfocy - directrix;
        if (plby2 == 0.0) {
            return lfocx;
        }
        var hl_: Float = lfocx - rfocx;
        var aby2: Float = 1.0 / pby2 - 1.0 / plby2;
        var b: Float = hl_ / plby2;
        if (aby2 != 0.0) {
            return (-b + Math.sqrt(b * b - 2.0 * aby2 * (hl_ * hl_ / (-2.0 * plby2) - lfocy + plby2 / 2.0 + rfocy - pby2 / 2.0))) / aby2 + rfocx;
        }
        return (rfocx + lfocx) / 2.0;
    }

    public function rightBreakPoint(arc: Beachsection, directrix: Float): Float {
        var rArc: Beachsection = (cast arc.rbNext : Beachsection);
        if (rArc != null) {
            return this.leftBreakPoint(rArc, directrix);
        }
        var point: h2d.col.Point = arc.point;
        if (point.y == directrix) {
            return point.x;
        }
        return Math.POSITIVE_INFINITY;
    }

    public function detachBeachsection(beachsection: Beachsection): Void {
        this.detachCircleEvent(beachsection);
        this.beachline.rbRemoveNode(beachsection);
        this.beachsectionJunkyard.push(beachsection);
    }

    public function removeBeachsection(beachsection: Beachsection): Void {
        var var20: Bool;
        var var22: Bool;
        var var54: Bool;
        var var61: Bool;
        var circle: CircleEvent = beachsection.circleEvent;
        var x: Float = circle.x;
        var y: Float = circle.ycenter;
        var vertex: h2d.col.Point = this.createVertex(x, y);
        var previous: Beachsection = (cast beachsection.rbPrevious : Beachsection);
        var next: Beachsection = (cast beachsection.rbNext : Beachsection);
        var disappearingTransitions: Array<Beachsection> = [beachsection];
        this.detachBeachsection(beachsection);
        var lArc: Beachsection = previous;
        while (true) {
            if (lArc.circleEvent != null) {
                var var9: Float = x - lArc.circleEvent.x;
                var20 = (var9 < 0.0 ? -var9 : var9) < this.epsilon;
            } else {
                var20 = false;
            }
            if (var20) {
                var var41: Float = y - lArc.circleEvent.ycenter;
                var22 = (var41 < 0.0 ? -var41 : var41) < this.epsilon;
            } else {
                var22 = false;
            }
            if (!var22) {
                break;
            }
            var lArcRbPrevious: RBNode = lArc.rbPrevious;
            previous = (cast lArc.rbPrevious : Beachsection);
            disappearingTransitions.unshift(lArc);
            this.detachBeachsection(lArc);
            lArc = previous;
        }
        disappearingTransitions.unshift(lArc);
        this.detachCircleEvent(lArc);
        var rArc: Beachsection = next;
        while (true) {
            if (rArc.circleEvent != null) {
                var var50: Float = x - rArc.circleEvent.x;
                var54 = (var50 < 0.0 ? -var50 : var50) < this.epsilon;
            } else {
                var54 = false;
            }
            if (var54) {
                var var57: Float = y - rArc.circleEvent.ycenter;
                var61 = (var57 < 0.0 ? -var57 : var57) < this.epsilon;
            } else {
                var61 = false;
            }
            if (!var61) {
                break;
            }
            var rArcRbNext: RBNode = rArc.rbNext;
            next = (cast rArc.rbNext : Beachsection);
            disappearingTransitions.push(rArc);
            this.detachBeachsection(rArc);
            rArc = next;
        }
        disappearingTransitions.push(rArc);
        this.detachCircleEvent(rArc);
        var nArcs: Int = disappearingTransitions.length;
        for (iArc in 1...nArcs) {
            rArc = disappearingTransitions[iArc];
            lArc = disappearingTransitions[iArc - 1];
            this.setEdgeStartpoint(rArc.edge, lArc.point, rArc.point, vertex);
        }
        lArc = disappearingTransitions[0];
        rArc = disappearingTransitions[nArcs - 1];
        rArc.edge = this.createEdge(lArc.point, rArc.point, null, vertex);
        this.attachCircleEvent(lArc);
        this.attachCircleEvent(rArc);
    }

    public function addBeachsection(point: h2d.col.Point): Void {
        var dxl: Float;
        var nodeRbRight: RBNode;
        var nodeRbRight2: RBNode;
        var x: Float = point.x;
        var directrix: Float = point.y;
        var lArc: Beachsection = null;
        var rArc: Beachsection = null;
        var node: Beachsection = this.beachline.root;
        while (node != null) {
            dxl = this.leftBreakPoint(node, directrix) - x;
            if (this.epsilon < dxl) {
                var nodeRbLeft: RBNode = node.rbLeft;
                node = (cast node.rbLeft : Beachsection);
            } else {
                var var33: Float = x - this.rightBreakPoint(node, directrix);
                var dxr: Float = var33;
                if (this.epsilon < var33) {
                    nodeRbRight = node.rbRight;
                    if ((cast node.rbRight : Beachsection) == null) {
                        lArc = node;
                        break;
                    }
                    nodeRbRight2 = node.rbRight;
                    node = (cast node.rbRight : Beachsection);
                } else {
                    if (-this.epsilon < dxl) {
                        lArc = (cast node.rbPrevious : Beachsection);
                        rArc = node;
                    } else {
                        if (-this.epsilon < dxr) {
                            lArc = node;
                            rArc = (cast node.rbNext : Beachsection);
                        } else {
                            rArc = node;
                            lArc = node;
                        }
                    }
                    break;
                }
            }
        }
        var newArc: Beachsection = this.createBeachsection(point);
        this.beachline.rbInsertSuccessor(lArc, newArc);
        if (lArc == null && rArc == null) {
            return;
        }
        if (lArc == rArc) {
            this.detachCircleEvent(lArc);
            rArc = this.createBeachsection(lArc.point);
            this.beachline.rbInsertSuccessor(newArc, rArc);
            newArc.edge = rArc.edge = this.createEdge(lArc.point, newArc.point, null, null);
            this.attachCircleEvent(lArc);
            this.attachCircleEvent(rArc);
            return;
        }
        if (lArc != null && rArc == null) {
            newArc.edge = this.createEdge(lArc.point, newArc.point, null, null);
            return;
        }
        if (lArc != rArc) {
            this.detachCircleEvent(lArc);
            this.detachCircleEvent(rArc);
            var lPoint: h2d.col.Point = lArc.point;
            var ax: Float = lPoint.x;
            var ay: Float = lPoint.y;
            var bx: Float = point.x - ax;
            var by: Float = point.y - ay;
            var rPoint: h2d.col.Point = rArc.point;
            var cx: Float = rPoint.x - ax;
            var cy: Float = rPoint.y - ay;
            var d: Float = 2.0 * (bx * cy - by * cx);
            var hb: Float = bx * bx + by * by;
            var hc: Float = cx * cx + cy * cy;
            var vertex: h2d.col.Point = this.createVertex((cy * hb - by * hc) / d + ax, (bx * hc - cx * hb) / d + ay);
            this.setEdgeStartpoint(rArc.edge, lPoint, rPoint, vertex);
            newArc.edge = this.createEdge(lPoint, point, null, vertex);
            rArc.edge = this.createEdge(point, rPoint, null, vertex);
            this.attachCircleEvent(lArc);
            this.attachCircleEvent(rArc);
            return;
        }
    }

    public function attachCircleEvent(arc: Beachsection): Void {
        var nodeRbRight: CircleEvent;
        var nodeRbRight2: RBNode;
        var nodeRbLeft: CircleEvent;
        var nodeRbLeft2: RBNode;
        var lArc: Beachsection = (cast arc.rbPrevious : Beachsection);
        var rArc: Beachsection = (cast arc.rbNext : Beachsection);
        if (lArc != null && rArc != null) {
            var lPoint: h2d.col.Point = lArc.point;
            var cPoint: h2d.col.Point = arc.point;
            var rPoint: h2d.col.Point = rArc.point;
            if (lPoint == rPoint) {
                return;
            }
            var bx: Float = cPoint.x;
            var by: Float = cPoint.y;
            var ax: Float = lPoint.x - bx;
            var ay: Float = lPoint.y - by;
            var cx: Float = rPoint.x - bx;
            var cy: Float = rPoint.y - by;
            var d: Float = 2.0 * (ax * cy - ay * cx);
            if (d >= -2e-12) {
                return;
            }
            var ha: Float = ax * ax + ay * ay;
            var hc: Float = cx * cx + cy * cy;
            var x: Float = (cy * ha - ay * hc) / d;
            var y: Float = (ax * hc - cx * ha) / d;
            var ycenter: Float = y + by;
            var circleEvent: CircleEvent = this.circleEventJunkyard.pop();
            if (circleEvent == null) {
                circleEvent = new CircleEvent();
            }
            circleEvent.arc = arc;
            circleEvent.point = cPoint;
            circleEvent.x = x + bx;
            circleEvent.y = ycenter + Math.sqrt(x * x + y * y);
            circleEvent.ycenter = ycenter;
            arc.circleEvent = circleEvent;
            var predecessor: CircleEvent = null;
            var node: CircleEvent = this.circleEvents.root;
            while (node != null) {
                if (!(circleEvent.y < node.y) && (circleEvent.y != node.y || !(node.x >= circleEvent.x))) {
                    nodeRbRight = (cast node.rbRight : CircleEvent);
                    if (nodeRbRight != null) {
                        nodeRbRight2 = node.rbRight;
                        node = (cast node.rbRight : CircleEvent);
                    } else {
                        predecessor = node;
                        break;
                    }
                } else {
                    nodeRbLeft = (cast node.rbLeft : CircleEvent);
                    if (nodeRbLeft != null) {
                        nodeRbLeft2 = node.rbLeft;
                        node = (cast node.rbLeft : CircleEvent);
                    } else {
                        predecessor = (cast node.rbPrevious : CircleEvent);
                        break;
                    }
                }
            }
            this.circleEvents.rbInsertSuccessor(predecessor, circleEvent);
            if (predecessor == null) {
                this.firstCircleEvent = circleEvent;
            }
            return;
        }
    }

    public function detachCircleEvent(arc: Beachsection): Void {
        var circle: CircleEvent = arc.circleEvent;
        if (circle != null) {
            if ((cast circle.rbPrevious : CircleEvent) == null) {
                this.firstCircleEvent = (cast circle.rbNext : CircleEvent);
            }
            this.circleEvents.rbRemoveNode(circle);
            this.circleEventJunkyard.push(circle);
            arc.circleEvent = null;
        }
    }

    public function connectEdge(edge: h2d.col.Voronoi.Edge, bbox: h2d.col.Bounds): Bool {
        var vb: h2d.col.Point = edge.vb;
        if (vb != null) {
            return true;
        }
        var va: h2d.col.Point = edge.va;
        var xl: Float = bbox.xMin;
        var xr: Float = bbox.xMax;
        var yt: Float = bbox.yMin;
        var yb: Float = bbox.yMax;
        var lPoint: h2d.col.Point = edge.lPoint;
        var rPoint: h2d.col.Point = edge.rPoint;
        var lx: Float = lPoint.x;
        var ly: Float = lPoint.y;
        var rx: Float = rPoint.x;
        var ry: Float = rPoint.y;
        var fx: Float = (lx + rx) / 2.0;
        var fy: Float = (ly + ry) / 2.0;
        var fm: Float = 0.0;
        var fb: Float = 0.0;
        (this.pointCell.get(lPoint) : h2d.col.Voronoi.Cell).closeMe = true;
        (this.pointCell.get(rPoint) : h2d.col.Voronoi.Cell).closeMe = true;
        if (ry != ly) {
            fm = (lx - rx) / (ry - ly);
            fb = fy - fm * fx;
        }
        if (ry == ly) {
            if (fx < xl || fx >= xr) {
                return false;
            }
            if (rx < lx) {
                if (va != null && !(va.y < yt)) {
                    if (va.y >= yb) {
                        return false;
                    }
                } else {
                    va = this.createVertex(fx, yt);
                }
                vb = this.createVertex(fx, yb);
            } else {
                if (va != null && !(yb < va.y)) {
                    if (va.y < yt) {
                        return false;
                    }
                } else {
                    va = this.createVertex(fx, yb);
                }
                vb = this.createVertex(fx, yt);
            }
        } else {
            if (!(fm < -1.0) && !(1.0 < fm)) {
                if (ly < ry) {
                    if (va != null && !(va.x < xl)) {
                        if (va.x >= xr) {
                            return false;
                        }
                    } else {
                        va = this.createVertex(xl, fm * xl + fb);
                    }
                    vb = this.createVertex(xr, fm * xr + fb);
                } else {
                    if (va != null && !(xr < va.x)) {
                        if (va.x < xl) {
                            return false;
                        }
                    } else {
                        va = this.createVertex(xr, fm * xr + fb);
                    }
                    vb = this.createVertex(xl, fm * xl + fb);
                }
            } else {
                if (rx < lx) {
                    if (va != null && !(va.y < yt)) {
                        if (va.y >= yb) {
                            return false;
                        }
                    } else {
                        va = this.createVertex((yt - fb) / fm, yt);
                    }
                    vb = this.createVertex((yb - fb) / fm, yb);
                } else {
                    if (va != null && !(yb < va.y)) {
                        if (va.y < yt) {
                            return false;
                        }
                    } else {
                        va = this.createVertex((yb - fb) / fm, yb);
                    }
                    vb = this.createVertex((yt - fb) / fm, yt);
                }
            }
        }
        edge.va = va;
        edge.vb = vb;
        return true;
    }

    public function clipEdge(edge: h2d.col.Voronoi.Edge, bbox: h2d.col.Bounds): Bool {
        var ax: Float = edge.va.x;
        var ay: Float = edge.va.y;
        var bx: Float = edge.vb.x;
        var by: Float = edge.vb.y;
        var t0: Float = 0.0;
        var t1: Float = 1.0;
        var dx: Float = bx - ax;
        var dy: Float = by - ay;
        var q: Float = ax - bbox.xMin;
        if (dx == 0.0 && q < 0.0) {
            return false;
        }
        var r: Float = -q / dx;
        if (dx < 0.0) {
            if (r < t0) {
                return false;
            }
            if (r < t1) {
                t1 = r;
            }
        } else {
            if (dx > 0.0) {
                if (t1 < r) {
                    return false;
                }
                if (t0 < r) {
                    t0 = r;
                }
            }
        }
        q = bbox.xMax - ax;
        if (dx == 0.0 && q < 0.0) {
            return false;
        }
        r = q / dx;
        if (dx < 0.0) {
            if (t1 < r) {
                return false;
            }
            if (t0 < r) {
                t0 = r;
            }
        } else {
            if (dx > 0.0) {
                if (r < t0) {
                    return false;
                }
                if (r < t1) {
                    t1 = r;
                }
            }
        }
        q = ay - bbox.yMin;
        if (dy == 0.0 && q < 0.0) {
            return false;
        }
        r = -q / dy;
        if (dy < 0.0) {
            if (r < t0) {
                return false;
            }
            if (r < t1) {
                t1 = r;
            }
        } else {
            if (dy > 0.0) {
                if (t1 < r) {
                    return false;
                }
                if (t0 < r) {
                    t0 = r;
                }
            }
        }
        q = bbox.yMax - ay;
        if (dy == 0.0 && q < 0.0) {
            return false;
        }
        r = q / dy;
        if (dy < 0.0) {
            if (t1 < r) {
                return false;
            }
            if (t0 < r) {
                t0 = r;
            }
        } else {
            if (dy > 0.0) {
                if (r < t0) {
                    return false;
                }
                if (r < t1) {
                    t1 = r;
                }
            }
        }
        if (t0 > 0.0) {
            edge.va = this.createVertex(ax + t0 * dx, ay + t0 * dy);
        }
        if (t1 < 1.0) {
            edge.vb = this.createVertex(ax + t1 * dx, ay + t1 * dy);
        }
        if (0.0 < t0 || t1 < 1.0) {
            (this.pointCell.get(edge.lPoint) : h2d.col.Voronoi.Cell).closeMe = true;
            (this.pointCell.get(edge.rPoint) : h2d.col.Voronoi.Cell).closeMe = true;
        }
        return true;
    }

    public function clipEdges(bbox: h2d.col.Bounds): Void {
        var edge: h2d.col.Voronoi.Edge;
        var var29: Float;
        var var16: Bool;
        var edges: Array<h2d.col.Voronoi.Edge> = cast this.edges;
        var iEdge: Int = edges.length;
        while (iEdge != 0) {
            iEdge--;
            edge = edges[iEdge];
            if (this.connectEdge(edge, bbox) && this.clipEdge(edge, bbox)) {
                var var22: Float = edge.va.x - edge.vb.x;
                if ((var22 < 0.0 ? -var22 : var22) < this.epsilon) {
                    var29 = edge.va.y - edge.vb.y;
                    var16 = (var29 < 0.0 ? -var29 : var29) < this.epsilon;
                } else {
                    var16 = false;
                }
            } else {
                var16 = true;
            }
            if (var16) {
                edge.va = edge.vb = null;
                edges.splice(iEdge, 1);
            }
        }
    }

    public function closeCells(bbox: h2d.col.Bounds): Void {
        var var51: h2d.col.Point;
        var var63: h2d.col.Point;
        var var31: Bool;
        var vzX2: Float;
        var var83: Float;
        var lastBorderSegment: Bool;
        var var86: Float;
        var createVertex2: h2d.col.Point;
        var vb: h2d.col.Point;
        var cellPoint: h2d.col.Point;
        var edge: h2d.col.Voronoi.Edge;
        var cellPoint2: h2d.col.Point;
        var halfedge: h2d.col.Voronoi.Halfedge;
        var var90: Float;
        var var91: Float;
        var var98: Float;
        var var99: Float;
        var var100: Float;
        var var102: Float;
        var var103: h2d.col.Point;
        var var104: h2d.col.Point;
        var var106: h2d.col.Point;
        var var105: h2d.col.Voronoi.Halfedge;
        var var108: Float;
        var var109: Float;
        var var116: Float;
        var var117: Float;
        var var118: Float;
        var var120: Float;
        var var121: h2d.col.Point;
        var var122: h2d.col.Point;
        var var124: h2d.col.Point;
        var var123: h2d.col.Voronoi.Halfedge;
        var var126: Float;
        var var127: Float;
        var var134: Float;
        var var135: Float;
        var var136: Float;
        var var138: Float;
        var var139: h2d.col.Point;
        var var140: h2d.col.Point;
        var var142: h2d.col.Point;
        var var141: h2d.col.Voronoi.Halfedge;
        var var144: Float;
        var var145: Float;
        var var146: Float;
        var var148: Float;
        var var149: h2d.col.Point;
        var var150: h2d.col.Point;
        var var152: h2d.col.Point;
        var var151: h2d.col.Voronoi.Halfedge;
        var var154: Float;
        var var155: Float;
        var var156: Float;
        var var158: Float;
        var var159: h2d.col.Point;
        var var160: h2d.col.Point;
        var var162: h2d.col.Point;
        var var161: h2d.col.Voronoi.Halfedge;
        var var164: Float;
        var var165: Float;
        var var166: Float;
        var var168: Float;
        var var169: h2d.col.Point;
        var var170: h2d.col.Point;
        var var172: h2d.col.Point;
        var var171: h2d.col.Voronoi.Halfedge;
        var xl: Float = bbox.xMin;
        var xr: Float = bbox.xMax;
        var yt: Float = bbox.yMin;
        var yb: Float = bbox.yMax;
        var cells: Array<h2d.col.Voronoi.Cell> = cast this.cells;
        var iCell: Int = cells.length;
        var vz: h2d.col.Point = null;
        while (iCell != 0) {
            iCell--;
            var var14: h2d.col.Voronoi.Cell = cells[iCell];
            var cell: h2d.col.Voronoi.Cell = var14;
            var prepare2: Int = cell.prepare();
            if (prepare2 == 0 || !cell.closeMe) {
                continue;
            }
            var halfedges2: Array<h2d.col.Voronoi.Halfedge> = cast var14.halfedges;
            var halfedges: Array<h2d.col.Voronoi.Halfedge> = cast var14.halfedges;
            var halfedgesLength: Int = halfedges.length;
            var nHalfedges: Int = halfedges.length;
            var iLeft: Int = 0;
            while (iLeft < nHalfedges) {
                var var21: h2d.col.Voronoi.Halfedge = halfedges[iLeft];
                var edge2: h2d.col.Voronoi.Edge = var21.edge;
                if (var21.edge.lPoint == var21.point) {
                    var51 = var21.edge.vb;
                } else {
                    var51 = var21.edge.va;
                }
                var va: h2d.col.Point = var51;
                var var25: h2d.col.Voronoi.Halfedge = halfedges[((iLeft + 1) : Int) % nHalfedges];
                var edge3: h2d.col.Voronoi.Edge = var25.edge;
                if (var25.edge.lPoint == var25.point) {
                    var63 = var25.edge.va;
                } else {
                    var63 = var25.edge.vb;
                }
                vz = var63;
                var vzX: Float = vz.x;
                var var65: Float = va.x - vz.x;
                if (!((var65 < 0.0 ? -var65 : var65) >= this.epsilon)) {
                    var vzY: Float = vz.y;
                    var var70: Float = va.y - vz.y;
                    var31 = (var70 < 0.0 ? -var70 : var70) >= this.epsilon;
                } else {
                    var31 = true;
                }
                if (var31 && true) {
                    var vaX: Float = va.x;
                    var var75: Float = va.x - xl;
                    if ((var75 < 0.0 ? -var75 : var75) < this.epsilon && this.epsilon < yb - va.y) {
                        vzX2 = vz.x;
                        var83 = vz.x - xl;
                        lastBorderSegment = (var83 < 0.0 ? -var83 : var83) < this.epsilon;
                        if (lastBorderSegment) {
                            var86 = vz.y;
                        } else {
                            var86 = yb;
                        }
                        createVertex2 = this.createVertex(xl, var86);
                        vb = createVertex2;
                        cellPoint = cell.point;
                        edge = this.createBorderEdge(cell.point, va, vb);
                        iLeft++;
                        cellPoint2 = cell.point;
                        halfedge = new h2d.col.Voronoi.Halfedge(edge, cell.point, null);
                        halfedges.insert(iLeft, halfedge);
                        nHalfedges++;
                        if (!lastBorderSegment) {
                            va = vb;
                            var90 = va.y;
                            var91 = va.y - yb;
                            if ((var91 < 0.0 ? -var91 : var91) < this.epsilon && this.epsilon < xr - va.x) {
                                var98 = vz.y;
                                var99 = vz.y - yb;
                                var100 = (var99 < 0.0 ? -var99 : var99);
                                lastBorderSegment = var100 < this.epsilon;
                                if (lastBorderSegment) {
                                    var102 = vz.x;
                                } else {
                                    var102 = xr;
                                }
                                var103 = this.createVertex(var102, yb);
                                vb = var103;
                                var104 = cell.point;
                                edge = this.createBorderEdge(var104, va, vb);
                                iLeft++;
                                var106 = cell.point;
                                var105 = new h2d.col.Voronoi.Halfedge(edge, var106, null);
                                halfedges.insert(iLeft, var105);
                                nHalfedges++;
                                if (!lastBorderSegment) {
                                    va = vb;
                                    var108 = va.x;
                                    var109 = va.x - xr;
                                    if ((var109 < 0.0 ? -var109 : var109) < this.epsilon && this.epsilon < va.y - yt) {
                                        var116 = vz.x;
                                        var117 = vz.x - xr;
                                        var118 = (var117 < 0.0 ? -var117 : var117);
                                        lastBorderSegment = var118 < this.epsilon;
                                        if (lastBorderSegment) {
                                            var120 = vz.y;
                                        } else {
                                            var120 = yt;
                                        }
                                        var121 = this.createVertex(xr, var120);
                                        vb = var121;
                                        var122 = cell.point;
                                        edge = this.createBorderEdge(var122, va, vb);
                                        iLeft++;
                                        var124 = cell.point;
                                        var123 = new h2d.col.Voronoi.Halfedge(edge, var124, null);
                                        halfedges.insert(iLeft, var123);
                                        nHalfedges++;
                                        if (!lastBorderSegment) {
                                            va = vb;
                                            var126 = va.y;
                                            var127 = va.y - yt;
                                            if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                                var134 = vz.y;
                                                var135 = vz.y - yt;
                                                var136 = (var135 < 0.0 ? -var135 : var135);
                                                lastBorderSegment = var136 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var138 = vz.x;
                                                } else {
                                                    var138 = xl;
                                                }
                                                var139 = this.createVertex(var138, yt);
                                                vb = var139;
                                                var140 = cell.point;
                                                edge = this.createBorderEdge(var140, va, vb);
                                                iLeft++;
                                                var142 = cell.point;
                                                var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                                halfedges.insert(iLeft, var141);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    va = vb;
                                                    var144 = vz.x;
                                                    var145 = vz.x - xl;
                                                    var146 = (var145 < 0.0 ? -var145 : var145);
                                                    lastBorderSegment = var146 < this.epsilon;
                                                    if (lastBorderSegment) {
                                                        var148 = vz.y;
                                                    } else {
                                                        var148 = yb;
                                                    }
                                                    var149 = this.createVertex(xl, var148);
                                                    vb = var149;
                                                    var150 = cell.point;
                                                    edge = this.createBorderEdge(var150, va, vb);
                                                    iLeft++;
                                                    var152 = cell.point;
                                                    var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                                    halfedges.insert(iLeft, var151);
                                                    nHalfedges++;
                                                    if (!lastBorderSegment) {
                                                        va = vb;
                                                        var154 = vz.y;
                                                        var155 = vz.y - yb;
                                                        var156 = (var155 < 0.0 ? -var155 : var155);
                                                        lastBorderSegment = var156 < this.epsilon;
                                                        if (lastBorderSegment) {
                                                            var158 = vz.x;
                                                        } else {
                                                            var158 = xr;
                                                        }
                                                        var159 = this.createVertex(var158, yb);
                                                        vb = var159;
                                                        var160 = cell.point;
                                                        edge = this.createBorderEdge(var160, va, vb);
                                                        iLeft++;
                                                        var162 = cell.point;
                                                        var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                                        halfedges.insert(iLeft, var161);
                                                        nHalfedges++;
                                                        if (!lastBorderSegment) {
                                                            va = vb;
                                                            var164 = vz.x;
                                                            var165 = vz.x - xr;
                                                            var166 = (var165 < 0.0 ? -var165 : var165);
                                                            lastBorderSegment = var166 < this.epsilon;
                                                            if (lastBorderSegment) {
                                                                var168 = vz.y;
                                                            } else {
                                                                var168 = yt;
                                                            }
                                                            var169 = this.createVertex(xr, var168);
                                                            vb = var169;
                                                            var170 = cell.point;
                                                            edge = this.createBorderEdge(var170, va, vb);
                                                            iLeft++;
                                                            var172 = cell.point;
                                                            var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                            halfedges.insert(iLeft, var171);
                                                            nHalfedges++;
                                                            if (!lastBorderSegment) {
                                                                throw "Voronoi.closeCells() > this makes no sense!";
                                                            }
                                                        }
                                                    }
                                                }
                                            } else {
                                                throw "Voronoi.closeCells() > this makes no sense!";
                                            }
                                        }
                                    } else {
                                        var126 = va.y;
                                        var127 = va.y - yt;
                                        if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                            var134 = vz.y;
                                            var135 = vz.y - yt;
                                            var136 = (var135 < 0.0 ? -var135 : var135);
                                            lastBorderSegment = var136 < this.epsilon;
                                            if (lastBorderSegment) {
                                                var138 = vz.x;
                                            } else {
                                                var138 = xl;
                                            }
                                            var139 = this.createVertex(var138, yt);
                                            vb = var139;
                                            var140 = cell.point;
                                            edge = this.createBorderEdge(var140, va, vb);
                                            iLeft++;
                                            var142 = cell.point;
                                            var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                            halfedges.insert(iLeft, var141);
                                            nHalfedges++;
                                            if (!lastBorderSegment) {
                                                va = vb;
                                                var144 = vz.x;
                                                var145 = vz.x - xl;
                                                var146 = (var145 < 0.0 ? -var145 : var145);
                                                lastBorderSegment = var146 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var148 = vz.y;
                                                } else {
                                                    var148 = yb;
                                                }
                                                var149 = this.createVertex(xl, var148);
                                                vb = var149;
                                                var150 = cell.point;
                                                edge = this.createBorderEdge(var150, va, vb);
                                                iLeft++;
                                                var152 = cell.point;
                                                var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                                halfedges.insert(iLeft, var151);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    va = vb;
                                                    var154 = vz.y;
                                                    var155 = vz.y - yb;
                                                    var156 = (var155 < 0.0 ? -var155 : var155);
                                                    lastBorderSegment = var156 < this.epsilon;
                                                    if (lastBorderSegment) {
                                                        var158 = vz.x;
                                                    } else {
                                                        var158 = xr;
                                                    }
                                                    var159 = this.createVertex(var158, yb);
                                                    vb = var159;
                                                    var160 = cell.point;
                                                    edge = this.createBorderEdge(var160, va, vb);
                                                    iLeft++;
                                                    var162 = cell.point;
                                                    var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                                    halfedges.insert(iLeft, var161);
                                                    nHalfedges++;
                                                    if (!lastBorderSegment) {
                                                        va = vb;
                                                        var164 = vz.x;
                                                        var165 = vz.x - xr;
                                                        var166 = (var165 < 0.0 ? -var165 : var165);
                                                        lastBorderSegment = var166 < this.epsilon;
                                                        if (lastBorderSegment) {
                                                            var168 = vz.y;
                                                        } else {
                                                            var168 = yt;
                                                        }
                                                        var169 = this.createVertex(xr, var168);
                                                        vb = var169;
                                                        var170 = cell.point;
                                                        edge = this.createBorderEdge(var170, va, vb);
                                                        iLeft++;
                                                        var172 = cell.point;
                                                        var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                        halfedges.insert(iLeft, var171);
                                                        nHalfedges++;
                                                        if (!lastBorderSegment) {
                                                            throw "Voronoi.closeCells() > this makes no sense!";
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            throw "Voronoi.closeCells() > this makes no sense!";
                                        }
                                    }
                                }
                            } else {
                                var108 = va.x;
                                var109 = va.x - xr;
                                if ((var109 < 0.0 ? -var109 : var109) < this.epsilon && this.epsilon < va.y - yt) {
                                    var116 = vz.x;
                                    var117 = vz.x - xr;
                                    var118 = (var117 < 0.0 ? -var117 : var117);
                                    lastBorderSegment = var118 < this.epsilon;
                                    if (lastBorderSegment) {
                                        var120 = vz.y;
                                    } else {
                                        var120 = yt;
                                    }
                                    var121 = this.createVertex(xr, var120);
                                    vb = var121;
                                    var122 = cell.point;
                                    edge = this.createBorderEdge(var122, va, vb);
                                    iLeft++;
                                    var124 = cell.point;
                                    var123 = new h2d.col.Voronoi.Halfedge(edge, var124, null);
                                    halfedges.insert(iLeft, var123);
                                    nHalfedges++;
                                    if (!lastBorderSegment) {
                                        va = vb;
                                        var126 = va.y;
                                        var127 = va.y - yt;
                                        if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                            var134 = vz.y;
                                            var135 = vz.y - yt;
                                            var136 = (var135 < 0.0 ? -var135 : var135);
                                            lastBorderSegment = var136 < this.epsilon;
                                            if (lastBorderSegment) {
                                                var138 = vz.x;
                                            } else {
                                                var138 = xl;
                                            }
                                            var139 = this.createVertex(var138, yt);
                                            vb = var139;
                                            var140 = cell.point;
                                            edge = this.createBorderEdge(var140, va, vb);
                                            iLeft++;
                                            var142 = cell.point;
                                            var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                            halfedges.insert(iLeft, var141);
                                            nHalfedges++;
                                            if (!lastBorderSegment) {
                                                va = vb;
                                                var144 = vz.x;
                                                var145 = vz.x - xl;
                                                var146 = (var145 < 0.0 ? -var145 : var145);
                                                lastBorderSegment = var146 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var148 = vz.y;
                                                } else {
                                                    var148 = yb;
                                                }
                                                var149 = this.createVertex(xl, var148);
                                                vb = var149;
                                                var150 = cell.point;
                                                edge = this.createBorderEdge(var150, va, vb);
                                                iLeft++;
                                                var152 = cell.point;
                                                var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                                halfedges.insert(iLeft, var151);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    va = vb;
                                                    var154 = vz.y;
                                                    var155 = vz.y - yb;
                                                    var156 = (var155 < 0.0 ? -var155 : var155);
                                                    lastBorderSegment = var156 < this.epsilon;
                                                    if (lastBorderSegment) {
                                                        var158 = vz.x;
                                                    } else {
                                                        var158 = xr;
                                                    }
                                                    var159 = this.createVertex(var158, yb);
                                                    vb = var159;
                                                    var160 = cell.point;
                                                    edge = this.createBorderEdge(var160, va, vb);
                                                    iLeft++;
                                                    var162 = cell.point;
                                                    var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                                    halfedges.insert(iLeft, var161);
                                                    nHalfedges++;
                                                    if (!lastBorderSegment) {
                                                        va = vb;
                                                        var164 = vz.x;
                                                        var165 = vz.x - xr;
                                                        var166 = (var165 < 0.0 ? -var165 : var165);
                                                        lastBorderSegment = var166 < this.epsilon;
                                                        if (lastBorderSegment) {
                                                            var168 = vz.y;
                                                        } else {
                                                            var168 = yt;
                                                        }
                                                        var169 = this.createVertex(xr, var168);
                                                        vb = var169;
                                                        var170 = cell.point;
                                                        edge = this.createBorderEdge(var170, va, vb);
                                                        iLeft++;
                                                        var172 = cell.point;
                                                        var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                        halfedges.insert(iLeft, var171);
                                                        nHalfedges++;
                                                        if (!lastBorderSegment) {
                                                            throw "Voronoi.closeCells() > this makes no sense!";
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            throw "Voronoi.closeCells() > this makes no sense!";
                                        }
                                    }
                                } else {
                                    var126 = va.y;
                                    var127 = va.y - yt;
                                    if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                        var134 = vz.y;
                                        var135 = vz.y - yt;
                                        var136 = (var135 < 0.0 ? -var135 : var135);
                                        lastBorderSegment = var136 < this.epsilon;
                                        if (lastBorderSegment) {
                                            var138 = vz.x;
                                        } else {
                                            var138 = xl;
                                        }
                                        var139 = this.createVertex(var138, yt);
                                        vb = var139;
                                        var140 = cell.point;
                                        edge = this.createBorderEdge(var140, va, vb);
                                        iLeft++;
                                        var142 = cell.point;
                                        var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                        halfedges.insert(iLeft, var141);
                                        nHalfedges++;
                                        if (!lastBorderSegment) {
                                            va = vb;
                                            var144 = vz.x;
                                            var145 = vz.x - xl;
                                            var146 = (var145 < 0.0 ? -var145 : var145);
                                            lastBorderSegment = var146 < this.epsilon;
                                            if (lastBorderSegment) {
                                                var148 = vz.y;
                                            } else {
                                                var148 = yb;
                                            }
                                            var149 = this.createVertex(xl, var148);
                                            vb = var149;
                                            var150 = cell.point;
                                            edge = this.createBorderEdge(var150, va, vb);
                                            iLeft++;
                                            var152 = cell.point;
                                            var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                            halfedges.insert(iLeft, var151);
                                            nHalfedges++;
                                            if (!lastBorderSegment) {
                                                va = vb;
                                                var154 = vz.y;
                                                var155 = vz.y - yb;
                                                var156 = (var155 < 0.0 ? -var155 : var155);
                                                lastBorderSegment = var156 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var158 = vz.x;
                                                } else {
                                                    var158 = xr;
                                                }
                                                var159 = this.createVertex(var158, yb);
                                                vb = var159;
                                                var160 = cell.point;
                                                edge = this.createBorderEdge(var160, va, vb);
                                                iLeft++;
                                                var162 = cell.point;
                                                var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                                halfedges.insert(iLeft, var161);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    va = vb;
                                                    var164 = vz.x;
                                                    var165 = vz.x - xr;
                                                    var166 = (var165 < 0.0 ? -var165 : var165);
                                                    lastBorderSegment = var166 < this.epsilon;
                                                    if (lastBorderSegment) {
                                                        var168 = vz.y;
                                                    } else {
                                                        var168 = yt;
                                                    }
                                                    var169 = this.createVertex(xr, var168);
                                                    vb = var169;
                                                    var170 = cell.point;
                                                    edge = this.createBorderEdge(var170, va, vb);
                                                    iLeft++;
                                                    var172 = cell.point;
                                                    var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                    halfedges.insert(iLeft, var171);
                                                    nHalfedges++;
                                                    if (!lastBorderSegment) {
                                                        throw "Voronoi.closeCells() > this makes no sense!";
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        throw "Voronoi.closeCells() > this makes no sense!";
                                    }
                                }
                            }
                        }
                    } else {
                        var90 = va.y;
                        var91 = va.y - yb;
                        if ((var91 < 0.0 ? -var91 : var91) < this.epsilon && this.epsilon < xr - va.x) {
                            var98 = vz.y;
                            var99 = vz.y - yb;
                            var100 = (var99 < 0.0 ? -var99 : var99);
                            lastBorderSegment = var100 < this.epsilon;
                            if (lastBorderSegment) {
                                var102 = vz.x;
                            } else {
                                var102 = xr;
                            }
                            var103 = this.createVertex(var102, yb);
                            vb = var103;
                            var104 = cell.point;
                            edge = this.createBorderEdge(var104, va, vb);
                            iLeft++;
                            var106 = cell.point;
                            var105 = new h2d.col.Voronoi.Halfedge(edge, var106, null);
                            halfedges.insert(iLeft, var105);
                            nHalfedges++;
                            if (!lastBorderSegment) {
                                va = vb;
                                var108 = va.x;
                                var109 = va.x - xr;
                                if ((var109 < 0.0 ? -var109 : var109) < this.epsilon && this.epsilon < va.y - yt) {
                                    var116 = vz.x;
                                    var117 = vz.x - xr;
                                    var118 = (var117 < 0.0 ? -var117 : var117);
                                    lastBorderSegment = var118 < this.epsilon;
                                    if (lastBorderSegment) {
                                        var120 = vz.y;
                                    } else {
                                        var120 = yt;
                                    }
                                    var121 = this.createVertex(xr, var120);
                                    vb = var121;
                                    var122 = cell.point;
                                    edge = this.createBorderEdge(var122, va, vb);
                                    iLeft++;
                                    var124 = cell.point;
                                    var123 = new h2d.col.Voronoi.Halfedge(edge, var124, null);
                                    halfedges.insert(iLeft, var123);
                                    nHalfedges++;
                                    if (!lastBorderSegment) {
                                        va = vb;
                                        var126 = va.y;
                                        var127 = va.y - yt;
                                        if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                            var134 = vz.y;
                                            var135 = vz.y - yt;
                                            var136 = (var135 < 0.0 ? -var135 : var135);
                                            lastBorderSegment = var136 < this.epsilon;
                                            if (lastBorderSegment) {
                                                var138 = vz.x;
                                            } else {
                                                var138 = xl;
                                            }
                                            var139 = this.createVertex(var138, yt);
                                            vb = var139;
                                            var140 = cell.point;
                                            edge = this.createBorderEdge(var140, va, vb);
                                            iLeft++;
                                            var142 = cell.point;
                                            var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                            halfedges.insert(iLeft, var141);
                                            nHalfedges++;
                                            if (!lastBorderSegment) {
                                                va = vb;
                                                var144 = vz.x;
                                                var145 = vz.x - xl;
                                                var146 = (var145 < 0.0 ? -var145 : var145);
                                                lastBorderSegment = var146 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var148 = vz.y;
                                                } else {
                                                    var148 = yb;
                                                }
                                                var149 = this.createVertex(xl, var148);
                                                vb = var149;
                                                var150 = cell.point;
                                                edge = this.createBorderEdge(var150, va, vb);
                                                iLeft++;
                                                var152 = cell.point;
                                                var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                                halfedges.insert(iLeft, var151);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    va = vb;
                                                    var154 = vz.y;
                                                    var155 = vz.y - yb;
                                                    var156 = (var155 < 0.0 ? -var155 : var155);
                                                    lastBorderSegment = var156 < this.epsilon;
                                                    if (lastBorderSegment) {
                                                        var158 = vz.x;
                                                    } else {
                                                        var158 = xr;
                                                    }
                                                    var159 = this.createVertex(var158, yb);
                                                    vb = var159;
                                                    var160 = cell.point;
                                                    edge = this.createBorderEdge(var160, va, vb);
                                                    iLeft++;
                                                    var162 = cell.point;
                                                    var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                                    halfedges.insert(iLeft, var161);
                                                    nHalfedges++;
                                                    if (!lastBorderSegment) {
                                                        va = vb;
                                                        var164 = vz.x;
                                                        var165 = vz.x - xr;
                                                        var166 = (var165 < 0.0 ? -var165 : var165);
                                                        lastBorderSegment = var166 < this.epsilon;
                                                        if (lastBorderSegment) {
                                                            var168 = vz.y;
                                                        } else {
                                                            var168 = yt;
                                                        }
                                                        var169 = this.createVertex(xr, var168);
                                                        vb = var169;
                                                        var170 = cell.point;
                                                        edge = this.createBorderEdge(var170, va, vb);
                                                        iLeft++;
                                                        var172 = cell.point;
                                                        var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                        halfedges.insert(iLeft, var171);
                                                        nHalfedges++;
                                                        if (!lastBorderSegment) {
                                                            throw "Voronoi.closeCells() > this makes no sense!";
                                                        }
                                                    }
                                                }
                                            }
                                        } else {
                                            throw "Voronoi.closeCells() > this makes no sense!";
                                        }
                                    }
                                } else {
                                    var126 = va.y;
                                    var127 = va.y - yt;
                                    if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                        var134 = vz.y;
                                        var135 = vz.y - yt;
                                        var136 = (var135 < 0.0 ? -var135 : var135);
                                        lastBorderSegment = var136 < this.epsilon;
                                        if (lastBorderSegment) {
                                            var138 = vz.x;
                                        } else {
                                            var138 = xl;
                                        }
                                        var139 = this.createVertex(var138, yt);
                                        vb = var139;
                                        var140 = cell.point;
                                        edge = this.createBorderEdge(var140, va, vb);
                                        iLeft++;
                                        var142 = cell.point;
                                        var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                        halfedges.insert(iLeft, var141);
                                        nHalfedges++;
                                        if (!lastBorderSegment) {
                                            va = vb;
                                            var144 = vz.x;
                                            var145 = vz.x - xl;
                                            var146 = (var145 < 0.0 ? -var145 : var145);
                                            lastBorderSegment = var146 < this.epsilon;
                                            if (lastBorderSegment) {
                                                var148 = vz.y;
                                            } else {
                                                var148 = yb;
                                            }
                                            var149 = this.createVertex(xl, var148);
                                            vb = var149;
                                            var150 = cell.point;
                                            edge = this.createBorderEdge(var150, va, vb);
                                            iLeft++;
                                            var152 = cell.point;
                                            var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                            halfedges.insert(iLeft, var151);
                                            nHalfedges++;
                                            if (!lastBorderSegment) {
                                                va = vb;
                                                var154 = vz.y;
                                                var155 = vz.y - yb;
                                                var156 = (var155 < 0.0 ? -var155 : var155);
                                                lastBorderSegment = var156 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var158 = vz.x;
                                                } else {
                                                    var158 = xr;
                                                }
                                                var159 = this.createVertex(var158, yb);
                                                vb = var159;
                                                var160 = cell.point;
                                                edge = this.createBorderEdge(var160, va, vb);
                                                iLeft++;
                                                var162 = cell.point;
                                                var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                                halfedges.insert(iLeft, var161);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    va = vb;
                                                    var164 = vz.x;
                                                    var165 = vz.x - xr;
                                                    var166 = (var165 < 0.0 ? -var165 : var165);
                                                    lastBorderSegment = var166 < this.epsilon;
                                                    if (lastBorderSegment) {
                                                        var168 = vz.y;
                                                    } else {
                                                        var168 = yt;
                                                    }
                                                    var169 = this.createVertex(xr, var168);
                                                    vb = var169;
                                                    var170 = cell.point;
                                                    edge = this.createBorderEdge(var170, va, vb);
                                                    iLeft++;
                                                    var172 = cell.point;
                                                    var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                    halfedges.insert(iLeft, var171);
                                                    nHalfedges++;
                                                    if (!lastBorderSegment) {
                                                        throw "Voronoi.closeCells() > this makes no sense!";
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        throw "Voronoi.closeCells() > this makes no sense!";
                                    }
                                }
                            }
                        } else {
                            var108 = va.x;
                            var109 = va.x - xr;
                            if ((var109 < 0.0 ? -var109 : var109) < this.epsilon && this.epsilon < va.y - yt) {
                                var116 = vz.x;
                                var117 = vz.x - xr;
                                var118 = (var117 < 0.0 ? -var117 : var117);
                                lastBorderSegment = var118 < this.epsilon;
                                if (lastBorderSegment) {
                                    var120 = vz.y;
                                } else {
                                    var120 = yt;
                                }
                                var121 = this.createVertex(xr, var120);
                                vb = var121;
                                var122 = cell.point;
                                edge = this.createBorderEdge(var122, va, vb);
                                iLeft++;
                                var124 = cell.point;
                                var123 = new h2d.col.Voronoi.Halfedge(edge, var124, null);
                                halfedges.insert(iLeft, var123);
                                nHalfedges++;
                                if (!lastBorderSegment) {
                                    va = vb;
                                    var126 = va.y;
                                    var127 = va.y - yt;
                                    if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                        var134 = vz.y;
                                        var135 = vz.y - yt;
                                        var136 = (var135 < 0.0 ? -var135 : var135);
                                        lastBorderSegment = var136 < this.epsilon;
                                        if (lastBorderSegment) {
                                            var138 = vz.x;
                                        } else {
                                            var138 = xl;
                                        }
                                        var139 = this.createVertex(var138, yt);
                                        vb = var139;
                                        var140 = cell.point;
                                        edge = this.createBorderEdge(var140, va, vb);
                                        iLeft++;
                                        var142 = cell.point;
                                        var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                        halfedges.insert(iLeft, var141);
                                        nHalfedges++;
                                        if (!lastBorderSegment) {
                                            va = vb;
                                            var144 = vz.x;
                                            var145 = vz.x - xl;
                                            var146 = (var145 < 0.0 ? -var145 : var145);
                                            lastBorderSegment = var146 < this.epsilon;
                                            if (lastBorderSegment) {
                                                var148 = vz.y;
                                            } else {
                                                var148 = yb;
                                            }
                                            var149 = this.createVertex(xl, var148);
                                            vb = var149;
                                            var150 = cell.point;
                                            edge = this.createBorderEdge(var150, va, vb);
                                            iLeft++;
                                            var152 = cell.point;
                                            var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                            halfedges.insert(iLeft, var151);
                                            nHalfedges++;
                                            if (!lastBorderSegment) {
                                                va = vb;
                                                var154 = vz.y;
                                                var155 = vz.y - yb;
                                                var156 = (var155 < 0.0 ? -var155 : var155);
                                                lastBorderSegment = var156 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var158 = vz.x;
                                                } else {
                                                    var158 = xr;
                                                }
                                                var159 = this.createVertex(var158, yb);
                                                vb = var159;
                                                var160 = cell.point;
                                                edge = this.createBorderEdge(var160, va, vb);
                                                iLeft++;
                                                var162 = cell.point;
                                                var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                                halfedges.insert(iLeft, var161);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    va = vb;
                                                    var164 = vz.x;
                                                    var165 = vz.x - xr;
                                                    var166 = (var165 < 0.0 ? -var165 : var165);
                                                    lastBorderSegment = var166 < this.epsilon;
                                                    if (lastBorderSegment) {
                                                        var168 = vz.y;
                                                    } else {
                                                        var168 = yt;
                                                    }
                                                    var169 = this.createVertex(xr, var168);
                                                    vb = var169;
                                                    var170 = cell.point;
                                                    edge = this.createBorderEdge(var170, va, vb);
                                                    iLeft++;
                                                    var172 = cell.point;
                                                    var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                    halfedges.insert(iLeft, var171);
                                                    nHalfedges++;
                                                    if (!lastBorderSegment) {
                                                        throw "Voronoi.closeCells() > this makes no sense!";
                                                    }
                                                }
                                            }
                                        }
                                    } else {
                                        throw "Voronoi.closeCells() > this makes no sense!";
                                    }
                                }
                            } else {
                                var126 = va.y;
                                var127 = va.y - yt;
                                if ((var127 < 0.0 ? -var127 : var127) < this.epsilon && this.epsilon < va.x - xl) {
                                    var134 = vz.y;
                                    var135 = vz.y - yt;
                                    var136 = (var135 < 0.0 ? -var135 : var135);
                                    lastBorderSegment = var136 < this.epsilon;
                                    if (lastBorderSegment) {
                                        var138 = vz.x;
                                    } else {
                                        var138 = xl;
                                    }
                                    var139 = this.createVertex(var138, yt);
                                    vb = var139;
                                    var140 = cell.point;
                                    edge = this.createBorderEdge(var140, va, vb);
                                    iLeft++;
                                    var142 = cell.point;
                                    var141 = new h2d.col.Voronoi.Halfedge(edge, var142, null);
                                    halfedges.insert(iLeft, var141);
                                    nHalfedges++;
                                    if (!lastBorderSegment) {
                                        va = vb;
                                        var144 = vz.x;
                                        var145 = vz.x - xl;
                                        var146 = (var145 < 0.0 ? -var145 : var145);
                                        lastBorderSegment = var146 < this.epsilon;
                                        if (lastBorderSegment) {
                                            var148 = vz.y;
                                        } else {
                                            var148 = yb;
                                        }
                                        var149 = this.createVertex(xl, var148);
                                        vb = var149;
                                        var150 = cell.point;
                                        edge = this.createBorderEdge(var150, va, vb);
                                        iLeft++;
                                        var152 = cell.point;
                                        var151 = new h2d.col.Voronoi.Halfedge(edge, var152, null);
                                        halfedges.insert(iLeft, var151);
                                        nHalfedges++;
                                        if (!lastBorderSegment) {
                                            va = vb;
                                            var154 = vz.y;
                                            var155 = vz.y - yb;
                                            var156 = (var155 < 0.0 ? -var155 : var155);
                                            lastBorderSegment = var156 < this.epsilon;
                                            if (lastBorderSegment) {
                                                var158 = vz.x;
                                            } else {
                                                var158 = xr;
                                            }
                                            var159 = this.createVertex(var158, yb);
                                            vb = var159;
                                            var160 = cell.point;
                                            edge = this.createBorderEdge(var160, va, vb);
                                            iLeft++;
                                            var162 = cell.point;
                                            var161 = new h2d.col.Voronoi.Halfedge(edge, var162, null);
                                            halfedges.insert(iLeft, var161);
                                            nHalfedges++;
                                            if (!lastBorderSegment) {
                                                va = vb;
                                                var164 = vz.x;
                                                var165 = vz.x - xr;
                                                var166 = (var165 < 0.0 ? -var165 : var165);
                                                lastBorderSegment = var166 < this.epsilon;
                                                if (lastBorderSegment) {
                                                    var168 = vz.y;
                                                } else {
                                                    var168 = yt;
                                                }
                                                var169 = this.createVertex(xr, var168);
                                                vb = var169;
                                                var170 = cell.point;
                                                edge = this.createBorderEdge(var170, va, vb);
                                                iLeft++;
                                                var172 = cell.point;
                                                var171 = new h2d.col.Voronoi.Halfedge(edge, var172, null);
                                                halfedges.insert(iLeft, var171);
                                                nHalfedges++;
                                                if (!lastBorderSegment) {
                                                    throw "Voronoi.closeCells() > this makes no sense!";
                                                }
                                            }
                                        }
                                    }
                                } else {
                                    throw "Voronoi.closeCells() > this makes no sense!";
                                }
                            }
                        }
                    }
                }
                iLeft++;
            }
            cell.closeMe = false;
        }
    }

    public function compute(points: Array<h2d.col.Point>, bbox: h2d.col.Bounds): h2d.col.Voronoi.Diagram {
        var var11: ((Dynamic, Dynamic) -> Int);
        var circle: CircleEvent;
        var c: h2d.col.Voronoi.Cell;
        var var29: Int;
        var startTime: Float = Sys.time();
        this.reset();
        var pointEvents: Array<h2d.col.Point> = points.slice(0, null);
        if (h2d.col.Voronoi.sortByXY == null) {
            var11 = null;
        } else {
            var11 = h2d.col.Voronoi.sortByXY;
        }
        pointEvents.sort(var11);
        var point: h2d.col.Point = pointEvents.pop();
        var pointid: Int = 0;
        var xpointx: Float = Math.NEGATIVE_INFINITY;
        var xpointy: Float = Math.NEGATIVE_INFINITY;
        var cells: Array<h2d.col.Voronoi.Cell> = cast this.cells;
        while (true) {
            circle = this.firstCircleEvent;
            if (point != null && (circle == null || point.y < circle.y || point.y == circle.y && point.x < circle.x)) {
                if (point.x != xpointx || point.y != xpointy) {
                    c = new h2d.col.Voronoi.Cell(pointid, point);
                    cells[pointid] = c;
                    this.pointCell.set(point, c);
                    pointid++;
                    this.addBeachsection(point);
                    xpointy = point.y;
                    xpointx = point.x;
                }
                point = pointEvents.pop();
            } else {
                if (circle == null) {
                    break;
                }
                this.removeBeachsection(circle.arc);
            }
        }
        this.clipEdges(bbox);
        this.closeCells(bbox);
        var eid: Int = 0;
        for (e in this.edges) {
            var29 = eid;
            eid++;
            e.id = var29;
            e.lCell = this.pointCell.get(e.lPoint);
            e.rCell = this.pointCell.get(e.rPoint);
        }
        var stopTime: Float = Sys.time();
        var diagram: h2d.col.Voronoi.Diagram = new h2d.col.Voronoi.Diagram();
        diagram.cells = this.cells;
        diagram.edges = this.edges;
        diagram.points = this.vertices;
        diagram.execTime = stopTime - startTime;
        this.reset();
        return diagram;
    }
}

private class RBTree_h2d_col__Voronoi_Beachsection {
    public var root: Beachsection;

    public function new() {
        this.root = null;
    }

    public function rbInsertSuccessor(node: Beachsection, successor: Beachsection): Void {
        var nodeRbLeft: RBNode;
        var nodeRbLeft2: RBNode;
        var parent: Beachsection;
        var grandpa: Beachsection;
        var uncle: Beachsection;
        var parentRbRight: Beachsection;
        var parentRbParent2: RBNode;
        var parentRbLeft: Beachsection;
        var parentRbParent3: RBNode;
        if (node != null) {
            successor.rbPrevious = node;
            successor.rbNext = (cast node.rbNext : Beachsection);
            if ((cast node.rbNext : Beachsection) != null) {
                (cast node.rbNext : Beachsection).rbPrevious = successor;
            }
            node.rbNext = successor;
            if ((cast node.rbRight : Beachsection) != null) {
                node = (cast node.rbRight : Beachsection);
                while (true) {
                    nodeRbLeft = node.rbLeft;
                    if ((cast node.rbLeft : Beachsection) == null) {
                        break;
                    }
                    nodeRbLeft2 = node.rbLeft;
                    node = (cast node.rbLeft : Beachsection);
                }
                node.rbLeft = successor;
            } else {
                node.rbRight = successor;
            }
            parent = node;
        } else {
            if (this.root != null) {
                node = this.getFirst(this.root);
                successor.rbPrevious = null;
                successor.rbNext = node;
                node.rbPrevious = successor;
                node.rbLeft = successor;
                parent = node;
            } else {
                successor.rbPrevious = successor.rbNext = null;
                this.root = successor;
                parent = null;
            }
        }
        successor.rbLeft = successor.rbRight = null;
        successor.rbParent = parent;
        successor.rbRed = true;
        node = successor;
        while (parent != null) {
            if (!parent.rbRed) {
                break;
            }
            var parentRbParent: RBNode = parent.rbParent;
            grandpa = (cast parent.rbParent : Beachsection);
            if (parent == (cast grandpa.rbLeft : Beachsection)) {
                uncle = (cast grandpa.rbRight : Beachsection);
                if (uncle != null && uncle.rbRed) {
                    parent.rbRed = uncle.rbRed = false;
                    grandpa.rbRed = true;
                    node = grandpa;
                } else {
                    parentRbRight = (cast parent.rbRight : Beachsection);
                    if (node == parentRbRight) {
                        this.rbRotateLeft(parent);
                        node = parent;
                        parentRbParent2 = parent.rbParent;
                        parent = (cast parent.rbParent : Beachsection);
                    }
                    parent.rbRed = false;
                    grandpa.rbRed = true;
                    this.rbRotateRight(grandpa);
                }
            } else {
                uncle = (cast grandpa.rbLeft : Beachsection);
                if (uncle != null && uncle.rbRed) {
                    parent.rbRed = uncle.rbRed = false;
                    grandpa.rbRed = true;
                    node = grandpa;
                } else {
                    parentRbLeft = (cast parent.rbLeft : Beachsection);
                    if (node == parentRbLeft) {
                        this.rbRotateRight(parent);
                        node = parent;
                        parentRbParent3 = parent.rbParent;
                        parent = (cast parent.rbParent : Beachsection);
                    }
                    parent.rbRed = false;
                    grandpa.rbRed = true;
                    this.rbRotateLeft(grandpa);
                }
            }
            parent = (cast node.rbParent : Beachsection);
        }
        this.root.rbRed = false;
    }

    public function rbRemoveNode(node: Beachsection): Void {
        var next: Beachsection;
        var isRed: Bool;
        var sibling: Beachsection;
        var siblingRbLeft: RBNode;
        var siblingRbLeft2: Beachsection;
        var siblingRbRight: RBNode;
        var siblingRbRight2: Beachsection;
        if ((cast node.rbNext : Beachsection) != null) {
            (cast node.rbNext : Beachsection).rbPrevious = (cast node.rbPrevious : Beachsection);
        }
        if ((cast node.rbPrevious : Beachsection) != null) {
            (cast node.rbPrevious : Beachsection).rbNext = (cast node.rbNext : Beachsection);
        }
        node.rbNext = node.rbPrevious = null;
        var parent: Beachsection = (cast node.rbParent : Beachsection);
        var left: Beachsection = (cast node.rbLeft : Beachsection);
        var right: Beachsection = (cast node.rbRight : Beachsection);
        if (left == null) {
            next = right;
        } else {
            if (right == null) {
                next = left;
            } else {
                next = this.getFirst(right);
            }
        }
        if (parent != null) {
            var parentRbLeft: Beachsection = (cast parent.rbLeft : Beachsection);
            if (parentRbLeft == node) {
                parent.rbLeft = next;
            } else {
                parent.rbRight = next;
            }
        } else {
            this.root = next;
        }
        if (left != null && right != null) {
            isRed = next.rbRed;
            next.rbRed = node.rbRed;
            next.rbLeft = left;
            left.rbParent = next;
            if (next != right) {
                parent = (cast next.rbParent : Beachsection);
                next.rbParent = (cast node.rbParent : Beachsection);
                node = (cast next.rbRight : Beachsection);
                parent.rbLeft = node;
                next.rbRight = right;
                right.rbParent = next;
            } else {
                next.rbParent = parent;
                parent = next;
                node = (cast next.rbRight : Beachsection);
            }
        } else {
            isRed = node.rbRed;
            node = next;
        }
        if (node != null) {
            node.rbParent = parent;
        }
        if (isRed) {
            return;
        }
        if (node != null && node.rbRed) {
            node.rbRed = false;
            return;
        }
        while (node != this.root) {
            var parentRbLeft2: RBNode = parent.rbLeft;
            if (node == (cast parent.rbLeft : Beachsection)) {
                var var42: Beachsection = (cast parent.rbRight : Beachsection);
                sibling = var42;
                if (var42.rbRed) {
                    var42.rbRed = false;
                    parent.rbRed = true;
                    this.rbRotateLeft(parent);
                    var42 = (cast parent.rbRight : Beachsection);
                    sibling = var42;
                }
                if ((cast var42.rbLeft : Beachsection) != null && (cast sibling.rbLeft : Beachsection).rbRed || (cast sibling.rbRight : Beachsection) != null && (cast sibling.rbRight : Beachsection).rbRed) {
                    if ((cast sibling.rbRight : Beachsection) == null || !(cast sibling.rbRight : Beachsection).rbRed) {
                        siblingRbLeft = sibling.rbLeft;
                        siblingRbLeft2 = (cast sibling.rbLeft : Beachsection);
                        siblingRbLeft2.rbRed = false;
                        sibling.rbRed = true;
                        this.rbRotateRight(sibling);
                        sibling = (cast parent.rbRight : Beachsection);
                    }
                    sibling.rbRed = parent.rbRed;
                    parent.rbRed = (cast sibling.rbRight : Beachsection).rbRed = false;
                    this.rbRotateLeft(parent);
                    node = this.root;
                    break;
                }
            } else {
                var var73: Beachsection = (cast parent.rbLeft : Beachsection);
                sibling = var73;
                if (var73.rbRed) {
                    var73.rbRed = false;
                    parent.rbRed = true;
                    this.rbRotateRight(parent);
                    var73 = (cast parent.rbLeft : Beachsection);
                    sibling = var73;
                }
                if ((cast var73.rbLeft : Beachsection) != null && (cast sibling.rbLeft : Beachsection).rbRed || (cast sibling.rbRight : Beachsection) != null && (cast sibling.rbRight : Beachsection).rbRed) {
                    if ((cast sibling.rbLeft : Beachsection) == null || !(cast sibling.rbLeft : Beachsection).rbRed) {
                        siblingRbRight = sibling.rbRight;
                        siblingRbRight2 = (cast sibling.rbRight : Beachsection);
                        siblingRbRight2.rbRed = false;
                        sibling.rbRed = true;
                        this.rbRotateLeft(sibling);
                        sibling = (cast parent.rbLeft : Beachsection);
                    }
                    sibling.rbRed = parent.rbRed;
                    parent.rbRed = (cast sibling.rbLeft : Beachsection).rbRed = false;
                    this.rbRotateRight(parent);
                    node = this.root;
                    break;
                }
            }
            sibling.rbRed = true;
            node = parent;
            var parentRbParent: RBNode = parent.rbParent;
            var parentRbParent2: Beachsection = (cast parent.rbParent : Beachsection);
            parent = parentRbParent2;
            if (node.rbRed) {
                break;
            }
        }
        if (node != null) {
            node.rbRed = false;
        }
    }

    public function rbRotateLeft(node: Beachsection): Void {
        var q: Beachsection = (cast node.rbRight : Beachsection);
        var parent: Beachsection = (cast node.rbParent : Beachsection);
        if (parent != null) {
            var parentRbLeft: Beachsection = (cast parent.rbLeft : Beachsection);
            if (parentRbLeft == node) {
                parent.rbLeft = q;
            } else {
                parent.rbRight = q;
            }
        } else {
            this.root = q;
        }
        q.rbParent = parent;
        node.rbParent = q;
        node.rbRight = (cast q.rbLeft : Beachsection);
        if ((cast node.rbRight : Beachsection) != null) {
            (cast node.rbRight : Beachsection).rbParent = node;
        }
        q.rbLeft = node;
    }

    public function rbRotateRight(node: Beachsection): Void {
        var q: Beachsection = (cast node.rbLeft : Beachsection);
        var parent: Beachsection = (cast node.rbParent : Beachsection);
        if (parent != null) {
            var parentRbLeft: Beachsection = (cast parent.rbLeft : Beachsection);
            if (parentRbLeft == node) {
                parent.rbLeft = q;
            } else {
                parent.rbRight = q;
            }
        } else {
            this.root = q;
        }
        q.rbParent = parent;
        node.rbParent = q;
        node.rbLeft = (cast q.rbRight : Beachsection);
        if ((cast node.rbLeft : Beachsection) != null) {
            (cast node.rbLeft : Beachsection).rbParent = node;
        }
        q.rbRight = node;
    }

    public function getFirst(node: Beachsection): Beachsection {
        while (true) {
            var nodeRbLeft: RBNode = node.rbLeft;
            if ((cast node.rbLeft : Beachsection) == null) {
                break;
            }
            var nodeRbLeft2: RBNode = node.rbLeft;
            node = (cast node.rbLeft : Beachsection);
        }
        return node;
    }
}

private class RBTree_h2d_col__Voronoi_CircleEvent {
    public var root: CircleEvent;

    public function new() {
        this.root = null;
    }

    public function rbInsertSuccessor(node: CircleEvent, successor: CircleEvent): Void {
        var nodeRbLeft: RBNode;
        var nodeRbLeft2: RBNode;
        var parent: CircleEvent;
        var grandpa: CircleEvent;
        var uncle: CircleEvent;
        var parentRbRight: CircleEvent;
        var parentRbParent2: RBNode;
        var parentRbLeft: CircleEvent;
        var parentRbParent3: RBNode;
        if (node != null) {
            successor.rbPrevious = node;
            successor.rbNext = (cast node.rbNext : CircleEvent);
            if ((cast node.rbNext : CircleEvent) != null) {
                (cast node.rbNext : CircleEvent).rbPrevious = successor;
            }
            node.rbNext = successor;
            if ((cast node.rbRight : CircleEvent) != null) {
                node = (cast node.rbRight : CircleEvent);
                while (true) {
                    nodeRbLeft = node.rbLeft;
                    if ((cast node.rbLeft : CircleEvent) == null) {
                        break;
                    }
                    nodeRbLeft2 = node.rbLeft;
                    node = (cast node.rbLeft : CircleEvent);
                }
                node.rbLeft = successor;
            } else {
                node.rbRight = successor;
            }
            parent = node;
        } else {
            if (this.root != null) {
                node = this.getFirst(this.root);
                successor.rbPrevious = null;
                successor.rbNext = node;
                node.rbPrevious = successor;
                node.rbLeft = successor;
                parent = node;
            } else {
                successor.rbPrevious = successor.rbNext = null;
                this.root = successor;
                parent = null;
            }
        }
        successor.rbLeft = successor.rbRight = null;
        successor.rbParent = parent;
        successor.rbRed = true;
        node = successor;
        while (parent != null) {
            if (!parent.rbRed) {
                break;
            }
            var parentRbParent: RBNode = parent.rbParent;
            grandpa = (cast parent.rbParent : CircleEvent);
            if (parent == (cast grandpa.rbLeft : CircleEvent)) {
                uncle = (cast grandpa.rbRight : CircleEvent);
                if (uncle != null && uncle.rbRed) {
                    parent.rbRed = uncle.rbRed = false;
                    grandpa.rbRed = true;
                    node = grandpa;
                } else {
                    parentRbRight = (cast parent.rbRight : CircleEvent);
                    if (node == parentRbRight) {
                        this.rbRotateLeft(parent);
                        node = parent;
                        parentRbParent2 = parent.rbParent;
                        parent = (cast parent.rbParent : CircleEvent);
                    }
                    parent.rbRed = false;
                    grandpa.rbRed = true;
                    this.rbRotateRight(grandpa);
                }
            } else {
                uncle = (cast grandpa.rbLeft : CircleEvent);
                if (uncle != null && uncle.rbRed) {
                    parent.rbRed = uncle.rbRed = false;
                    grandpa.rbRed = true;
                    node = grandpa;
                } else {
                    parentRbLeft = (cast parent.rbLeft : CircleEvent);
                    if (node == parentRbLeft) {
                        this.rbRotateRight(parent);
                        node = parent;
                        parentRbParent3 = parent.rbParent;
                        parent = (cast parent.rbParent : CircleEvent);
                    }
                    parent.rbRed = false;
                    grandpa.rbRed = true;
                    this.rbRotateLeft(grandpa);
                }
            }
            parent = (cast node.rbParent : CircleEvent);
        }
        this.root.rbRed = false;
    }

    public function rbRemoveNode(node: CircleEvent): Void {
        var next: CircleEvent;
        var isRed: Bool;
        var sibling: CircleEvent;
        var siblingRbLeft: RBNode;
        var siblingRbLeft2: CircleEvent;
        var siblingRbRight: RBNode;
        var siblingRbRight2: CircleEvent;
        if ((cast node.rbNext : CircleEvent) != null) {
            (cast node.rbNext : CircleEvent).rbPrevious = (cast node.rbPrevious : CircleEvent);
        }
        if ((cast node.rbPrevious : CircleEvent) != null) {
            (cast node.rbPrevious : CircleEvent).rbNext = (cast node.rbNext : CircleEvent);
        }
        node.rbNext = node.rbPrevious = null;
        var parent: CircleEvent = (cast node.rbParent : CircleEvent);
        var left: CircleEvent = (cast node.rbLeft : CircleEvent);
        var right: CircleEvent = (cast node.rbRight : CircleEvent);
        if (left == null) {
            next = right;
        } else {
            if (right == null) {
                next = left;
            } else {
                next = this.getFirst(right);
            }
        }
        if (parent != null) {
            var parentRbLeft: CircleEvent = (cast parent.rbLeft : CircleEvent);
            if (parentRbLeft == node) {
                parent.rbLeft = next;
            } else {
                parent.rbRight = next;
            }
        } else {
            this.root = next;
        }
        if (left != null && right != null) {
            isRed = next.rbRed;
            next.rbRed = node.rbRed;
            next.rbLeft = left;
            left.rbParent = next;
            if (next != right) {
                parent = (cast next.rbParent : CircleEvent);
                next.rbParent = (cast node.rbParent : CircleEvent);
                node = (cast next.rbRight : CircleEvent);
                parent.rbLeft = node;
                next.rbRight = right;
                right.rbParent = next;
            } else {
                next.rbParent = parent;
                parent = next;
                node = (cast next.rbRight : CircleEvent);
            }
        } else {
            isRed = node.rbRed;
            node = next;
        }
        if (node != null) {
            node.rbParent = parent;
        }
        if (isRed) {
            return;
        }
        if (node != null && node.rbRed) {
            node.rbRed = false;
            return;
        }
        while (node != this.root) {
            var parentRbLeft2: RBNode = parent.rbLeft;
            if (node == (cast parent.rbLeft : CircleEvent)) {
                var var42: CircleEvent = (cast parent.rbRight : CircleEvent);
                sibling = var42;
                if (var42.rbRed) {
                    var42.rbRed = false;
                    parent.rbRed = true;
                    this.rbRotateLeft(parent);
                    var42 = (cast parent.rbRight : CircleEvent);
                    sibling = var42;
                }
                if ((cast var42.rbLeft : CircleEvent) != null && (cast sibling.rbLeft : CircleEvent).rbRed || (cast sibling.rbRight : CircleEvent) != null && (cast sibling.rbRight : CircleEvent).rbRed) {
                    if ((cast sibling.rbRight : CircleEvent) == null || !(cast sibling.rbRight : CircleEvent).rbRed) {
                        siblingRbLeft = sibling.rbLeft;
                        siblingRbLeft2 = (cast sibling.rbLeft : CircleEvent);
                        siblingRbLeft2.rbRed = false;
                        sibling.rbRed = true;
                        this.rbRotateRight(sibling);
                        sibling = (cast parent.rbRight : CircleEvent);
                    }
                    sibling.rbRed = parent.rbRed;
                    parent.rbRed = (cast sibling.rbRight : CircleEvent).rbRed = false;
                    this.rbRotateLeft(parent);
                    node = this.root;
                    break;
                }
            } else {
                var var73: CircleEvent = (cast parent.rbLeft : CircleEvent);
                sibling = var73;
                if (var73.rbRed) {
                    var73.rbRed = false;
                    parent.rbRed = true;
                    this.rbRotateRight(parent);
                    var73 = (cast parent.rbLeft : CircleEvent);
                    sibling = var73;
                }
                if ((cast var73.rbLeft : CircleEvent) != null && (cast sibling.rbLeft : CircleEvent).rbRed || (cast sibling.rbRight : CircleEvent) != null && (cast sibling.rbRight : CircleEvent).rbRed) {
                    if ((cast sibling.rbLeft : CircleEvent) == null || !(cast sibling.rbLeft : CircleEvent).rbRed) {
                        siblingRbRight = sibling.rbRight;
                        siblingRbRight2 = (cast sibling.rbRight : CircleEvent);
                        siblingRbRight2.rbRed = false;
                        sibling.rbRed = true;
                        this.rbRotateLeft(sibling);
                        sibling = (cast parent.rbLeft : CircleEvent);
                    }
                    sibling.rbRed = parent.rbRed;
                    parent.rbRed = (cast sibling.rbLeft : CircleEvent).rbRed = false;
                    this.rbRotateRight(parent);
                    node = this.root;
                    break;
                }
            }
            sibling.rbRed = true;
            node = parent;
            var parentRbParent: RBNode = parent.rbParent;
            var parentRbParent2: CircleEvent = (cast parent.rbParent : CircleEvent);
            parent = parentRbParent2;
            if (node.rbRed) {
                break;
            }
        }
        if (node != null) {
            node.rbRed = false;
        }
    }

    public function rbRotateLeft(node: CircleEvent): Void {
        var q: CircleEvent = (cast node.rbRight : CircleEvent);
        var parent: CircleEvent = (cast node.rbParent : CircleEvent);
        if (parent != null) {
            var parentRbLeft: CircleEvent = (cast parent.rbLeft : CircleEvent);
            if (parentRbLeft == node) {
                parent.rbLeft = q;
            } else {
                parent.rbRight = q;
            }
        } else {
            this.root = q;
        }
        q.rbParent = parent;
        node.rbParent = q;
        node.rbRight = (cast q.rbLeft : CircleEvent);
        if ((cast node.rbRight : CircleEvent) != null) {
            (cast node.rbRight : CircleEvent).rbParent = node;
        }
        q.rbLeft = node;
    }

    public function rbRotateRight(node: CircleEvent): Void {
        var q: CircleEvent = (cast node.rbLeft : CircleEvent);
        var parent: CircleEvent = (cast node.rbParent : CircleEvent);
        if (parent != null) {
            var parentRbLeft: CircleEvent = (cast parent.rbLeft : CircleEvent);
            if (parentRbLeft == node) {
                parent.rbLeft = q;
            } else {
                parent.rbRight = q;
            }
        } else {
            this.root = q;
        }
        q.rbParent = parent;
        node.rbParent = q;
        node.rbLeft = (cast q.rbRight : CircleEvent);
        if ((cast node.rbLeft : CircleEvent) != null) {
            (cast node.rbLeft : CircleEvent).rbParent = node;
        }
        q.rbRight = node;
    }

    public function getFirst(node: CircleEvent): CircleEvent {
        while (true) {
            var nodeRbLeft: RBNode = node.rbLeft;
            if ((cast node.rbLeft : CircleEvent) == null) {
                break;
            }
            var nodeRbLeft2: RBNode = node.rbLeft;
            node = (cast node.rbLeft : CircleEvent);
        }
        return node;
    }
}

class Cell {
    public var id: Int;
    public var point: h2d.col.Point;
    public var halfedges: Array<h2d.col.Voronoi.Halfedge>;
    public var closeMe: Bool;

    public function new(id: Int, point: h2d.col.Point) {
        this.id = id;
        this.point = point;
        this.halfedges = ([] : Array<h2d.col.Voronoi.Halfedge>);
        this.closeMe = false;
    }

    public static function sortByAngle(a: h2d.col.Voronoi.Halfedge, b: h2d.col.Voronoi.Halfedge): Int {
        if (a.angle < b.angle) {
            return 1;
        }
        return (b.angle < a.angle ? -1 : 0);
    }

    public function prepare(): Int {
        var edge: h2d.col.Voronoi.Edge;
        var var14: ((Dynamic, Dynamic) -> Int);
        var halfedges: Array<h2d.col.Voronoi.Halfedge> = cast this.halfedges;
        var iHalfedge: Int = halfedges.length;
        while (iHalfedge != 0) {
            iHalfedge--;
            edge = halfedges[iHalfedge].edge;
            if (edge.vb != null && edge.va != null) {
                continue;
            }
            halfedges.splice(iHalfedge, 1);
        }
        if (h2d.col.Voronoi.Cell.sortByAngle == null) {
            var14 = null;
        } else {
            var14 = h2d.col.Voronoi.Cell.sortByAngle;
        }
        halfedges.sort(var14);
        return halfedges.length;
    }

    public function getBbox(): { var height: Float; var width: Float; var x: Float; var y: Float; } {
        var v: h2d.col.Point;
        var vx: Float;
        var vy: Float;
        var halfedges: Array<h2d.col.Voronoi.Halfedge> = cast this.halfedges;
        var iHalfedge: Int = halfedges.length;
        var xmin: Float = Math.POSITIVE_INFINITY;
        var ymin: Float = Math.POSITIVE_INFINITY;
        var xmax: Float = Math.NEGATIVE_INFINITY;
        var ymax: Float = Math.NEGATIVE_INFINITY;
        while (iHalfedge != 0) {
            iHalfedge--;
            var var10: h2d.col.Voronoi.Halfedge = halfedges[iHalfedge];
            if (var10.edge.lPoint == var10.point) {
                v = var10.edge.va;
            } else {
                v = var10.edge.vb;
            }
            vx = v.x;
            vy = v.y;
            if (vx < xmin) {
                xmin = vx;
            }
            if (vy < ymin) {
                ymin = vy;
            }
            if (xmax < vx) {
                xmax = vx;
            }
            if (ymax < vy) {
                ymax = vy;
            }
        }
        return { x: xmin, y: ymin, width: xmax - xmin, height: ymax - ymin };
    }

    public function pointIntersection(x: Float, y: Float): Int {
        var var21: h2d.col.Point;
        var var26: h2d.col.Point;
        var r: Float;
        var halfedges: Array<h2d.col.Voronoi.Halfedge> = cast this.halfedges;
        var iHalfedge: Int = halfedges.length;
        while (iHalfedge != 0) {
            iHalfedge--;
            var halfedge: h2d.col.Voronoi.Halfedge = halfedges[iHalfedge];
            if (halfedge.edge.lPoint == halfedge.point) {
                var21 = halfedge.edge.va;
            } else {
                var21 = halfedge.edge.vb;
            }
            var p0: h2d.col.Point = var21;
            if (halfedge.edge.lPoint == halfedge.point) {
                var26 = halfedge.edge.vb;
            } else {
                var26 = halfedge.edge.va;
            }
            var p1: h2d.col.Point = var26;
            var p0Y: Float = p0.y;
            var var15: Float = y - p0.y;
            var p0X: Float = p0.x;
            var var30: Float = var15 * (p1.x - p0.x);
            var p0X2: Float = p0.x;
            var var32: Float = x - p0.x;
            var p0Y2: Float = p0.y;
            r = var30 - var32 * (p1.y - p0.y);
            if (r == 0.0) {
                return 0;
            }
            if (r > 0.0) {
                return -1;
            }
        }
        return 1;
    }
}

class Edge {
    public var id: Int;
    public var lPoint: h2d.col.Point;
    public var rPoint: h2d.col.Point;
    public var lCell: h2d.col.Voronoi.Cell;
    public var rCell: h2d.col.Voronoi.Cell;
    public var va: h2d.col.Point;
    public var vb: h2d.col.Point;

    public function new(lPoint: h2d.col.Point, rPoint: h2d.col.Point) {
        this.lPoint = lPoint;
        this.rPoint = rPoint;
        this.va = this.vb = null;
    }
}

class Halfedge {
    public var point: h2d.col.Point;
    public var edge: h2d.col.Voronoi.Edge;
    public var angle: Float;

    public function new(edge: h2d.col.Voronoi.Edge, lPoint: h2d.col.Point, rPoint: h2d.col.Point) {
        var var21: Float;
        this.point = lPoint;
        this.edge = edge;
        if (rPoint != null) {
            this.angle = Math.atan2(rPoint.y - lPoint.y, rPoint.x - lPoint.x);
        } else {
            var va: h2d.col.Point = edge.va;
            var vb: h2d.col.Point = edge.vb;
            if (edge.lPoint == lPoint) {
                var21 = Math.atan2(vb.x - va.x, va.y - vb.y);
            } else {
                var21 = Math.atan2(va.x - vb.x, vb.y - va.y);
            }
            this.angle = var21;
        }
    }
}

class Diagram {
    public var cells: Array<h2d.col.Voronoi.Cell>;
    public var points: Array<h2d.col.Point>;
    public var edges: Array<h2d.col.Voronoi.Edge>;
    public var execTime: Float;

    public function new() {
    }
}

private class Beachsection extends RBNode {
    public var point: h2d.col.Point;
    public var edge: h2d.col.Voronoi.Edge;
    public var circleEvent: CircleEvent;

    public function new() {
    }
}

private class CircleEvent extends RBNode {
    public var point: h2d.col.Point;
    public var arc: Beachsection;
    public var x: Float;
    public var y: Float;
    public var ycenter: Float;

    public function new() {
    }
}

private class RBNode {
    public var rbRed: Bool;
    public var rbLeft: RBNode;
    public var rbRight: RBNode;
    public var rbParent: RBNode;
    public var rbNext: RBNode;
    public var rbPrevious: RBNode;
}
