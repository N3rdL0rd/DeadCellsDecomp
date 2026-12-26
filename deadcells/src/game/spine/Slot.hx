// This file has been completely decompiled.
package spine;

class Slot {
    public var data: spine.SlotData;
    public var bone: spine.Bone;
    public var color: spine.support.graphics.Color;
    public var darkColor: spine.support.graphics.Color;
    public var attachment: spine.attachments.Attachment;
    public var attachmentTime: Float;
    public var attachmentVertices: Array<Float>;

    public function new(data: spine.SlotData, bone: spine.Bone) {
        this.attachmentVertices = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.attachmentTime = 0.0;
        this.darkColor = null;
        this.color = new spine.support.graphics.Color();
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        if (bone == null) {
            throw new spine.support.error.IllegalArgumentException("bone cannot be null.");
        }
        this.data = data;
        this.bone = bone;
        var var30: spine.support.graphics.Color = (data.darkColor == null ? null : new spine.support.graphics.Color());
        this.darkColor = var30;
        var color2: spine.support.graphics.Color = this.color;
        var dataColor: spine.support.graphics.Color = this.data.color;
        color2.r = dataColor.r;
        color2.g = dataColor.g;
        color2.b = dataColor.b;
        color2.a = dataColor.a;
        if (this.darkColor != null) {
            var darkColor2: spine.support.graphics.Color = this.darkColor;
            var dataDarkColor: spine.support.graphics.Color = this.data.darkColor;
            darkColor2.r = dataDarkColor.r;
            darkColor2.g = dataDarkColor.g;
            darkColor2.b = dataDarkColor.b;
            darkColor2.a = dataDarkColor.a;
        }
        if (this.data.attachmentName == null) {
            var attachment: spine.attachments.Attachment = null;
            if (this.attachment != attachment) {
                this.attachment = attachment;
                this.attachmentTime = this.bone.skeleton.time;
                var attachmentVertices2: Array<Float>;
                attachmentVertices2 = this.attachmentVertices;
                (cast attachmentVertices2.splice(0, attachmentVertices2.length) : Array<Float>);
            }
        } else {
            this.attachment = null;
            var attachment2: spine.attachments.Attachment = this.bone.skeleton.getAttachment(this.data.index, this.data.attachmentName);
            if (this.attachment != attachment2) {
                this.attachment = attachment2;
                this.attachmentTime = this.bone.skeleton.time;
                var attachmentVertices3: Array<Float>;
                attachmentVertices3 = this.attachmentVertices;
                (cast attachmentVertices3.splice(0, attachmentVertices3.length) : Array<Float>);
            }
        }
    }
}
