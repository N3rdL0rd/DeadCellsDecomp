// This file has been completely decompiled.
package spine.attachments;

class PointAttachment extends spine.attachments.Attachment {
    public var x: Float;
    public var y: Float;
    public var rotation: Float;
    public var color: spine.support.graphics.Color;

    public function new(name: String) {
        this.color = new spine.support.graphics.Color(0.9451, 0.9451, cast 0, cast 1);
        this.rotation = 0.0;
        this.y = 0.0;
        this.x = 0.0;
        super(name);
    }
}
