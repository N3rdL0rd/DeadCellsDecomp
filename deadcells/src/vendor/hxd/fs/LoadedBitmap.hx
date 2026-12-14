package hxd.fs;

abstract LoadedBitmap(hxd.BitmapData) from hxd.BitmapData to hxd.BitmapData {
    public function toBitmap(): hxd.BitmapData {
        return this;
    }
}
