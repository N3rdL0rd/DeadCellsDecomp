// This file has been completely decompiled.
package tiled;

class TmxTileLayer extends tiled.TmxBaseLayer {
    public var width: Int;
    public var height: Int;
    public var data: Array<Int>;

    public function new() {
        super();
        this.width = 0;
        this.height = 0;
        this.data = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
    }
}
