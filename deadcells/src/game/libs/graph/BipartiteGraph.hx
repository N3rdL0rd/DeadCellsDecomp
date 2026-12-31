// This file has been completely decompiled.
package libs.graph;

class BipartiteGraph {
    public static var INF: Int = 268435456;
    public static var NIL: Int = -1;

    public var n: Int;
    public var m: Int;
    public var edges: Array<Edge>;
    public var pairU: Array<Int>;
    public var pairV: Array<Int>;
    public var adj: Array<Array<Int>>;
    public var _dist: Array<Int>;
    public var _maxDist: Int;

    public function new(n: Int, m: Int) {
        this.reset(n, m);
        if (m < n) {
            throw "n should be <= m";
        }
    }

    public function reset(n: Int, m: Int): Void {
        this.n = n;
        this.m = m;
        this.edges = ([] : Array<Edge>);
    }

    public function addEdge(u: Int, v: Int): Void {
        this.edges.push(new Edge(u, v));
    }

    public function maximumMatching(): Array<Edge> {
        var n2: Int = this.n;
        var dist: Array<Int> = ([] : Array<Int>);
        if (n2 > 0) {
            dist[n2 - 1] = cast(null, Int);
        }
        this._dist = dist;
        var n4: Int = this.n;
        var adj: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (n4 > 0) {
            adj[n4 - 1] = cast null;
        }
        this.adj = adj;
        var n5: Int = this.n;
        var pairU: Array<Int> = ([] : Array<Int>);
        if (n5 > 0) {
            pairU[n5 - 1] = cast(null, Int);
        }
        this.pairU = pairU;
        var m2: Int = this.m;
        var pairV: Array<Int> = ([] : Array<Int>);
        if (m2 > 0) {
            pairV[m2 - 1] = cast(null, Int);
        }
        this.pairV = pairV;
        for (u in 0...this.n) {
            this.adj[u] = ([] : Array<Int>);
            this.pairU[u] = libs.graph.BipartiteGraph.NIL;
            this._dist[u] = libs.graph.BipartiteGraph.INF;
        }
        for (v in 0...this.m) {
            this.pairV[v] = libs.graph.BipartiteGraph.NIL;
        }
        for (e in this.edges) {
            this.adj[e.u].push(e.v);
        }
        var nmatches: Int = 0;
        while (this.bfs()) {
            for (u in 0...this.n) {
                if (this.pairU[u] < 0 && this.dfs(u)) {
                    nmatches++;
                }
            }
        }
        var edges: Array<Edge> = ([] : Array<Edge>);
        if (nmatches > 0) {
            edges[nmatches - 1] = cast null;
        }
        var result: Array<Edge> = edges;
        var index: Int = 0;
        for (u in 0...this.n) {
            if (this.pairU[u] < 0) {
                continue;
            }
            result[index++] = new Edge(u, this.pairU[u]);
        }
        return result;
    }

    public function minimumVertexCover(): Array<Array<Int>> {
        var matches: Array<Edge> = this.maximumMatching();
        var n2: Int = this.n;
        var lists: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (n2 > 0) {
            lists[n2 - 1] = cast null;
        }
        var adjU: Array<Array<Int>> = lists;
        var n3: Int = this.n;
        var matchU2: Array<Int> = ([] : Array<Int>);
        if (n3 > 0) {
            matchU2[n3 - 1] = cast(null, Int);
        }
        var matchU: Array<Int> = matchU2;
        var n4: Int = this.n;
        var matchCount2: Array<Int> = ([] : Array<Int>);
        if (n4 > 0) {
            matchCount2[n4 - 1] = cast(null, Int);
        }
        var matchCount: Array<Int> = matchCount2;
        var n5: Int = this.n;
        var coverU2: Array<Bool> = [];
        if (n5 > 0) {
            coverU2[n5 - 1] = cast(null, Bool);
        }
        var coverU: Array<Bool> = coverU2;
        for (u in 0...this.n) {
            adjU[u] = ([] : Array<Int>);
            matchU[u] = -1;
            matchCount[u] = 0;
            coverU[u] = false;
        }
        var m2: Int = this.m;
        var lists2: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (m2 > 0) {
            lists2[m2 - 1] = cast null;
        }
        var adjV: Array<Array<Int>> = lists2;
        var m3: Int = this.m;
        var matchV2: Array<Int> = ([] : Array<Int>);
        if (m3 > 0) {
            matchV2[m3 - 1] = cast(null, Int);
        }
        var matchV: Array<Int> = matchV2;
        var m4: Int = this.m;
        var coverV2: Array<Bool> = [];
        if (m4 > 0) {
            coverV2[m4 - 1] = cast(null, Bool);
        }
        var coverV: Array<Bool> = coverV2;
        for (v in 0...this.m) {
            adjV[v] = ([] : Array<Int>);
            matchV[v] = -1;
            coverV[v] = false;
        }
        for (m in matches) {
            matchU[m.u] = m.v;
            matchV[m.v] = m.u;
        }
        for (e in this.edges) {
            if (matchU[e.u] == e.v) {
                var eU: Int;
                eU = e.u;
                var matchCount2: Int;
                matchCount2 = matchCount[eU];
                matchCount[eU] = matchCount2 + 1;
                if (matchCount2 == 0) {
                    continue;
                }
            }
            adjU[e.u].push(e.v);
            adjV[e.v].push(e.u);
        }
        var left: Array<Int> = new Array<Int>();
        var right: Array<Int> = new Array<Int>();
        for (i in 0...this.n) {
            this.walk(right, i, adjU, matchU, coverU, matchV, coverV);
        }
        for (i in 0...this.m) {
            this.walk(left, i, adjV, matchV, coverV, matchU, coverU);
        }
        for (u in 0...this.n) {
            if (!coverU[u] && matchU[u] != libs.graph.BipartiteGraph.NIL) {
                var covered = true;
                coverU[u] = covered;
                coverV[matchU[u]] = covered;
                left.push(u);
            }
        }
        return [left, right];
    }

