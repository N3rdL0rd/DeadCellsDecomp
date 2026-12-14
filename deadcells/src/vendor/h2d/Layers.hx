package h2d;

class Layers extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var layersIndexes: Array<Int>;
    public var layerCount: Int;

    public function new(parent: h2d.Object<Dynamic>) {
        super(parent);
        this.layersIndexes = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.layerCount = 0;
    }

    public override function addChild(s: h2d.Object<Dynamic>): Void {
        this.addChildAt(s, 0);
    }

    public override function addChildAt(s: h2d.Object<Dynamic>, layer: Int): Void {
        if (s.parent == this) {
            var old: Bool = s.allocated;
            s.allocated = false;
            this.removeChild(s);
            s.allocated = old;
        }
        while (layer >= this.layerCount) {
            var layersIndexes2: Array<Int> = this.layersIndexes;
            var layerCount2: Int = this.layerCount;
            this.layerCount = layerCount2 + 1;
            layersIndexes2[layerCount2] = this.children.length;
        }
        super.addChildAt(s, this.layersIndexes[layer]);
        var layerCount3: Int = this.layerCount;
        for (i in layer...layerCount3) {
            this.layersIndexes[i]++;
        }
    }

    public override function removeChild(s: h2d.Object<Dynamic>): Void {
        var k: Int;
        var var18: Int;
        var childrenLength: Int = this.children.length;
        for (i in 0...childrenLength) {
            if (this.children[i] == s) {
                this.children.splice(i, 1);
                if (s.allocated) {
                    s.onRemove();
                }
                s.parent = null;
                s.posChanged = true;
                if (s.parentContainer != null) {
                    s.setParentContainer(null);
                }
                k = this.layerCount - 1;
                while (k >= 0) {
                    if (i >= this.layersIndexes[k]) {
                        break;
                    }
                    var18 = this.layersIndexes[k];
                    this.layersIndexes[k]--;
                    k--;
                }
                if (this.parentContainer != null) {
                    this.parentContainer.contentChanged(this);
                }
                break;
            }
        }
    }

    public function under(s: h2d.Object<Dynamic>): Void {
        var pos: Int;
        var p: Int;
        var childrenLength: Int = this.children.length;
        for (i in 0...childrenLength) {
            if (this.children[i] == s) {
                pos = 0;
                for (l in this.layersIndexes) {
                    if (i < l) {
                        break;
                    }
                    pos = l;
                }
                p = i;
                while (pos < p) {
                    this.children[p] = this.children[p - 1];
                    p--;
                }
                this.children[pos] = s;
                break;
            }
        }
    }

    public function over(s: h2d.Object<Dynamic>): Void {
        var var15: Int;
        var childrenLength: Int = this.children.length;
        for (i in 0...childrenLength) {
            if (this.children[i] == s) {
                for (l in this.layersIndexes) {
                    if (i < l) {
                        var15 = l - 1;
                        for (p in i...var15) {
                            this.children[p] = this.children[p + 1];
                        }
                        this.children[l - 1] = s;
                        break;
                    }
                }
                break;
            }
        }
    }
}
