package hxd.prefab;

class Prefab {
    public var type: String;
    public var name: String;
    public var parent: hxd.prefab.Prefab;
    public var source: String;
    public var children: Array<hxd.prefab.Prefab>;
    public var enabled: Bool;
    public var props: Dynamic;

    public function new(parent: hxd.prefab.Prefab) {
        this.enabled = true;
        this.set_parent(parent);
        this.children = ([] : Array<hxd.prefab.Prefab>);
    }

    public static function loadRec(v: Dynamic, parent: hxd.prefab.Prefab): hxd.prefab.Prefab {
        var var5: String;
        var pcl1: Class<Dynamic>;
        var var24: String;
        var var26: String;
        var var34: String;
        var libraryRegisteredElements: haxe.ds.StringMap<Dynamic> = hxd.prefab.Library.registeredElements;
        var vType: Dynamic = (v : Dynamic).type;
        if (vType == null) {
            var5 = null;
        } else {
            var5 = Std.string(vType);
        }
        var pcl: { var cl: Class<Dynamic>; } = libraryRegisteredElements.get(var5);
        if (pcl == null) {
            pcl1 = null;
        } else {
            pcl1 = pcl.cl;
        }
        if (pcl1 == null) {
            pcl1 = hxd.prefab.Unknown;
        }
        var p: hxd.prefab.Prefab = (cast Type.createInstance(pcl1, [parent]) : hxd.prefab.Prefab);
        var vType2: Dynamic = (v : Dynamic).type;
        if (vType2 == null) {
            var24 = null;
        } else {
            var24 = Std.string(vType2);
        }
        p.type = var24;
        var vName: Dynamic = (v : Dynamic).name;
        if (vName == null) {
            var26 = null;
        } else {
            var26 = Std.string(vName);
        }
        p.set_name(var26);
        if ((v : Dynamic).enabled != null) {
            p.enabled = cast((v : Dynamic).enabled, Bool);
        }
        p.props = (v : Dynamic).props;
        if ((v : Dynamic).source != null) {
            var vSource: Dynamic = (v : Dynamic).source;
            if (vSource == null) {
                var34 = null;
            } else {
                var34 = Std.string(vSource);
            }
            p.set_source(var34);
        }
        p.load(v);
        var children: Array<Dynamic> = (v : Dynamic).children;
        if (children != null) {
            for (v2 in children) {
                hxd.prefab.Prefab.loadRec(v2, p);
            }
        }
        return p;
    }

    public function set_name(n: String): String {
        this.name = n;
        return n;
    }

    public function set_source(f: String): String {
        this.source = f;
        return f;
    }

    public function set_parent(p: hxd.prefab.Prefab): hxd.prefab.Prefab {
        if (this.parent != null) {
            this.parent.children.remove(this);
        }
        this.parent = p;
        if (this.parent != null) {
            this.parent.children.push(this);
        }
        return p;
    }

    public function iterator(): { function hasNext(): Bool; function next(): hxd.prefab.Prefab; } {
        return this.children.iterator();
    }

    public function load(v: Dynamic): Void {
        throw "Not implemented";
    }

    public function save(): Dynamic {
        throw "Not implemented";
    }

    public function makeInstance(ctx: hxd.prefab.Context): hxd.prefab.Context {
        return ctx;
    }

    public function updateInstance(ctx: hxd.prefab.Context, propName: String): Void {
    }

    public function saveRec(): Dynamic {
        var obj: Dynamic = this.save();
        obj.type = this.type;
        if (!this.enabled) {
            obj.enabled = false;
        }
        if (this.name != null) {
            obj.name = this.name;
        }
        if (this.source != null) {
            obj.source = this.source;
        }
        var childrenLength: Int = this.children.length;
        if (childrenLength > 0) {
            var var8: Array<Dynamic> = [];
            for (s in this.children) {
                var8.push(s.saveRec());
            }
            obj.children = var8;
        }
        if (this.props != null && (obj : Dynamic).props == null) {
            (obj : Dynamic).props = this.props;
        }
        return obj;
    }

    public function reload(p: Dynamic): Void {
        var vName: Dynamic;
        var name: String;
        var prev: hxd.prefab.Prefab;
        this.load(p);
        var childData: Array<Dynamic> = (p : Dynamic).children;
        if (childData == null) {
            var childrenLength: Int = this.children.length;
            if (childrenLength > 0) {
                this.children = ([] : Array<hxd.prefab.Prefab>);
            }
            return;
        }
        var curChild: haxe.ds.StringMap<hxd.prefab.Prefab> = new haxe.ds.StringMap<hxd.prefab.Prefab>();
        for (c in this.children) {
            curChild.set(c.name, c);
        }
        var newchild: Array<hxd.prefab.Prefab> = ([] : Array<hxd.prefab.Prefab>);
        for (v in childData) {
            vName = (v : Dynamic).name;
            if (vName == null) {
                name = null;
            } else {
                name = Std.string(vName);
            }
            prev = curChild.get(name);
            if (prev != null && prev.type == (v : Dynamic).type) {
                curChild.remove(name);
                prev.reload(v);
                newchild.push(prev);
            } else {
                newchild.push(hxd.prefab.Prefab.loadRec(v, this));
            }
        }
        this.children = newchild;
    }

