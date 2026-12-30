// This file has been completely decompiled.
package libs.heaps;

class ImageExtender {
    public static function toNormalMap(image: hxd.res.Image): h3d.mat.Texture {
        if (image.tex != null) {
            return image.tex;
        }
        image.getSize();
        var width: Int = image.inf.width;
        var height: Int = image.inf.height;
        if (!hxd.res.Image.ALLOW_NPOT) {
            var tw: Int = 1;
            var th: Int = 1;
            while (tw < width) {
                tw = tw << 1;
            }
            while (th < height) {
                th = th << 1;
            }
            width = tw;
            height = th;
        }
        image.tex = new h3d.mat.Texture(width, height, [h3d.mat.Data.TextureFlags.NoAlloc], hxd.PixelFormat.RG8, null);
        if (hxd.res.Image.DEFAULT_FILTER != h3d.mat.Data.Filter.Linear) {
            image.tex.set_filter(hxd.res.Image.DEFAULT_FILTER);
        }
        image.tex.setName(image.entry.get_path());
        image.loadTexture();
        return image.tex;
    }
}
