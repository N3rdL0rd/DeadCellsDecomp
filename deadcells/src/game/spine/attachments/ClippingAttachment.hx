// This file has been completely decompiled.
package spine.attachments;

class ClippingAttachment extends spine.attachments.VertexAttachment {
    public var endSlot: spine.SlotData;
    public var color: spine.support.graphics.Color;

    public function new(name: String) {
        this.color = new spine.support.graphics.Color(0.2275, 0.2275, 0.8078, cast 1);
        super(name);
    }
}
