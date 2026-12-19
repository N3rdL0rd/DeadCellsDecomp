// This file has been completely decompiled.
package tiled;

class TmxGroupLayer extends tiled.TmxBaseLayer {
    public var children: Array<tiled.TmxBaseLayer>;

    public function new() {
        super();
        this.children = ([] : Array<tiled.TmxBaseLayer>);
    }

    public function addChild(layer: tiled.TmxBaseLayer): Void {
        this.children.push(layer);
        layer.parent = this;
    }

    public function iterator(): tiled.TmxLayerIterator {
        return new tiled.TmxLayerIterator(this);
    }

    public function findTileLayer(name: String): tiled.TmxTileLayer {
        var layer: tiled.TmxLayerIterator = this.iterator();
        while (layer.hasNext()) {
            var layer1: tiled.TmxBaseLayer;
            layer1 = layer.next();
            if (layer1.name == name) {
                if (Std.downcast(layer1, tiled.TmxTileLayer) != null) {
                    return (cast layer1 : tiled.TmxTileLayer);
                }
            }
        }
        return null;
    }

    public function findObjectLayer(name: String): tiled.TmxObjectLayer {
        var layer: tiled.TmxLayerIterator = this.iterator();
        while (layer.hasNext()) {
            var layer1: tiled.TmxBaseLayer;
            layer1 = layer.next();
            if (layer1.name == name) {
                if (Std.downcast(layer1, tiled.TmxObjectLayer) != null) {
                    return (cast layer1 : tiled.TmxObjectLayer);
                }
            }
        }
        return null;
    }
}
