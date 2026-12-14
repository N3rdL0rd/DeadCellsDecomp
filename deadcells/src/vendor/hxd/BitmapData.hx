package hxd;

class BitmapData {
    public var data: hxd.BitmapData.BitmapInnerDataImpl;

    public function new(width: Int, height: Int) {
        if (width != -101 || height != -102) {
            this.data = new hxd.BitmapData.BitmapInnerDataImpl();
            var var7: hl.Bytes = new hl.Bytes(width * height * 4);
            this.data.pixels = var7;
            this.data.pixels.fill(0, width * height * 4, 0);
            this.data.width = width;
            this.data.height = height;
        }
    }

    public function getPixels(): hxd.Pixels {
        var out: haxe.io.Bytes = haxe.io.Bytes.alloc(this.data.width * this.data.height * 4);
        var var22: Int = this.data.width * this.data.height;
        for (i in 0...var22) {
            out.setInt32(i << 2, this.data.pixels.getI32(i << 2));
        }
        return new hxd.Pixels(this.data.width, this.data.height, out, hxd.PixelFormat.BGRA);
    }
}

class BitmapInnerDataImpl {
    public var pixels: hl.Bytes;
    public var width: Int;
    public var height: Int;

    public function new() {
    }
}
