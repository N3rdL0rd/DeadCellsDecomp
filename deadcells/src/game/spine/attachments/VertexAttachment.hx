// This file has been completely decompiled.
package spine.attachments;

class VertexAttachment extends spine.attachments.Attachment {
    public static var nextID: Int = (__anon_37950)();

    public var id: Int;
    public var bones: Array<Int>;
    public var vertices: Array<Float>;
    public var worldVerticesLength: Int;

    public function new(name: String) {
        this.worldVerticesLength = 0;
        this.id = (spine.attachments.VertexAttachment.nextID++ & 65535) << 11;
        super(name);
    }

    public function applyDeform(sourceAttachment: spine.attachments.VertexAttachment): Bool {
        return this == sourceAttachment;
    }

    public static function __anon_37950(): Int {
        return 0;
    }
}
