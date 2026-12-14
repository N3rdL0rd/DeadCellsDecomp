package hxd.res;

class Any extends hxd.res.Resource {
    public var loader: hxd.res.Loader;

    public function new(loader: hxd.res.Loader, entry: hxd.fs.FileEntry) {
        super(entry);
        this.loader = loader;
    }

    public function toTexture(): h3d.mat.Texture {
        return this.toImage().toTexture();
    }

    public function toTile(): h2d.Tile {
        return this.toImage().toTile();
    }

    public function toText(): String {
        return this.entry.getBytes().toString();
    }

    public function toImage(): hxd.res.Image {
        return (cast this.loader.loadCache(this.entry.get_path(), hxd.res.Image) : hxd.res.Image);
    }

    public function toSound(): hxd.res.Sound {
        return (cast this.loader.loadCache(this.entry.get_path(), hxd.res.Sound) : hxd.res.Sound);
    }

    public function to(c: Class<Dynamic>): hxd.res.Resource {
        return this.loader.loadCache(this.entry.get_path(), c);
    }
}
