// This file has been completely decompiled.
package tiled;

class TmxLayerIterator {
    public var queue: Array<tiled.TmxBaseLayer>;

    public function new(root: tiled.TmxGroupLayer) {
        this.queue = root.children.copy();
    }

    public function hasNext(): Bool {
        return this.queue.length > 0;
    }

    public function next(): tiled.TmxBaseLayer {
        var layer: tiled.TmxBaseLayer = this.queue.shift();
        var group: tiled.TmxGroupLayer = Std.downcast(layer, tiled.TmxGroupLayer);
        if (group != null) {
            this.queue = group.children.concat(cast this.queue);
        }
        return layer;
    }
}
