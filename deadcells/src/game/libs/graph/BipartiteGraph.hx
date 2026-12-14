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

    public function maximumMatching(): Array<Dynamic> {
        var adj2: Array<Array<Int>>;
        var var17: Array<Int>;
        var eU: Int;
        var var139: Int;
        var edge: Edge;
        var n2: Int = this.n;
        var var3: Array<Int> = ([] : Array<Int>);
        if (n2 > 0) {
            var3[n2 - 1] = cast(null, Int);
        }
        this._dist = var3;
        var n4: Int = this.n;
        var var10: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (n4 > 0) {
            var10[n4 - 1] = cast null;
        }
        this.adj = var10;
        var n5: Int = this.n;
        var var50: Array<Int> = ([] : Array<Int>);
        if (n5 > 0) {
            var50[n5 - 1] = cast(null, Int);
        }
        this.pairU = var50;
        var m2: Int = this.m;
        var var15: Array<Int> = ([] : Array<Int>);
        if (m2 > 0) {
            var15[m2 - 1] = cast(null, Int);
        }
        this.pairV = var15;
        var n6: Int = this.n;
        for (u1 in 0...n6) {
            adj2 = cast this.adj;
            var17 = ([] : Array<Int>);
            adj2[u1] = var17;
            this.pairU[u1] = libs.graph.BipartiteGraph.NIL;
            this._dist[u1] = libs.graph.BipartiteGraph.INF;
        }
        var m3: Int = this.m;
        for (v in 0...m3) {
            this.pairV[v] = libs.graph.BipartiteGraph.NIL;
        }
        for (e in this.edges) {
            eU = e.u;
            this.adj[e.u].push(e.v);
        }
        var nmatches: Int = 0;
        while (this.bfs()) {
            var n7: Int = this.n;
            for (u in 0...n7) {
                if (this.pairU[u] < 0 && this.dfs(u)) {
                    nmatches++;
                }
            }
        }
        var var125: Array<Edge> = ([] : Array<Edge>);
        if (nmatches > 0) {
            var125[nmatches - 1] = cast null;
        }
        var result: Array<Edge> = var125;
        var index: Int = 0;
        var n3: Int = this.n;
        for (u in 0...n3) {
            if (this.pairU[u] < 0) {
                continue;
            }
            var139 = index;
            index++;
            edge = new Edge(u, this.pairU[u]);
            result[var139] = edge;
        }
        return result;
    }

    public function minimumVertexCover(): Array<Array<Int>> {
        var var25: Array<Int>;
        var var34: Array<Int>;
        var eU: Int;
        var var181: Int;
        var eU2: Int;
        var eV: Int;
        var matches: Array<Edge> = cast this.maximumMatching();
        var n2: Int = this.n;
        var var4: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (n2 > 0) {
            var4[n2 - 1] = cast null;
        }
        var adjU: Array<Array<Int>> = var4;
        var n3: Int = this.n;
        var var48: Array<Int> = ([] : Array<Int>);
        if (n3 > 0) {
            var48[n3 - 1] = cast(null, Int);
        }
        var matchU: Array<Int> = var48;
        var n4: Int = this.n;
        var var16: Array<Int> = ([] : Array<Int>);
        if (n4 > 0) {
            var16[n4 - 1] = cast(null, Int);
        }
        var matchCount: Array<Int> = var16;
        var n5: Int = this.n;
        var var19: Array<Dynamic> = [];
        if (n5 > 0) {
            var19[n5 - 1] = cast(null, Bool);
        }
        var coverU: Array<Dynamic> = var19;
        var n6: Int = this.n;
        for (u in 0...n6) {
            var25 = ([] : Array<Int>);
            adjU[u] = var25;
            matchU[u] = -1;
            matchCount[u] = 0;
            coverU[u] = false;
        }
        var m2: Int = this.m;
        var var24: Array<Array<Int>> = ([] : Array<Array<Int>>);
        if (m2 > 0) {
            var24[m2 - 1] = cast null;
        }
        var adjV: Array<Array<Int>> = var24;
        var m3: Int = this.m;
        var var115: Array<Int> = ([] : Array<Int>);
        if (m3 > 0) {
            var115[m3 - 1] = cast(null, Int);
        }
        var matchV: Array<Int> = var115;
        var m4: Int = this.m;
        var var30: Array<Dynamic> = [];
        if (m4 > 0) {
            var30[m4 - 1] = cast(null, Bool);
        }
        var coverV: Array<Dynamic> = var30;
        var m5: Int = this.m;
        for (v in 0...m5) {
            var34 = ([] : Array<Int>);
            adjV[v] = var34;
            matchV[v] = -1;
            coverV[v] = false;
        }
        for (m in matches) {
            matchU[m.u] = m.v;
            matchV[m.v] = m.u;
        }
        for (e in this.edges) {
            if (matchU[e.u] == e.v) {
                eU = e.u;
                var181 = matchCount[eU];
                matchCount[eU] = var181 + 1;
                if (var181 == 0) {
                    continue;
                }
            }
            eU2 = e.u;
            adjU[e.u].push(e.v);
            eV = e.v;
            adjV[e.v].push(e.u);
        }
        var left: Array<Int> = new Array<Int>();
        var right: Array<Int> = new Array<Int>();
        var n7: Int = this.n;
        for (i in 0...n7) {
            this.walk(right, i, adjU, matchU, coverU, matchV, coverV);
        }
        var m6: Int = this.m;
        for (i in 0...m6) {
            this.walk(left, i, adjV, matchV, coverV, matchU, coverU);
        }
        var n8: Int = this.n;
        for (u in 0...n8) {
            if (!coverU[u] && matchU[u] != libs.graph.BipartiteGraph.NIL) {
                coverU[u] = true;
                coverV[matchU[u]] = true;
                left.push(u);
            }
        }
        return [left, right];
    }

    public function maximumIndependentSet(): Array<Array<Int>> {
        var cover: Array<Array<Int>> = this.minimumVertexCover();
        var var2: Array<Int> = ([] : Array<Int>);
        var n2: Int = this.n;
        for (i in 0...n2) {
            var2.push(i);
        }
        var left: Array<Int> = var2;
        var var9: Array<Int> = ([] : Array<Int>);
        var m2: Int = this.m;
        for (i in 0...m2) {
            var9.push(i);
        }
        var right: Array<Int> = var9;
        var i: Int = 0;
        for (i_it in cover[0]) {
            i = i_it;
            left.remove(i);
        }
        for (i in cover[1]) {
            right.remove(i);
        }
        return [left, right];
    }

    public function bfs(): Bool {
        var var37: Int;
        var var6: Int;
        var var65: Int;
        var var81: Int;
        var var86: Int;
        var var96: Int;
        var var100: Int;
        var var18: Int;
        var var107: Int;
        var var121: Int;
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
                var37 = libs.graph.BipartiteGraph.INF;
                if (u < 0) {
                    this._maxDist = var37;
                } else {
                    this._dist[u] = var37;
                }
            }
        }
        var var44: Int = libs.graph.BipartiteGraph.NIL;
        var var46: Int = libs.graph.BipartiteGraph.INF;
        if (var44 < 0) {
            this._maxDist = var46;
        } else {
            this._dist[var44] = var46;
        }
        while (queue.length > 0) {
            var u1: Null<Int> = queue.shift();
            var var55: Int = cast(u1, Int);
            var var57: Int = libs.graph.BipartiteGraph.NIL;
            if (var55 < 0) {
                var6 = this._maxDist;
            } else {
                var6 = this._dist[var55];
            }
            if (var57 < 0) {
                var65 = this._maxDist;
            } else {
                var65 = this._dist[var57];
            }
            if (var6 >= var65) {
                continue;
            }
            for (v in (cast this.adj[cast(u1, Int)] : Array<Int>)) {
                var81 = this.pairV[v];
                if (var81 < 0) {
                    var86 = this._maxDist;
                } else {
                    var86 = this._dist[var81];
                }
                if (var86 == libs.graph.BipartiteGraph.INF) {
                    var96 = this.pairV[v];
                    var100 = cast(u1, Int);
                    if (var100 < 0) {
                        var18 = this._maxDist;
                    } else {
                        var18 = this._dist[var100];
                    }
                    var107 = var18 + 1;
                    if (var96 < 0) {
                        this._maxDist = var107;
                    } else {
                        this._dist[var96] = var107;
                    }
                    queue.push(this.pairV[v]);
                }
            }
        }
        var var119: Int = libs.graph.BipartiteGraph.NIL;
        if (var119 < 0) {
            var121 = this._maxDist;
        } else {
            var121 = this._dist[var119];
        }
        return var121 != libs.graph.BipartiteGraph.INF;
    }

    public function dfs(u: Int): Bool {
        var var21: Int;
        var var25: Int;
        var var31: Int;
        if (u < 0) {
            return true;
        }
        for (v in (cast this.adj[u] : Array<Int>)) {
            var21 = this.pairV[v];
            if (var21 < 0) {
                var25 = this._maxDist;
            } else {
                var25 = this._dist[var21];
            }
            if (u < 0) {
                var31 = this._maxDist;
            } else {
                var31 = this._dist[u];
            }
            if (var25 != var31 + 1) {
                continue;
            }
            if (this.dfs(this.pairV[v])) {
                this.pairV[v] = u;
                this.pairU[u] = v;
                return true;
            }
        }
        var var57: Int = libs.graph.BipartiteGraph.INF;
        if (u < 0) {
            this._maxDist = var57;
        } else {
            this._dist[u] = var57;
        }
        return false;
    }

    public function walk(list: Array<Int>, v: Int, adjL: Array<Array<Int>>, matchL: Array<Int>, coverL: Array<Dynamic>, matchR: Array<Int>, coverR: Array<Dynamic>): Void {
        var adj: Array<Int>;
        var next: Int;
        var adjLength: Int;
        var u: Int;
        if (!coverL[v] && matchL[v] < 0) {
            while (v >= 0) {
                coverL[v] = true;
                adj = adjL[v];
                next = -1;
                adjLength = adj.length;
                for (i in 0...adjLength) {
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
