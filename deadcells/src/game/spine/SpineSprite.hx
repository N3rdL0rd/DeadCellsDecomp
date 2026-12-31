// This file has been completely decompiled.
package spine;

class SpineSprite extends h2d.Drawable {
    public var skeleton: spine.Skeleton;
    public var timeScale: Float;
    public var content: SpineContent;
    public var _isPlay: Bool;
    public var _tempVerticesArray: Array<Float>;
    public var _quadTriangles: Array<Int>;
    public var tile: h2d.Tile;

    public function new(skeletonData: spine.SkeletonData, parent: h2d.Object) {
        this._isPlay = true;
        this.timeScale = 1.0;
        super(parent);
        this.skeleton = new spine.Skeleton(skeletonData);
        this.skeleton.flipY = true;
        this.skeleton.updateWorldTransform();
        this.content = new SpineContent();
        this._quadTriangles = new Array<Int>();
        this._quadTriangles[0] = 0;
        this._quadTriangles[1] = 1;
        this._quadTriangles[2] = 2;
        this._quadTriangles[3] = 2;
        this._quadTriangles[4] = 3;
        this._quadTriangles[5] = 0;
        this._tempVerticesArray = new Array<Float>();
        this.advanceTime(0.0);
    }

    public function advanceTime(delta: Float): Void {
        if (!this._isPlay) {
            return;
        }
        this.skeleton.update(delta * this.timeScale);
    }

    public override function onRemove(): Void {
        super.onRemove();
        this.content.clear();
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (this.tile == null) {
            return;
        }
        if (!ctx.beginDrawObject(this, this.tile.innerTex)) {
            return;
        }
        this.content.render(ctx.engine);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.renderTriangles();
        var content: SpineContent = this.content;
        var needVertices: Bool = content.verticesCount > content.uploadedVertices;
        var needIndices: Bool = content.indexCount > content.uploadedIndices;
        if (needVertices || needIndices || content.buffer == null || content.indexes == null || content.buffer.isDisposed() || content.indexes.isDisposed()) {
            if (content.buffer != null && !content.buffer.isDisposed()) {
                content.buffer.dispose();
            }
            if (content.indexes != null && !content.indexes.isDisposed()) {
                content.indexes.dispose();
            }
            content.alloc(h3d.Engine.CURRENT);
        } else {
            content.buffer.uploadVector(content.vertex, 0, Std.int(content.verticesCount / 8.0));
            content.indexes.upload(content.index, 0, content.indexCount);
        }
    }

