// This file has been completely decompiled.
package spine.attachments;

class MeshAttachment extends spine.attachments.VertexAttachment {
    public var region: spine.support.graphics.TextureRegion;
    public var path: String;
    public var regionUVs: Array<Float>;
    public var uvs: Array<Float>;
    public var triangles: Array<Int>;
    public var color: spine.support.graphics.Color;
    public var hullLength: Int;
    public var parentMesh: spine.attachments.MeshAttachment;
    public var inheritDeform: Bool;
    public var edges: Array<Int>;
    public var width: Float;
    public var height: Float;

    public function new(name: String) {
        this.height = 0.0;
        this.width = 0.0;
        this.inheritDeform = false;
        this.hullLength = 0;
        this.color = new spine.support.graphics.Color(cast 1, cast 1, cast 1, cast 1);
        this.uvs = null;
        super(name);
    }

    public override function applyDeform(sourceAttachment: spine.attachments.VertexAttachment): Bool {
        if (this != sourceAttachment) {
            return this.inheritDeform && this.parentMesh == sourceAttachment;
        }
        return true;
    }
}
