package hxd.impl;

class ArrayIterator_h2d_Object {
    public var i: Int;
    public var l: Int;
    public var a: Array<h2d.Object<Dynamic>>;

    public function new(a: Array<h2d.Object<Dynamic>>) {
        this.i = 0;
        this.a = a;
        this.l = this.a.length;
    }

    public function hasNext(): Bool {
        return this.i < this.l;
    }

    public function next(): h2d.Object<Dynamic> {
        return this.a[this.i++];
    }
}

class ArrayIterator_hxd_fs_FileEntry {
    public var i: Int;
    public var l: Int;
    public var a: Array<hxd.fs.FileEntry>;

    public function new(a: Array<hxd.fs.FileEntry>) {
        this.i = 0;
        this.a = a;
        this.l = this.a.length;
    }

    public function hasNext(): Bool {
        return this.i < this.l;
    }

    public function next(): hxd.fs.FileEntry {
        return this.a[this.i++];
    }
}
