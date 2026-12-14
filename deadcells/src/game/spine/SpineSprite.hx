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

    public function new(skeletonData: spine.SkeletonData, parent: h2d.Object<Dynamic>) {
        this._isPlay = true;
        this.timeScale = 1.0;
        super(parent);
        this.skeleton = new spine.Skeleton(skeletonData);
        this.skeleton.flipY = true;
        var skeleton2: spine.Skeleton = this.skeleton;
        var cacheReset2: Array<spine.Bone> = cast skeleton2.cacheReset;
        var var8: Int = 0;
        var length2: Int = cacheReset2.length;
        while (var8 < length2) {
            var var13: spine.Bone = cacheReset2[var8];
            var13.ax = var13.x;
            var13.ay = var13.y;
            var13.arotation = var13.rotation;
            var13.ascaleX = var13.scaleX;
            var13.ascaleY = var13.scaleY;
            var13.ashearX = var13.shearX;
            var13.ashearY = var13.shearY;
            var13.appliedValid = true;
            var8++;
        }
        var cache2: Array<{ function update(): Void; }> = cast skeleton2.cache;
        var var11: Int = 0;
        var length3: Int = cache2.length;
        while (var11 < length3) {
            cache2[var11].update();
            var11++;
        }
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
        var skeleton2: spine.Skeleton = this.skeleton;
        skeleton2.time += delta * this.timeScale;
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
        var content2: SpineContent = this.content;
        if (!(content2.verticesCount > content2.uploadedVertices) && !(content2.indexCount > content2.uploadedIndices) && content2.buffer != null && content2.indexes != null && !content2.buffer.isDisposed() && !content2.indexes.isDisposed()) {
            content2.buffer.uploadVector(content2.vertex, 0, Std.int(content2.verticesCount / 8.0));
            content2.indexes.upload(content2.index, 0, content2.indexCount);
        } else {
            if (content2.buffer != null && !content2.buffer.isDisposed()) {
                content2.buffer.dispose();
            }
            if (content2.indexes != null && !content2.indexes.isDisposed()) {
                content2.indexes.dispose();
            }
            content2.alloc(h3d.Engine.CURRENT);
        }
    }

    public function renderTriangles(): Void {
        var slot: spine.Slot;
        var region: spine.attachments.RegionAttachment;
        var region1: spine.attachments.MeshAttachment;
        var var29: spine.Slot;
        var atlasRegion: spine.support.graphics.TextureAtlas.AtlasRegion;
        var bone2: spine.Bone;
        var var54: Array<Float>;
        var regionOffset: Array<Float>;
        var worldX2: Float;
        var worldY2: Float;
        var a2: Float;
        var b2: Float;
        var c2: Float;
        var d2: Float;
        var var141: Float;
        var var144: Float;
        var var168: Int;
        var var175: Float;
        var var178: Float;
        var var203: Int;
        var var210: Float;
        var var213: Float;
        var var238: Int;
        var var245: Float;
        var var248: Float;
        var regionVertices: Int;
        var var286: Array<Float>;
        var var290: Int;
        var boneSkeleton: spine.Skeleton;
        var attachmentVertices2: Array<Float>;
        var var63: Array<Float>;
        var region1Bones: Array<Int>;
        var bone3: spine.Bone;
        var worldX3: Float;
        var worldY3: Float;
        var a3: Float;
        var b3: Float;
        var c3: Float;
        var d3: Float;
        var var304: Int;
        var var305: Int;
        var var306: Float;
        var var312: Float;
        var var338: Int;
        var var339: Int;
        var var340: Int;
        var var342: Int;
        var bones2: Array<spine.Bone>;
        var var352: Int;
        var var354: Int;
        var var355: Float;
        var var356: Float;
        var var357: Int;
        var var364: Int;
        var var370: spine.Bone;
        var var374: Float;
        var var381: Float;
        var var388: Float;
        var var424: Int;
        var var426: Int;
        var var428: Int;
        var var429: Float;
        var var430: Float;
        var var431: Int;
        var var438: Int;
        var var444: spine.Bone;
        var var457: Float;
        var var472: Float;
        var var476: Float;
        var v1: Int;
        var v2: Int;
        var content4: SpineContent;
        var var554: Float;
        var var560: Float;
        var var565: Float;
        var var570: Float;
        var vertex3: Array<Single>;
        var verticesCount2: Int;
        var vertex4: Array<Single>;
        var verticesCount3: Int;
        var vertex5: Array<Single>;
        var verticesCount4: Int;
        var vertex6: Array<Single>;
        var verticesCount5: Int;
        var vertex7: Array<Single>;
        var verticesCount6: Int;
        var vertex8: Array<Single>;
        var verticesCount7: Int;
        var vertex9: Array<Single>;
        var verticesCount8: Int;
        var vertex10: Array<Single>;
        var verticesCount9: Int;
        var content5: SpineContent;
        var drawOrder: Array<spine.Slot> = cast this.skeleton.drawOrder;
        var n: Int = drawOrder.length;
        var regionColor: spine.support.graphics.Color = null;
        var slotColor: spine.support.graphics.Color = null;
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
                        region1 = (cast slot.attachment : spine.attachments.MeshAttachment);
                        if (region1.region == null) {
                            throw new spine.support.error.IllegalStateException("Region has not been set: " + Std.string(region1));
                        }
                        if (region1.region != null) {
                            vertexLength += region1.worldVerticesLength * 4;
                            indexLength += region1.triangles.length;
                        }
                    }
                }
            }
        }
        var content3: SpineContent = this.content;
        var vertex2: Array<Single> = content3.vertex;
        if (vertex2.length < vertexLength) {
            var var46: Single = 0.0;
            vertex2[vertexLength - 1] = var46;
        }
        var index2: Array<hl.UI16> = content3.index;
        if (index2.length < indexLength) {
            index2[indexLength - 1] = 0;
        }
        var verticesLength: Int = 0;
        var indicesLength: Int = 0;
        var startIndex: Int = 0;
        for (i in 0...n) {
            slot = drawOrder[i];
            verticesLength = 0;
            indicesLength = 0;
            var29 = drawOrder[i];
            slot = var29;
            atlasRegion = null;
            if (slot.attachment != null) {
                if (Std.is(var29.attachment, spine.attachments.RegionAttachment)) {
                    region = (cast var29.attachment : spine.attachments.RegionAttachment);
                    bone2 = var29.bone;
                    var54 = this._tempVerticesArray;
                    regionOffset = region.offset;
                    worldX2 = bone2.worldX;
                    worldY2 = bone2.worldY;
                    a2 = bone2.a;
                    b2 = bone2.b;
                    c2 = bone2.c;
                    d2 = bone2.d;
                    var141 = regionOffset[6];
                    var144 = regionOffset[7];
                    var54[0] = var141 * a2 + var144 * b2 + worldX2;
                    var54[0 + 1] = var141 * c2 + var144 * d2 + worldY2;
                    var168 = 0 + 2;
                    var175 = regionOffset[0];
                    var178 = regionOffset[1];
                    var54[var168] = var175 * a2 + var178 * b2 + worldX2;
                    var54[var168 + 1] = var175 * c2 + var178 * d2 + worldY2;
                    var203 = var168 + 2;
                    var210 = regionOffset[2];
                    var213 = regionOffset[3];
                    var54[var203] = var210 * a2 + var213 * b2 + worldX2;
                    var54[var203 + 1] = var210 * c2 + var213 * d2 + worldY2;
                    var238 = var203 + 2;
                    var245 = regionOffset[4];
                    var248 = regionOffset[5];
                    var54[var238] = var245 * a2 + var248 * b2 + worldX2;
                    var54[var238 + 1] = var245 * c2 + var248 * d2 + worldY2;
                    verticesLength = 4;
                    indicesLength = 6;
                    if (region.region == null) {
                        throw new spine.support.error.IllegalStateException("Region has not been set: " + Std.string(region));
                    }
                    atlasRegion = (cast region.region : spine.support.graphics.TextureAtlas.AtlasRegion);
                    regionColor = region.color;
                    uvs = region.uvs;
                    triangles = this._quadTriangles;
                } else {
                    if (Std.is(var29.attachment, spine.attachments.MeshAttachment)) {
                        region1 = (cast var29.attachment : spine.attachments.MeshAttachment);
                        regionVertices = region1.worldVerticesLength;
                        var286 = this._tempVerticesArray;
                        var290 = (regionVertices >> 1) * 2;
                        boneSkeleton = var29.bone.skeleton;
                        attachmentVertices2 = var29.attachmentVertices;
                        var63 = region1.vertices;
                        region1Bones = region1.bones;
                        if (region1Bones == null) {
                            if (attachmentVertices2.length > 0) {
                                var63 = attachmentVertices2;
                            }
                            bone3 = var29.bone;
                            worldX3 = bone3.worldX;
                            worldY3 = bone3.worldY;
                            a3 = bone3.a;
                            b3 = bone3.b;
                            c3 = bone3.c;
                            d3 = bone3.d;
                            var304 = 0;
                            var305 = 0;
                            while (var305 < var290) {
                                var306 = var63[var304];
                                var312 = var63[var304 + 1];
                                var286[var305] = var306 * a3 + var312 * b3 + worldX3;
                                var286[var305 + 1] = var306 * c3 + var312 * d3 + worldY3;
                                var304 += 2;
                                var305 += 2;
                            }
                        } else {
                            var338 = 0;
                            var339 = 0;
                            var340 = 0;
                            while (var340 < 0) {
                                var342 = region1Bones[var338];
                                var338 += var342 + 1;
                                var339 += var342;
                                var340 += 2;
                            }
                            bones2 = cast boneSkeleton.getBones();
                            if (attachmentVertices2.length == 0) {
                                var352 = 0;
                                var354 = var339 * 3;
                                while (var352 < var290) {
                                    var355 = 0.0;
                                    var356 = 0.0;
                                    var357 = var338;
                                    var338++;
                                    var364 = region1Bones[var357] + var338;
                                    while (var338 < var364) {
                                        var370 = bones2[region1Bones[var338]];
                                        var374 = var63[var354];
                                        var381 = var63[var354 + 1];
                                        var388 = var63[var354 + 2];
                                        var355 += (var374 * var370.a + var381 * var370.b + var370.worldX) * var388;
                                        var356 += (var374 * var370.c + var381 * var370.d + var370.worldY) * var388;
                                        var338++;
                                        var354 += 3;
                                    }
                                    var286[var352] = var355;
                                    var286[var352 + 1] = var356;
                                    var352 += 2;
                                }
                            } else {
                                var424 = 0;
                                var426 = var339 * 3;
                                var428 = var339 << 1;
                                while (var424 < var290) {
                                    var429 = 0.0;
                                    var430 = 0.0;
                                    var431 = var338;
                                    var338++;
                                    var438 = region1Bones[var431] + var338;
                                    while (var338 < var438) {
                                        var444 = bones2[region1Bones[var338]];
                                        var457 = var63[var426] + attachmentVertices2[var428];
                                        var472 = var63[var426 + 1] + attachmentVertices2[var428 + 1];
                                        var476 = var63[var426 + 2];
                                        var429 += (var457 * var444.a + var472 * var444.b + var444.worldX) * var476;
                                        var430 += (var457 * var444.c + var472 * var444.d + var444.worldY) * var476;
                                        var338++;
                                        var426 += 3;
                                        var428 += 2;
                                    }
                                    var286[var424] = var429;
                                    var286[var424 + 1] = var430;
                                    var424 += 2;
                                }
                            }
                        }
                        uvs = region1.uvs;
                        triangles = region1.triangles;
                        verticesLength = regionVertices >> 1;
                        indicesLength = triangles.length;
                        if (region1.region == null) {
                            throw new spine.support.error.IllegalStateException("Region has not been set: " + Std.string(region1));
                        }
                        atlasRegion = (cast region1.region : spine.support.graphics.TextureAtlas.AtlasRegion);
                        regionColor = region1.color;
                    }
                }
                if (atlasRegion != null) {
                    if (atlasRegion.page.rendererObject != this.tile) {
                        this.tile = atlasRegion.page.rendererObject;
                    }
                    slotColor = slot.color;
                    r = regionColor.r * skeletonR * slotColor.r;
                    g = regionColor.g * skeletonG * slotColor.g;
                    b = regionColor.b * skeletonB * slotColor.b;
                    a = regionColor.a * skeletonA * slotColor.a;
                    for (v in 0...verticesLength) {
                        v1 = v * 2;
                        v2 = v1 + 1;
                        content4 = this.content;
                        var554 = this._tempVerticesArray[v1];
                        var560 = this._tempVerticesArray[v2];
                        var565 = uvs[v1];
                        var570 = uvs[v2];
                        vertex3 = content4.vertex;
                        verticesCount2 = content4.verticesCount;
                        content4.verticesCount = verticesCount2 + 1;
                        vertex3[verticesCount2] = var554;
                        vertex4 = content4.vertex;
                        verticesCount3 = content4.verticesCount;
                        content4.verticesCount = verticesCount3 + 1;
                        vertex4[verticesCount3] = var560;
                        vertex5 = content4.vertex;
                        verticesCount4 = content4.verticesCount;
                        content4.verticesCount = verticesCount4 + 1;
                        vertex5[verticesCount4] = var565;
                        vertex6 = content4.vertex;
                        verticesCount5 = content4.verticesCount;
                        content4.verticesCount = verticesCount5 + 1;
                        vertex6[verticesCount5] = var570;
                        vertex7 = content4.vertex;
                        verticesCount6 = content4.verticesCount;
                        content4.verticesCount = verticesCount6 + 1;
                        vertex7[verticesCount6] = r;
                        vertex8 = content4.vertex;
                        verticesCount7 = content4.verticesCount;
                        content4.verticesCount = verticesCount7 + 1;
                        vertex8[verticesCount7] = g;
                        vertex9 = content4.vertex;
                        verticesCount8 = content4.verticesCount;
                        content4.verticesCount = verticesCount8 + 1;
                        vertex9[verticesCount8] = b;
                        vertex10 = content4.vertex;
                        verticesCount9 = content4.verticesCount;
                        content4.verticesCount = verticesCount9 + 1;
                        vertex10[verticesCount9] = a;
                    }
                    for (ind in 0...indicesLength) {
                        content5 = this.content;
                        content5.index[content5.indexCount] = triangles[ind] + startIndex;
                        content5.indexCount++;
                    }
                    startIndex += verticesLength;
                }
            }
        }
    }
}

