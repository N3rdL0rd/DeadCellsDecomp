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
}
