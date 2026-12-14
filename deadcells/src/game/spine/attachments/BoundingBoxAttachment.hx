// This file has been completely decompiled.
package spine.attachments;

class BoundingBoxAttachment extends spine.attachments.VertexAttachment {
    public var color: spine.support.graphics.Color;

    public function new(name: String) {
        this.color = new spine.support.graphics.Color(0.38, 0.94, cast 0, cast 1);
        super(name);
    }
}
