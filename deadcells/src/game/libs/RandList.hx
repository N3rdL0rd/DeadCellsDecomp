// This file has been completely decompiled.
package libs;

class RandList {
    public var totalProba: Int;
    public var drawList: Array<{ var proba: Int; var value: Dynamic; }>;
    public var defaultRandom: ((Int) -> Int);

    public function new(rndFunc: ((Int) -> Int), arr: Array<Dynamic>) {
        if (rndFunc != null) {
            this.defaultRandom = rndFunc;
        } else {
            this.defaultRandom = Std.random;
        }
        this.totalProba = 0;
        this.drawList = new Array();
        if (arr != null) {
            this.addArray(arr, null);
        }
    }

    public function clear(): Void {
        this.totalProba = 0;
        this.drawList = ([] : Array<{ var proba: Int; var value: Dynamic; }>);
    }

    public function setProba(v: Dynamic, p: Int): Void {
        for (e in this.drawList) {
            if (e.value == v) {
                this.totalProba -= e.proba;
                e.proba = p;
                this.totalProba += e.proba;
            }
        }
    }

    public function add<T>(elem: T, proba: Null<Int> = 1): libs.RandList {
        if (cast(proba, Int) <= 0) {
            return this;
        }
        for (e in this.drawList) {
            if (e.value == elem) {
                e.proba += cast(proba, Int);
                this.totalProba += cast(proba, Int);
                return this;
            }
        }
        this.drawList.push({ proba: proba, value: elem });
        this.totalProba += cast(proba, Int);
        return this;
    }

    public function addArray(arr: Array<Dynamic>, proba: Null<Int> = 1): Void {
        var length2: Int = arr.length;
        for (i in 0...length2) {
            var e: Dynamic;
            e = arr[i];
            if (this.contains(e)) {
                continue;
            }
            var n: Int;
            n = 1;
            var length3: Int;
            length3 = arr.length;
            for (j in i + 1...length3) {
                if (arr[j] == e) {
                    n++;
                }
            }
            this.add(e, n * cast(proba, Int));
        }
    }

    public function contains(search: Dynamic): Bool {
        for (e in this.drawList) {
            if (e.value == search) {
                return true;
            }
        }
        return false;
    }

    public function remove(search: Dynamic): libs.RandList {
        this.totalProba = 0;
        var i: Int = 0;
        while (i < this.drawList.length) {
            if (this.drawList[i].value == search) {
                this.drawList.splice(i, 1);
            } else {
                this.totalProba += this.drawList[i].proba;
                i++;
            }
        }
        return this;
    }

    public function draw<T>(rndFunc: ((Int) -> Int)): T {
        var n: Int;
        if (rndFunc == null) {
            n = this.defaultRandom(this.totalProba);
        } else {
            n = rndFunc(this.totalProba);
        }
        var accu: Int = 0;
        for (e in this.drawList) {
            if (n < accu + e.proba) {
                return cast e.value;
            }
            accu += e.proba;
        }
        return cast null;
    }

    public function filteredDraw(filter: ((Dynamic) -> Bool), rndFunc: ((Int) -> Int)): Dynamic {
        var var3: Array<{ var proba: Int; var value: Dynamic; }> = ([] : Array<{ var proba: Int; var value: Dynamic; }>);
        for (var10 in this.drawList) {
            if (filter(var10.value)) {
                var3.push(var10);
            }
        }
        var fList: Array<{ var proba: Int; var value: Dynamic; }> = var3;
        var total: Int = 0;
        var e: { var proba: Int; var value: Dynamic; } = null;
        for (e_it in fList) {
            e = e_it;
            total += e.proba;
        }
        var n: Int;
        if (rndFunc == null) {
            n = this.defaultRandom(total);
        } else {
            n = rndFunc(total);
        }
        var accu: Int = 0;
        for (e in fList) {
            if (n < accu + e.proba) {
                return e.value;
            }
            accu += e.proba;
        }
        return null;
    }
}
