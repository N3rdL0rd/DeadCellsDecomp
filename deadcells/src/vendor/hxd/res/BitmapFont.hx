package hxd.res;

class BitmapFont extends hxd.res.Resource {
    public var loader: hxd.res.Loader;
    public var font: h2d.Font;

    public function new(entry: hxd.fs.FileEntry) {
        super(entry);
        this.loader = hxd.res.Loader.currentInstance;
    }

    public function toFont(): h2d.Font {
        if (this.font == null) {
            this.font = hxd.fmt.bfnt.FontParser.parse(this.entry.getBytes(), this.entry.get_path(), this.resolveTile);
        }
        return this.font;
    }

    public function resolveTile(path: String): h2d.Tile {
        return this.loader.load(path).toTile();
    }
}
