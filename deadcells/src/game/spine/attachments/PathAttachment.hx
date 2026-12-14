// This file has been completely decompiled.
package spine.attachments;

class PathAttachment extends spine.attachments.VertexAttachment {
    public var lengths: Array<Float>;
    public var closed: Bool;
    public var constantSpeed: Bool;
    public var color: spine.support.graphics.Color;

    public function new(name: String) {
        this.color = new spine.support.graphics.Color(cast 1, 0.5, cast 0, cast 1);
        this.constantSpeed = false;
        this.closed = false;
        super(name);
    }
}