    public function makeInstanceRec(ctx: hxd.prefab.Context): hxd.prefab.Context {
        if (!this.enabled) {
            return ctx;
        }
        if (ctx == null) {
            ctx = new hxd.prefab.Context();
            ctx.init();
        }
        ctx = this.makeInstance(ctx);
        for (c in this.children) {
            c.makeInstanceRec(ctx);
        }
        return ctx;
    }

    public function getCdbModel(p: hxd.prefab.Prefab): cdb.Sheet {
        if (p == null) {
            p = this;
        }
        if (this.parent != null) {
            return this.parent.getCdbModel(p);
        }
        return null;
    }

    public function getPrefabByName(name: String): hxd.prefab.Prefab {
        var p: hxd.prefab.Prefab;
        if (this.name == name) {
            return this;
        }
        for (c in this.children) {
            p = c.getPrefabByName(name);
            if (p != null) {
                return p;
            }
        }
        return null;
    }

    public function getOpt(cl: Class<Dynamic>, name: String): hxd.prefab.Prefab {
        var parts: Array<String>;
        var cval: hxd.prefab.Prefab;
        var p: hxd.prefab.Prefab;
        if (name == null) {
            parts = null;
        } else {
            parts = name.split(".");
        }
        for (c in this.children) {
            if (name == null || c.name == name) {
                cval = c.to(cl);
                if (cval != null) {
                    return cval;
                }
            }
            if (parts != null && parts.length > 1) {
                if (c.name == parts[0]) {
                    parts.shift();
                    return c.getOpt(cl, parts.join("."));
                }
            }
            p = c.getOpt(cl, name);
            if (p != null) {
                return p;
            }
        }
        return null;
    }

    public function get(cl: Class<Dynamic>, name: String): hxd.prefab.Prefab {
        var var5: String;
        var v: hxd.prefab.Prefab = this.getOpt(cl, name);
        if (v == null) {
            if (name == null) {
                var5 = Type.getClassName(cl);
            } else {
                if (cl == null) {
                    var5 = name;
                } else {
                    var5 = name + "(" + Type.getClassName(cl) + ")";
                }
            }
            throw "Missing prefab " + var5;
        }
        return v;
    }

    public function getAll(cl: Class<Dynamic>, arr: Array<Dynamic>): Array<Dynamic> {
        return (cast (this.findAll((p) -> p.to(cl), cast null)));
    }

    public function findAll<T>(f: ((hxd.prefab.Prefab) -> Dynamic), arr: Array<T>): Array<Dynamic> {
        var v: Dynamic;
        if (arr == null) {
            arr = [];
        }
        for (c in this.children) {
            v = f(c);
            if (v != null) {
                arr.push(v);
            }
            c.findAll(f, arr);
        }
        return arr;
    }

    public function flatten(cl: Class<Dynamic>, arr: Array<hxd.prefab.Prefab>): Array<hxd.prefab.Prefab> {
        if (arr == null) {
            arr = ([] : Array<hxd.prefab.Prefab>);
        }
        if (cl == null) {
            arr.push(this);
        } else {
            var i: hxd.prefab.Prefab = this.to(cl);
            if (i != null) {
                arr.push(i);
            }
        }
        for (c in this.children) {
            c.flatten(cl, arr);
        }
        return arr;
    }

    public function visitChildren(func: ((hxd.prefab.Prefab) -> Bool)): Void {
        for (c in this.children) {
            if (func(c)) {
                c.visitChildren(func);
            }
        }
    }

    public function getParent(c: Class<Dynamic>): hxd.prefab.Prefab {
        var inst: hxd.prefab.Prefab;
        var p: hxd.prefab.Prefab = this.parent;
        while (p != null) {
            inst = p.to(c);
            if (inst != null) {
                return inst;
            }
            p = p.parent;
        }
        return null;
    }

    public function to(c: Class<Dynamic>): hxd.prefab.Prefab {
        var var2: hxd.prefab.Prefab = (Std.is(this, c) ? this : null);
        return var2;
    }

    public function getAbsPath(): String {
        var p: hxd.prefab.Prefab = this;
        var path: Array<String> = ([] : Array<String>);
        while (p.parent != null) {
            var pName: String = p.name;
            path.unshift(p.name);
            p = p.parent;
        }
        return path.join(".");
    }

    public function getDefaultName(): String {
        var var5: String;
        if (this.source != null) {
            var f: String = (new haxe.io.Path(this.source)).file;
            var5 = f.split(" ")[0];
        } else {
            return this.type.split(".").pop();
        }
        return var5.split("-")[0];
    }

    public function clone(): hxd.prefab.Prefab {
        var obj: Dynamic = this.saveRec();
        return hxd.prefab.Prefab.loadRec((@:privateAccess (@:privateAccess new haxe.format.JsonParser(haxe.format.JsonPrinter.print(obj, null, null))).doParse()), null);
    }
}
