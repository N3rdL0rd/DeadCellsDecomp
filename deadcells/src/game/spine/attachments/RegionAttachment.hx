// This file has been completely decompiled.
package spine.attachments;

class RegionAttachment extends spine.attachments.Attachment {
    public var region: spine.support.graphics.TextureRegion;
    public var path: String;
    public var x: Float;
    public var y: Float;
    public var scaleX: Float;
    public var scaleY: Float;
    public var rotation: Float;
    public var width: Float;
    public var height: Float;
    public var uvs: Array<Float>;
    public var offset: Array<Float>;
    public var color: spine.support.graphics.Color;

    public function new(name: String) {
        this.color = new spine.support.graphics.Color(cast 1, cast 1, cast 1, cast 1);
        var var13: Array<Float> = ([] : Array<Float>);
        var var29: Int = var13.length;
        if (var29 > 8) {
            (cast var13.splice(8, 8 - var29) : Array<Float>);
        } else {
            if (var29 < 8) {
                while (var29 < 8) {
                    var13.push(0.0);
                    var29++;
                }
            }
        }
        this.offset = var13;
        var var35: Array<Float> = ([] : Array<Float>);
        var var36: Int = var35.length;
        if (var36 > 8) {
            (cast var35.splice(8, 8 - var36) : Array<Float>);
        } else {
            if (var36 < 8) {
                while (var36 < 8) {
                    var35.push(0.0);
                    var36++;
                }
            }
        }
        this.uvs = var35;
        this.height = 0.0;
        this.width = 0.0;
        this.rotation = 0.0;
        this.scaleY = 1.0;
        this.scaleX = 1.0;
        this.y = 0.0;
        this.x = 0.0;
        super(name);
    }

    extern public inline function updateOffset(): Void {
        var width: Float = this.width;
        var height: Float = this.height;
        var localX2: Float = width / 2;
        var localY2: Float = height / 2;
        var localX: Float = -localX2;
        var localY: Float = -localY2;
        if (Std.is(this.region, spine.support.graphics.TextureAtlas.AtlasRegion)) {
            var region: spine.support.graphics.TextureAtlas.AtlasRegion = cast(this.region, spine.support.graphics.TextureAtlas.AtlasRegion);
            if (region.rotate) {
                localX += region.offsetX / region.originalWidth * width;
                localY += region.offsetY / region.originalHeight * height;
                localX2 -= (region.originalWidth - region.offsetX - region.packedHeight) / region.originalWidth * width;
                localY2 -= (region.originalHeight - region.offsetY - region.packedWidth) / region.originalHeight * height;
            } else {
                localX += region.offsetX / region.originalWidth * width;
                localY += region.offsetY / region.originalHeight * height;
                localX2 -= (region.originalWidth - region.offsetX - region.packedWidth) / region.originalWidth * width;
                localY2 -= (region.originalHeight - region.offsetY - region.packedHeight) / region.originalHeight * height;
            }
        }
        var scaleX: Float = this.scaleX;
        var scaleY: Float = this.scaleY;
        localX *= scaleX;
        localY *= scaleY;
        localX2 *= scaleX;
        localY2 *= scaleY;
        var rotation: Float = this.rotation;
        var cos: Float = Math.cos(spine.support.math.MathUtils.degRad * rotation);
        var sin: Float = Math.sin(spine.support.math.MathUtils.degRad * rotation);
        var x: Float = this.x;
        var y: Float = this.y;
        var localXCos: Float = localX * cos + x;
        var localXSin: Float = localX * sin;
        var localYCos: Float = localY * cos + y;
        var localYSin: Float = localY * sin;
        var localX2Cos: Float = localX2 * cos + x;
        var localX2Sin: Float = localX2 * sin;
        var localY2Cos: Float = localY2 * cos + y;
        var localY2Sin: Float = localY2 * sin;
        var offset: Array<Float> = this.offset;
        offset[0] = localXCos - localYSin;
        offset[1] = localYCos + localXSin;
        offset[2] = localXCos - localY2Sin;
        offset[3] = localY2Cos + localXSin;
        offset[4] = localX2Cos - localY2Sin;
        offset[5] = localY2Cos + localX2Sin;
        offset[6] = localX2Cos - localYSin;
        offset[7] = localYCos + localX2Sin;
    }
}
