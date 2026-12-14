// This file has been completely decompiled.
package tiled;

class TmxObjectLayer extends tiled.TmxBaseLayer {
    public var color: Int;
    public var objects: Array<tiled.TmxObject>;

    public function new() {
        super();
        this.color = -1;
        this.objects = ([] : Array<tiled.TmxObject>);
    }
}