    public function renderTriangles(): Void {
        var drawOrder: Array<spine.Slot> = cast this.skeleton.drawOrder;
        var n: Int = drawOrder.length;
        var regionColor2: spine.support.graphics.Color = null;
        var regionColor: spine.support.graphics.Color = null;
        var r: Float = 0.0;
        var g: Float = 0.0;
        var b: Float = 0.0;
        var a: Float = 0.0;
        var skeletonR: Float = this.skeleton.color.r;
        var skeletonG: Float = this.skeleton.color.g;
        var skeletonB: Float = this.skeleton.color.b;
        var skeletonA: Float = this.skeleton.color.a;
        var triangles: Array<Int> = null;
        var uvs: Array<Float> = null;
        var colors: Array<Dynamic> = null;
        var content2: SpineContent = this.content;
        content2.verticesCount = 0;
        content2.indexCount = 0;
        var vertexLength: Int = 0;
        var indexLength: Int = 0;
        var slot: spine.Slot;
        var region: spine.attachments.RegionAttachment;
        var region2: spine.attachments.MeshAttachment;
        for (i in 0...n) {
            slot = drawOrder[i];
            if (slot.attachment != null) {
                if (Std.is(slot.attachment, spine.attachments.RegionAttachment)) {
                    region = (cast slot.attachment : spine.attachments.RegionAttachment);
                    if (region.region == null) {
                        throw new spine.support.error.IllegalStateException("Region has not been set: " + Std.string(region));
                    }
                    if (region.region != null) {
                        vertexLength += 32;
                        indexLength += 6;
                    }
                } else {
                    if (Std.is(slot.attachment, spine.attachments.MeshAttachment)) {
                        region2 = (cast slot.attachment : spine.attachments.MeshAttachment);
                        if (region2.region == null) {
                            throw new spine.support.error.IllegalStateException("Region has not been set: " + Std.string(region2));
                        }
                        if (region2.region != null) {
                            vertexLength += region2.worldVerticesLength * 4;
                            indexLength += region2.triangles.length;
                        }
                    }
                }
            }
        }
        var content3: SpineContent = this.content;
        var vertex2: hxd.FloatBuffer = content3.vertex;
        vertex2.grow(vertexLength);
        var index2: hxd.IndexBuffer = content3.index;
        index2.grow(indexLength);
        var verticesLength2: Int = 0;
        var verticesLength: Int = 0;
        var indicesLength: Int = 0;
        for (i in 0...n) {
            slot = drawOrder[i];
            verticesLength = 0;
            indicesLength = 0;
            var drawOrder2: spine.Slot = drawOrder[i];
            slot = drawOrder2;
            var atlasRegion: spine.support.graphics.TextureAtlas.AtlasRegion = null;
            if (slot.attachment != null) {
                if (Std.is(drawOrder2.attachment, spine.attachments.RegionAttachment)) {
                    region = (cast drawOrder2.attachment : spine.attachments.RegionAttachment);
                    var bone2: spine.Bone = drawOrder2.bone;
                    var tempVerticesArray: Array<Float> = this._tempVerticesArray;
                var offset = 0;
                    var regionOffset: Array<Float> = region.offset;
                    var worldX2: Float = bone2.worldX;
                    var worldY2: Float = bone2.worldY;
                    var a2: Float = bone2.a;
                    var b2: Float = bone2.b;
                    var c2: Float = bone2.c;
                    var d2: Float = bone2.d;
                var vx = 0.0; var vy = 0.0;
                    vx = regionOffset[6];
                    vy = regionOffset[7];
                    tempVerticesArray[offset] = vx * a2 + vy * b2 + worldX2;
                    tempVerticesArray[offset + 1] = vx * c2 + vy * d2 + worldY2;
                    offset = offset + 2;
                    vx = regionOffset[0];
                    vy = regionOffset[1];
                    tempVerticesArray[offset] = vx * a2 + vy * b2 + worldX2;
                    tempVerticesArray[offset + 1] = vx * c2 + vy * d2 + worldY2;
                    offset = offset + 2;
                    vx = regionOffset[2];
                    vy = regionOffset[3];
                    tempVerticesArray[offset] = vx * a2 + vy * b2 + worldX2;
                    tempVerticesArray[offset + 1] = vx * c2 + vy * d2 + worldY2;
                    offset = offset + 2;
                    vx = regionOffset[4];
                    vy = regionOffset[5];
                    tempVerticesArray[offset] = vx * a2 + vy * b2 + worldX2;
                    tempVerticesArray[offset + 1] = vx * c2 + vy * d2 + worldY2;
                    verticesLength = 4;
                    indicesLength = 6;
                    if (region.region == null) {
                        throw new spine.support.error.IllegalStateException("Region has not been set: " + Std.string(region));
                    }
                    atlasRegion = cast region.region;
                    regionColor = region.color;
                    uvs = region.uvs;
                    triangles = this._quadTriangles;
                } else {
                    if (Std.is(drawOrder2.attachment, spine.attachments.MeshAttachment)) {
                        var region2 = (cast drawOrder2.attachment : spine.attachments.MeshAttachment);
                        var regionVertices: Int = region2.worldVerticesLength;
                        var tempVerticesArray2: Array<Float> = this._tempVerticesArray;
                        var n2: Int; n2 = (regionVertices >> 1) * 2;
                        var boneSkeleton: spine.Skeleton = drawOrder2.bone.skeleton;
                        var attachmentVertices: Array<Float> = drawOrder2.attachmentVertices;
                        var vertices: Array<Float> = region2.vertices;
                        var region1Bones: Array<Int> = region2.bones;
                        if (region1Bones == null) {
                            if (attachmentVertices.length > 0) {
                                vertices = attachmentVertices;
                            }
                            var bone3: spine.Bone = drawOrder2.bone;
                            var worldX3: Float = bone3.worldX;
                            var worldY3: Float = bone3.worldY;
                            var a3: Float = bone3.a;
                            var b3: Float = bone3.b;
                            var c3: Float = bone3.c;
                            var d3: Float = bone3.d;
                            var n3: Int = 0;
                            var n4: Int = 0;
                            while (n4 < n2) {
                                var vertice: Float = vertices[n3];
                                var vertice2: Float = vertices[n3 + 1];
                                tempVerticesArray2[n4] = vertice * a3 + vertice2 * b3 + worldX3;
                                tempVerticesArray2[n4 + 1] = vertice * c3 + vertice2 * d3 + worldY3;
                                n3 += 2;
                                n4 += 2;
                            }
                        } else {
                            var n5: Int = 0;
                            var n6: Int = 0;
                            var n7: Int = 0;
                            while (n7 < 0) {
                                var region1Bone: Int = region1Bones[n5];
                                n5 += region1Bone + 1;
                                n6 += region1Bone;
                                n7 += 2;
                            }
                            var bones: Array<spine.Bone> = cast boneSkeleton.getBones();
                            if (attachmentVertices.length == 0) {
                                var n8: Int = 0;
                                var n9: Int = n6 * 3;
                                while (n8 < n2) {
                                    var value: Float = 0.0;
                                    var value2: Float = 0.0;
                                    var n10: Int; n10 = region1Bones[n5++] + n5;
                                    while (n5 < n10) {
                                        var bone: spine.Bone = bones[region1Bones[n5]];
                                        var vertice3: Float = vertices[n9];
                                        var vertice4: Float = vertices[n9 + 1];
                                        var vertice5: Float = vertices[n9 + 2];
                                        value += (vertice3 * bone.a + vertice4 * bone.b + bone.worldX) * vertice5;
                                        value2 += (vertice3 * bone.c + vertice4 * bone.d + bone.worldY) * vertice5;
                                        n5++;
                                        n9 += 3;
                                    }
                                    tempVerticesArray2[n8] = value;
                                    tempVerticesArray2[n8 + 1] = value2;
                                    n8 += 2;
                                }
                            } else {
                      var deform = attachmentVertices;
                                var n11: Int = 0;
                                var n12: Int = n6 * 3;
                                var n13: Int = n6 << 1;
                                while (n11 < n2) {
                                    var value3: Float = 0.0;
                                    var value4: Float = 0.0;
                                    var n14: Int; n14 = region1Bones[n5++] + n5;
                                    while (n5 < n14) {
                                        var bone4: spine.Bone = bones[region1Bones[n5]];
                                        var value5: Float = vertices[n12] + deform[n13];
                                        var value6: Float = vertices[n12 + 1] + deform[n13 + 1];
                                        var vertice6: Float = vertices[n12 + 2];
                                        value3 += (value5 * bone4.a + value6 * bone4.b + bone4.worldX) * vertice6;
                                        value4 += (value5 * bone4.c + value6 * bone4.d + bone4.worldY) * vertice6;
                                        n5++;
                                        n12 += 3;
                                        n13 += 2;
                                    }
                                    tempVerticesArray2[n11] = value3;
                                    tempVerticesArray2[n11 + 1] = value4;
                                    n11 += 2;
                                }
                            }
                        }
                        uvs = region2.uvs;
                        triangles = region2.triangles;
                        verticesLength = regionVertices >> 1;
                        indicesLength = triangles.length;
                        if (region2.region == null) {
                            throw new spine.support.error.IllegalStateException("Region has not been set: " + Std.string(region2));
                        }
                        atlasRegion = cast region2.region;
                        regionColor = region2.color;
                    }
                }
                if (atlasRegion != null) {
                    if (atlasRegion.page.rendererObject != this.tile) {
                        this.tile = atlasRegion.page.rendererObject;
                    }
                    regionColor2 = slot.color;
                    r = regionColor.r * skeletonR * regionColor2.r;
                    g = regionColor.g * skeletonG * regionColor2.g;
                    b = regionColor.b * skeletonB * regionColor2.b;
                    a = regionColor.a * skeletonA * regionColor2.a;
                    for (v in 0...verticesLength) {
                        var v1: Int = v * 2;
                        var v2: Int = v1 + 1;
                        var content4: SpineContent = this.content;
                        var tempVerticesArray3: Float = this._tempVerticesArray[v1];
                        var tempVerticesArray4: Float = this._tempVerticesArray[v2];
                        var uv: Float = uvs[v1];
                        var uv2: Float = uvs[v2];
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, tempVerticesArray3);
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, tempVerticesArray4);
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, uv);
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, uv2);
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, r);
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, g);
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, b);
                var vertex = content4.vertex;
                var index = content4.verticesCount++;
                var bytes:hl.Bytes = @:privateAccess (cast vertex : hl.types.ArrayBytes<Single>).bytes;
                bytes.setF32(index << 2, a);
                    }
                    for (ind in 0...indicesLength) {
                        var content5: SpineContent = this.content;
                        content5.index[content5.indexCount] = triangles[ind] + verticesLength2;
                        content5.indexCount++;
                    }
                    verticesLength2 += verticesLength;
                }
            }
        }
    }
}