    public function maximumIndependentSet(): Array<Array<Int>> {
        var cover: Array<Array<Int>> = this.minimumVertexCover();
        var left2: Array<Int> = ([] : Array<Int>);
        var n2: Int = this.n;
        for (i in 0...n2) {
            left2.push(i);
        }
        var left: Array<Int> = left2;
        var right2: Array<Int> = ([] : Array<Int>);
        var m2: Int = this.m;
        for (i in 0...m2) {
            right2.push(i);
        }
        var right: Array<Int> = right2;
        var i: Int = 0;
        for (i2 in cover[0]) {
            i = i2;
            left.remove(i);
        }
        for (i in cover[1]) {
            right.remove(i);
        }
        return [left, right];
    }

    public function bfs(): Bool {
        var queue: Array<Int> = new Array<Int>();
        var pairULength: Int = this.pairU.length;
        for (u in 0...pairULength) {
            if (this.pairU[u] == libs.graph.BipartiteGraph.NIL) {
                if (u < 0) {
                    this._maxDist = 0;
                } else {
                    this._dist[u] = 0;
                }
                queue.push(u);
            } else {
                var inf: Int;
                inf = libs.graph.BipartiteGraph.INF;
                if (u < 0) {
                    this._maxDist = inf;
                } else {
                    this._dist[u] = inf;
                }
            }
        }
        var nil: Int = libs.graph.BipartiteGraph.NIL;
        var inf2: Int = libs.graph.BipartiteGraph.INF;
        if (nil < 0) {
            this._maxDist = inf2;
        } else {
            this._dist[nil] = inf2;
        }
        while (queue.length > 0) {
            var u: Null<Int> = queue.shift();
            var u1_2: Int = cast(u, Int);
            var nil2: Int = libs.graph.BipartiteGraph.NIL;
            var maxDist: Int = (u1_2 < 0 ? this._maxDist : this._dist[u1_2]);
            var maxDist2: Int = (nil2 < 0 ? this._maxDist : this._dist[nil2]);
            if (maxDist >= maxDist2) {
                continue;
            }
            for (v in (cast this.adj[cast(u, Int)] : Array<Int>)) {
                var pairV: Int;
                pairV = this.pairV[v];
                var maxDist3: Int = (pairV < 0 ? this._maxDist : this._dist[pairV]);
                if (maxDist3 == libs.graph.BipartiteGraph.INF) {
                    var pairV2: Int;
                    pairV2 = this.pairV[v];
                    var u1_3: Int;
                    u1_3 = cast(u, Int);
                    var maxDist4: Int = (u1_3 < 0 ? this._maxDist : this._dist[u1_3]);
                    var maxDist5: Int;
                    maxDist5 = maxDist4 + 1;
                    if (pairV2 < 0) {
                        this._maxDist = maxDist5;
                    } else {
                        this._dist[pairV2] = maxDist5;
                    }
                    queue.push(this.pairV[v]);
                }
            }
        }
        var nil3: Int = libs.graph.BipartiteGraph.NIL;
        var maxDist6: Int = (nil3 < 0 ? this._maxDist : this._dist[nil3]);
        return maxDist6 != libs.graph.BipartiteGraph.INF;
    }

    public function dfs(u: Int): Bool {
        if (u < 0) {
            return true;
        }
        for (v in (cast this.adj[u] : Array<Int>)) {
            var pairV: Int = this.pairV[v];
            var maxDist: Int = (pairV < 0 ? this._maxDist : this._dist[pairV]);
            var maxDist2: Int = (u < 0 ? this._maxDist : this._dist[u]);
            if (maxDist != maxDist2 + 1) {
                continue;
            }
            if (this.dfs(this.pairV[v])) {
                this.pairV[v] = u;
                this.pairU[u] = v;
                return true;
            }
        }
        var inf: Int = libs.graph.BipartiteGraph.INF;
        if (u < 0) {
            this._maxDist = inf;
        } else {
            this._dist[u] = inf;
        }
        return false;
    }

    public function walk(list: Array<Int>, v: Int, adjL: Array<Array<Int>>, matchL: Array<Int>, coverL: Array<Bool>, matchR: Array<Int>, coverR: Array<Bool>): Void {
        if (!coverL[v] && matchL[v] < 0) {
            while (v >= 0) {
                coverL[v] = true;
                var adj: Array<Int>;
                adj = adjL[v];
                var next: Int;
                next = -1;
                var adjLength: Int;
                adjLength = adj.length;
                for (i in 0...adjLength) {
                    var u: Int;
                    u = adj[i];
                    if (coverR[u]) {
                        continue;
                    }
                    next = u;
                }
                if (next < 0) {
                    break;
                }
                coverR[next] = true;
                list.push(next);
                v = matchR[next];
            }
            return;
        }
    }
}

@:native("libs.graph._BipartiteGraph.Edge")
class Edge {
    public var u: Int;
    public var v: Int;

    public function new(u: Int, v: Int) {
        this.u = u;
        this.v = v;
    }
}