@:native("spine._SpineSprite.SpineContent")
class SpineContent extends hxd.impl.Serializable.Primitive {
    public var vertex: Array<Single>;
    public var index: Array<hl.UI16>;
    public var verticesCount: Int;
    public var indexCount: Int;
    public var uploadedVertices: Int;
    public var uploadedIndices: Int;

    public function new() {
        this.uploadedIndices = 0;
        this.uploadedVertices = 0;
        this.indexCount = 0;
        this.verticesCount = 0;
        var arrayBytes_Single: Array<Single> = new Array<Single>();
        if (0 < 0 && arrayBytes_Single.length < 0) {
            var var7: Single = 0.0;
            arrayBytes_Single[0 - 1] = var7;
        }
        this.vertex = arrayBytes_Single;
        var arrayBytes_hl_UI16: Array<hl.UI16> = new Array<hl.UI16>();
        if (0 < 0 && arrayBytes_hl_UI16.length < 0) {
            arrayBytes_hl_UI16[0 - 1] = 0;
        }
        this.index = arrayBytes_hl_UI16;
    }

    public override function alloc(engine: h3d.Engine): Void {
        if (this.indexCount <= 0) {
            return;
        }
        this.buffer = h3d.Buffer.ofFloats(this.vertex, 8, [h3d.BufferFlag.RawFormat], null);
        this.indexes = h3d.Indexes.alloc(this.index);
        this.uploadedVertices = this.verticesCount;
        this.uploadedIndices = this.indexCount;
    }

    public override function render(engine: h3d.Engine): Void {
        if (this.indexCount <= 0) {
            return;
        }
        if (!(this.verticesCount > this.uploadedVertices) && !(this.indexCount > this.uploadedIndices) && this.buffer != null && this.indexes != null && !this.buffer.isDisposed() && !this.indexes.isDisposed()) {
            this.buffer.uploadVector(this.vertex, 0, Std.int(this.verticesCount / 8.0));
            this.indexes.upload(this.index, 0, this.indexCount);
        } else {
            if (this.buffer != null && !this.buffer.isDisposed()) {
                this.buffer.dispose();
            }
            if (this.indexes != null && !this.indexes.isDisposed()) {
                this.indexes.dispose();
            }
            this.alloc(h3d.Engine.CURRENT);
        }
        engine.renderIndexed(this.buffer, this.indexes, 0, Std.int(this.indexCount / 3.0));
    }

    public function clear(): Void {
        super.dispose();
    }
}
