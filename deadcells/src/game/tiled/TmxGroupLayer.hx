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
            var layer2: tiled.TmxBaseLayer;
            layer2 = layer.next();
            if (layer2.name == name) {
                if (Std.downcast(layer2, tiled.TmxTileLayer) != null) {
                    return (cast layer2 : tiled.TmxTileLayer);
                }
            }
        }
        return null;
    }

    public function findObjectLayer(name: String): tiled.TmxObjectLayer {
        var layer: tiled.TmxLayerIterator = this.iterator();
        while (layer.hasNext()) {
            var layer2: tiled.TmxBaseLayer;
            layer2 = layer.next();
            if (layer2.name == name) {
                if (Std.downcast(layer2, tiled.TmxObjectLayer) != null) {
                    return (cast layer2 : tiled.TmxObjectLayer);
                }
            }
        }
        return null;
    }
}
