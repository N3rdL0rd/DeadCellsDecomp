// This file has been completely decompiled.
package light;

class DepthMap {
    public var depthByObjects: haxe.ds.ObjectMap<Dynamic,Dynamic>;
    public var maxDepth: Int;
    public var objectsCount: Int;
    public var currentObjectIndex: Int;
    public var objectHierarchyBuffer: Array<h2d.Object<Dynamic>>;

    public function new(layerCount: Int) {
        this.depthByObjects = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        this.maxDepth = layerCount;
        this.objectsCount = 0;
        this.currentObjectIndex = 0;
        this.objectHierarchyBuffer = new Array();
    }

    public function build(rootLayer: h2d.Layers, layerCount: Int): Void {
        this.currentObjectIndex = 0;
        this.addLayerContent(rootLayer, layerCount);
        this.objectsCount = this.currentObjectIndex + 1;
    }

    public function getLayerDepth(object: h2d.Object<Dynamic>): Float {
        if (this.depthByObjects.exists(object)) {
            return this.computeLayerDepth((cast this.depthByObjects.get(object) : { var layerIndex: Int; var objectIndex: Int; }).layerIndex);
        }
        return 0.0;
    }

    public function getObjectDepth(object: h2d.Object<Dynamic>): Float {
        if (this.depthByObjects.exists(object)) {
            return this.computeObjectDepth((cast this.depthByObjects.get(object) : { var layerIndex: Int; var objectIndex: Int; }).objectIndex);
        }
        return 0.0;
    }

    public function clear(): Void {
        this.depthByObjects.clear();
        this.objectHierarchyBuffer.resize(0);
    }

    public function computeLayerDepth(layerIndex: Int): Float {
        return (this.maxDepth - layerIndex) / this.maxDepth;
    }

    public function computeObjectDepth(objectIndex: Int): Float {
        return 1.0 - objectIndex / this.objectsCount;
    }

    public function addLayerContent(layer: h2d.Layers, layerCount: Int): Void {
        var objectInLayer: h2d.Object<Dynamic>;
        var var21: Int;
        var innerLayer: h2d.Layers;
        var layerIndex: Int = 0;
        var childrenLength: Int = layer.children.length;
        for (i in 0...childrenLength) {
            objectInLayer = layer.children[i];
            var21 = layer.layersIndexes[layerIndex];
            if (var21 < i) {
                layerIndex++;
            }
            if (Std.is(objectInLayer, h2d.Layers)) {
                innerLayer = (cast objectInLayer : h2d.Layers);
                this.addLayerContent(innerLayer, innerLayer.layerCount);
            } else {
                this.addObjectHierarchy(objectInLayer, layerIndex);
            }
        }
    }

    public function addObjectHierarchy(root: h2d.Object<Dynamic>, layerIndex: Int): Void {
        var object: h2d.Object<Dynamic>;
        this.objectHierarchyBuffer.resize(0);
        this.objectHierarchyBuffer.push(root);
        while (this.objectHierarchyBuffer.length > 0) {
            object = this.objectHierarchyBuffer.pop();
            if (object.visible) {
                this.addObject(object, layerIndex);
                if (object.children.length > 0) {
                    for (child in object.children) {
                        this.objectHierarchyBuffer.push(child);
                    }
                }
            }
        }
    }

    public function addObject(object: h2d.Object<Dynamic>, layerIndex: Int): Void {
        if (this.depthByObjects.exists(object)) {
            (cast this.depthByObjects.get(object) : { var layerIndex: Int; var objectIndex: Int; }).layerIndex = layerIndex;
            (cast this.depthByObjects.get(object) : { var layerIndex: Int; var objectIndex: Int; }).objectIndex = this.currentObjectIndex++;
        } else {
            var depthByObjects2: haxe.ds.ObjectMap<Dynamic,Dynamic> = this.depthByObjects;
            var var16: { var layerIndex: Int; var objectIndex: Int; } = cast {};
            var16.layerIndex = layerIndex;
            var16.objectIndex = this.currentObjectIndex++;
            depthByObjects2.set(object, var16);
        }
    }
}
