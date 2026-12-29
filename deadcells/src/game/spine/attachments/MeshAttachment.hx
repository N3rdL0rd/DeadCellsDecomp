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

    extern public inline function updateUVs(): Void {
        var u: Float = 0;
        var v: Float = 0;
        var width: Float = 0;
        var height: Float = 0;
        if (this.region == null) {
            u = v = 0;
            width = height = 1;
        } else {
            u = this.region.u;
            v = this.region.v;
            width = this.region.u2 - u;
            height = this.region.v2 - v;
        }
        var regionUVs: Array<Float> = this.regionUVs;
        if (this.uvs == null || this.uvs.length != regionUVs.length) {
            this.uvs = spine.support.utils.Array.createFloatArray(regionUVs.length);
        }
        var uvs: Array<Float> = this.uvs;
        if (Std.is(this.region, spine.support.graphics.TextureAtlas.AtlasRegion) && cast(this.region, spine.support.graphics.TextureAtlas.AtlasRegion).rotate) {
            var i: Int = 0;
            var n: Int = uvs.length;
            while (i < n) {
                uvs[i] = u + regionUVs[i + 1] * width;
                uvs[i + 1] = v + height - regionUVs[i] * height;
                i += 2;
            }
        } else {
            var i: Int = 0;
            var n: Int = uvs.length;
            while (i < n) {
                uvs[i] = u + regionUVs[i] * width;
                uvs[i + 1] = v + regionUVs[i + 1] * height;
                i += 2;
            }
        }
    }

    extern public inline function setParentMesh(parentMesh: spine.attachments.MeshAttachment): Void {
        this.parentMesh = parentMesh;
        if (parentMesh != null) {
            this.bones = parentMesh.bones;
            this.vertices = parentMesh.vertices;
            this.regionUVs = parentMesh.regionUVs;
            this.triangles = parentMesh.triangles;
            this.hullLength = parentMesh.hullLength;
            this.worldVerticesLength = parentMesh.worldVerticesLength;
            this.edges = parentMesh.edges;
            this.width = parentMesh.width;
            this.height = parentMesh.height;
        }
    }
}