@:native("spine._SpineSprite.SpineContent")
class SpineContent extends h3d.prim.Primitive {
    public var vertex: hxd.FloatBuffer;
    public var index: hxd.IndexBuffer;
    public var verticesCount: Int;
    public var indexCount: Int;
    public var uploadedVertices: Int;
    public var uploadedIndices: Int;

    public function new() {
        this.uploadedIndices = 0;
        this.uploadedVertices = 0;
        this.indexCount = 0;
        this.verticesCount = 0;
        var arrayBytes_Single: hxd.FloatBuffer = new hxd.FloatBuffer();
        this.vertex = arrayBytes_Single;
        var arrayBytes_hl_UI16: hxd.IndexBuffer = new hxd.IndexBuffer();
        this.index = arrayBytes_hl_UI16;
    }

    public override function alloc(engine: h3d.Engine): Void {
        if (this.indexCount <= 0) {
            return;
        }
        this.buffer = h3d.Buffer.ofFloats(this.vertex, 8, [h3d.Buffer.BufferFlag.RawFormat], null);
        this.indexes = h3d.Indexes.alloc(this.index);
        this.uploadedVertices = this.verticesCount;
        this.uploadedIndices = this.indexCount;
    }

    public override function render(engine: h3d.Engine): Void {
        if (this.indexCount <= 0) {
            return;
        }
        var vertexOverflow: Bool = this.verticesCount > this.uploadedVertices;
        var indexOverflow: Bool = this.indexCount > this.uploadedIndices;
        if (vertexOverflow || indexOverflow || this.buffer == null || this.indexes == null || this.buffer.isDisposed() || this.indexes.isDisposed()) {
            if (this.buffer != null && !this.buffer.isDisposed()) {
                this.buffer.dispose();
            }
            if (this.indexes != null && !this.indexes.isDisposed()) {
                this.indexes.dispose();
            }
            this.alloc(h3d.Engine.CURRENT);
        } else {
            this.buffer.uploadVector(this.vertex, 0, Std.int(this.verticesCount / 8.0));
            this.indexes.upload(this.index, 0, this.indexCount);
        }
        engine.renderIndexed(this.buffer, this.indexes, 0, Std.int(this.indexCount / 3.0));
    }

    public function clear(): Void {
        super.dispose();
    }
}
